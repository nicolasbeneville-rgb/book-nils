[CmdletBinding()]
param(
    [ValidateSet('Write', 'Read')]
    [string]$Action,
    [string]$GateId,
    [string]$Verdict,
    [string]$Preuve,
    [string]$TrancheId
)

$ErrorActionPreference = 'Stop'
$registryPath = Join-Path $PSScriptRoot 'gate-verification-registry.md'
$dash = [char]0x2014
$acuteE = [char]0x00E9

function Get-ParisDate {
    $parisTimeZone = [System.TimeZoneInfo]::FindSystemTimeZoneById('Romance Standard Time')
    return [System.TimeZoneInfo]::ConvertTimeFromUtc([DateTime]::UtcNow, $parisTimeZone).ToString('dd/MM/yyyy')
}

function Test-PlaceholderPreuve {
    param([string]$Value)

    return $Value -match '(?i)^\s*(a verifier|\u00E0 v\u00E9rifier|devrait fonctionner)\s*[.!]?\s*$'
}

function Get-RegistryEntries {
    if (-not (Test-Path -LiteralPath $registryPath)) {
        return @()
    }

    $content = Get-Content -LiteralPath $registryPath -Raw -Encoding UTF8
    $jsonPattern = [regex]::new('(?ms)^```json\r?\n(.*?)\r?\n```\s*$')
    $entries = @()
    $searchIndex = 0
    while ($searchIndex -lt $content.Length) {
        $jsonBlock = $jsonPattern.Match($content, $searchIndex)
        if (-not $jsonBlock.Success) {
            break
        }
        $entries += $jsonBlock.Groups[1].Value | ConvertFrom-Json
        $searchIndex = $jsonBlock.Index + $jsonBlock.Length
    }
    return $entries
}

if ($Action -eq 'Write') {
    if ([string]::IsNullOrWhiteSpace($Preuve) -or (Test-PlaceholderPreuve -Value $Preuve)) {
        Write-Output "Aucune preuve fournie $dash entr${acuteE}e refus${acuteE}e"
        exit 1
    }

    if ($Verdict -notin @('PASS', 'FAIL', 'UNCERTAIN')) {
        Write-Output "Verdict invalide : $Verdict $dash attendu PASS, FAIL ou UNCERTAIN"
        exit 1
    }

    if ([string]::IsNullOrWhiteSpace($GateId)) {
        throw 'gate_id est obligatoire.'
    }
    if ([string]::IsNullOrWhiteSpace($TrancheId)) {
        throw 'tranche_id est obligatoire.'
    }

    $entry = ([ordered]@{
        verification_id = [guid]::NewGuid().ToString()
        gate_id = $GateId
        date = Get-ParisDate
        verdict = $Verdict
        preuve = $Preuve
        tranche_id = $TrancheId
    } | ConvertTo-Json -Compress)

    $markdownEntry = [Environment]::NewLine + '```json' + [Environment]::NewLine + $entry + [Environment]::NewLine + '```'
    Add-Content -LiteralPath $registryPath -Value $markdownEntry -Encoding UTF8
    $writtenEntry = $entry | ConvertFrom-Json
    Write-Output "V${acuteE}rification enregistr${acuteE}e : $($writtenEntry.gate_id) $dash $($writtenEntry.verdict) $dash $($writtenEntry.date)"
    exit 0
}

if ([string]::IsNullOrWhiteSpace($GateId) -and [string]::IsNullOrWhiteSpace($TrancheId)) {
    throw 'gate_id ou tranche_id est obligatoire pour la lecture.'
}

$entries = Get-RegistryEntries
if (-not [string]::IsNullOrWhiteSpace($GateId)) {
    $entries = @($entries | Where-Object { $_.gate_id -eq $GateId })
}
if (-not [string]::IsNullOrWhiteSpace($TrancheId)) {
    $entries = @($entries | Where-Object { $_.tranche_id -eq $TrancheId })
}

([pscustomobject]@{
    count = $entries.Count
    entries = @($entries)
} | ConvertTo-Json -Depth 4)