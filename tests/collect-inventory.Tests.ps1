$ErrorActionPreference = "Stop"

$modulePath = Join-Path $PSScriptRoot "..\\scripts\\AwsOptimizationAudit.psm1"
Import-Module $modulePath -Force

$pesterVersion = (Get-Module Pester -ListAvailable | Sort-Object Version -Descending | Select-Object -First 1).Version
$isPester5OrNewer = $false
if ($pesterVersion) {
  $isPester5OrNewer = ([Version]$pesterVersion -ge [Version]"5.0.0")
}

function Assert-True($Actual) {
  if ($isPester5OrNewer) { $Actual | Should -BeTrue } else { $Actual | Should Be $true }
}

function Assert-False($Actual) {
  if ($isPester5OrNewer) { $Actual | Should -BeFalse } else { $Actual | Should Be $false }
}

function Assert-Contains($Collection, $Item) {
  if ($isPester5OrNewer) {
    $Collection | Should -Contain $Item
  } else {
    ($Collection -contains $Item) | Should Be $true
  }
}

function Assert-GreaterThan($Actual, $Min) {
  if ($isPester5OrNewer) { $Actual | Should -BeGreaterThan $Min } else { $Actual | Should BeGreaterThan $Min }
}

Describe "AwsOptimizationAudit" {
  It "Ensure-Dir creates missing directory" {
    $tempRoot = Join-Path $env:TEMP ("aws-audit-test-" + [Guid]::NewGuid().ToString("N"))
    $dir = Join-Path $tempRoot "out"
    try {
      Assert-False (Test-Path -LiteralPath $dir)
      Ensure-Dir -Path $dir
      Assert-True (Test-Path -LiteralPath $dir)
    } finally {
      if (Test-Path -LiteralPath $tempRoot) {
        Remove-Item -Recurse -Force -LiteralPath $tempRoot
      }
    }
  }

  It "New-AwsCliArgs appends region and output json" {
    $args = New-AwsCliArgs -BaseArgs @("ec2", "describe-instances") -Region "eu-north-1"
    Assert-Contains $args "--region"
    Assert-Contains $args "eu-north-1"
    Assert-Contains $args "--output"
    Assert-Contains $args "json"
  }

  It "Invoke-CollectInventory writes expected files without calling real AWS" {
    Mock Invoke-AwsCli -ModuleName AwsOptimizationAudit { return "{}" }

    $tempRoot = Join-Path $env:TEMP ("aws-audit-test-" + [Guid]::NewGuid().ToString("N"))
    $outDir = Join-Path $tempRoot "output"
    $ts = "20000101-000000"
    try {
      $files = Invoke-CollectInventory -OutputDir $outDir -Region "eu-north-1" -IncludeCostExplorer:$false -Timestamp $ts
      Assert-GreaterThan $files.Count 5

      $expected = @(
        "sts-get-caller-identity-$ts.json",
        "ec2-describe-instances-$ts.json",
        "s3api-list-buckets-$ts.json",
        "rds-describe-db-instances-$ts.json",
        "lambda-list-functions-$ts.json"
      )

      foreach ($name in $expected) {
        $path = Join-Path $outDir $name
        Assert-True (Test-Path -LiteralPath $path)
      }
    } finally {
      if (Test-Path -LiteralPath $tempRoot) {
        Remove-Item -Recurse -Force -LiteralPath $tempRoot
      }
    }
  }
}
