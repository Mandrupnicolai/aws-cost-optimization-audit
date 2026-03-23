$ErrorActionPreference = "Stop"

function Ensure-Dir {
  param(
    [Parameter(Mandatory = $true)]
    [string]$Path
  )

  if (-not (Test-Path -LiteralPath $Path)) {
    New-Item -ItemType Directory -Path $Path | Out-Null
  }
}

function New-AwsCliArgs {
  param(
    [Parameter(Mandatory = $true)]
    [string[]]$BaseArgs,

    [Parameter(Mandatory = $false)]
    [string]$Region = ""
  )

  $args = @()
  $args += $BaseArgs

  if ($Region -and $Region.Trim().Length -gt 0) {
    $args += @("--region", $Region.Trim())
  }

  if (-not ($args -contains "--output")) {
    $args += @("--output", "json")
  }

  return ,$args
}

function Invoke-AwsCli {
  param(
    [Parameter(Mandatory = $true)]
    [string[]]$Args
  )

  $output = & aws @Args 2>&1
  if ($LASTEXITCODE -ne 0) {
    $msg = ($output | Out-String).Trim()
    throw "AWS CLI failed (exit $LASTEXITCODE): $msg"
  }

  return ($output | Out-String).TrimEnd()
}

function Write-JsonOutput {
  param(
    [Parameter(Mandatory = $true)]
    [string]$Content,

    [Parameter(Mandatory = $true)]
    [string]$OutFile
  )

  $outDir = Split-Path -Parent $OutFile
  Ensure-Dir -Path $outDir
  Set-Content -Encoding utf8 -LiteralPath $OutFile -Value $Content
}

function Invoke-CollectInventory {
  [CmdletBinding()]
  param(
    [Parameter(Mandatory = $false)]
    [string]$OutputDir = ".\\output",

    [Parameter(Mandatory = $false)]
    [string]$Region = "",

    [Parameter(Mandatory = $false)]
    [bool]$IncludeCostExplorer = $true,

    [Parameter(Mandatory = $false)]
    [string]$Timestamp = ""
  )

  Ensure-Dir -Path $OutputDir

  if (-not $Timestamp -or $Timestamp.Trim().Length -eq 0) {
    $Timestamp = (Get-Date).ToString("yyyyMMdd-HHmmss")
  }

  $written = New-Object System.Collections.Generic.List[string]

  function Write-Aws([string[]]$BaseArgs, [string]$OutFile) {
    $args = New-AwsCliArgs -BaseArgs $BaseArgs -Region $Region
    Write-Host ("Running: aws " + ($args -join " "))
    $content = Invoke-AwsCli -Args $args
    Write-JsonOutput -Content $content -OutFile $OutFile
    $written.Add($OutFile) | Out-Null
  }

  # Identity / account context
  Write-Aws @("sts", "get-caller-identity") (Join-Path $OutputDir "sts-get-caller-identity-$Timestamp.json")

  # Core inventory (regional where applicable)
  Write-Aws @("ec2", "describe-regions") (Join-Path $OutputDir "ec2-describe-regions-$Timestamp.json")
  Write-Aws @("ec2", "describe-instances") (Join-Path $OutputDir "ec2-describe-instances-$Timestamp.json")
  Write-Aws @("ec2", "describe-volumes") (Join-Path $OutputDir "ec2-describe-volumes-$Timestamp.json")
  Write-Aws @("ec2", "describe-snapshots", "--owner-ids", "self") (Join-Path $OutputDir "ec2-describe-snapshots-$Timestamp.json")
  Write-Aws @("ec2", "describe-addresses") (Join-Path $OutputDir "ec2-describe-addresses-$Timestamp.json")
  Write-Aws @("ec2", "describe-nat-gateways") (Join-Path $OutputDir "ec2-describe-nat-gateways-$Timestamp.json")
  Write-Aws @("elbv2", "describe-load-balancers") (Join-Path $OutputDir "elbv2-describe-load-balancers-$Timestamp.json")
  Write-Aws @("autoscaling", "describe-auto-scaling-groups") (Join-Path $OutputDir "autoscaling-describe-auto-scaling-groups-$Timestamp.json")

  # S3 is global
  Write-Aws @("s3api", "list-buckets") (Join-Path $OutputDir "s3api-list-buckets-$Timestamp.json")

  # RDS / DynamoDB / Lambda (regional)
  Write-Aws @("rds", "describe-db-instances") (Join-Path $OutputDir "rds-describe-db-instances-$Timestamp.json")
  Write-Aws @("rds", "describe-db-clusters") (Join-Path $OutputDir "rds-describe-db-clusters-$Timestamp.json")
  Write-Aws @("dynamodb", "list-tables") (Join-Path $OutputDir "dynamodb-list-tables-$Timestamp.json")
  Write-Aws @("lambda", "list-functions") (Join-Path $OutputDir "lambda-list-functions-$Timestamp.json")

  if ($IncludeCostExplorer) {
    try {
      $start = (Get-Date).AddDays(-30).ToString("yyyy-MM-dd")
      $end = (Get-Date).ToString("yyyy-MM-dd")
      $args = @(
        "ce", "get-cost-and-usage",
        "--time-period", "Start=$start,End=$end",
        "--granularity", "MONTHLY",
        "--metrics", "BlendedCost",
        "--group-by", "Type=DIMENSION,Key=SERVICE"
      )
      $outFile = Join-Path $OutputDir "ce-get-cost-and-usage-service-30d-$Timestamp.json"
      Write-Aws $args $outFile
    } catch {
      Write-Warning "Cost Explorer query failed (missing permission or service not enabled). Skipping. Details: $($_.Exception.Message)"
    }
  }

  Write-Host "Done. Outputs written to: $OutputDir"
  return $written.ToArray()
}

Export-ModuleMember -Function Ensure-Dir, New-AwsCliArgs, Invoke-AwsCli, Invoke-CollectInventory

