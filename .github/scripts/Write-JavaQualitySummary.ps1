param(
    [Parameter(Mandatory = $true)][string]$ReportRoot,
    [Parameter(Mandatory = $true)][string]$Destination
)

$ErrorActionPreference = 'Stop'

function Read-ReportXml([string]$Path) {
    $settings = [System.Xml.XmlReaderSettings]::new()
    $settings.DtdProcessing = [System.Xml.DtdProcessing]::Ignore
    $settings.XmlResolver = $null
    $reader = [System.Xml.XmlReader]::Create($Path, $settings)
    try {
        $document = [System.Xml.XmlDocument]::new()
        $document.XmlResolver = $null
        $document.Load($reader)
        return ,$document
    } finally {
        $reader.Dispose()
    }
}

function Read-Count([System.Xml.XmlElement]$Element, [string]$Attribute) {
    $value = $Element.GetAttribute($Attribute)
    if ($value -cnotmatch '\A[0-9]{1,10}\z') {
        throw 'A report contains an invalid counter.'
    }
    return [long]$value
}

function Get-TestSummary([string]$Directory) {
    if (!(Test-Path -LiteralPath $Directory -PathType Container)) {
        return $null
    }
    $files = @(Get-ChildItem -LiteralPath $Directory -File -Filter 'TEST-*.xml')
    if ($files.Count -eq 0) {
        return $null
    }

    $totals = [ordered]@{ tests = 0L; failures = 0L; errors = 0L; skipped = 0L }
    foreach ($file in $files) {
        $suite = (Read-ReportXml $file.FullName).DocumentElement
        if ($suite.get_Name() -cne 'testsuite') {
            throw 'Unexpected test report format.'
        }
        foreach ($key in @('tests', 'failures', 'errors', 'skipped')) {
            $totals[$key] += (Read-Count $suite $key)
        }
    }
    return $totals
}

function Get-CoverageSummary([string]$Path) {
    if (!(Test-Path -LiteralPath $Path -PathType Leaf)) {
        return $null
    }
    $report = (Read-ReportXml (Get-Item -LiteralPath $Path).FullName).DocumentElement
    if ($report.get_Name() -cne 'report') {
        throw 'Unexpected coverage report format.'
    }

    $counters = [ordered]@{}
    foreach ($type in @('INSTRUCTION', 'BRANCH', 'LINE', 'COMPLEXITY', 'METHOD', 'CLASS')) {
        $counter = $report.SelectSingleNode("counter[@type='$type']")
        if ($null -ne $counter) {
            $counters[$type.ToLowerInvariant()] = [ordered]@{
                missed = Read-Count $counter 'missed'
                covered = Read-Count $counter 'covered'
            }
        }
    }
    return $counters
}

try {
    $summary = [ordered]@{
        surefire = Get-TestSummary (Join-Path $ReportRoot 'surefire-reports')
        failsafe = Get-TestSummary (Join-Path $ReportRoot 'failsafe-reports')
        jacoco = Get-CoverageSummary (Join-Path $ReportRoot 'site/jacoco/jacoco.xml')
    }
    $json = $summary | ConvertTo-Json -Depth 4
    [System.IO.File]::WriteAllText($Destination, $json, [System.Text.UTF8Encoding]::new($false))
} catch {
    throw 'Java quality summary could not be generated.'
}
