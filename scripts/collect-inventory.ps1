param(
  [Parameter(Mandatory = $false)]
  [string]$OutputDir = ".\\output",

  [Parameter(Mandatory = $false)]
  [string]$Region = "",

  [Parameter(Mandatory = $false)]
  [bool]$IncludeCostExplorer = $true
)

$ErrorActionPreference = "Stop"

Import-Module (Join-Path $PSScriptRoot "AwsOptimizationAudit.psm1") -Force

Invoke-CollectInventory -OutputDir $OutputDir -Region $Region -IncludeCostExplorer:$IncludeCostExplorer | Out-Null
