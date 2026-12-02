param(
    [Parameter(Mandatory = $true)][ValidateSet('Semgrep', 'DependencyCheck', 'Trivy')][string]$Scanner,
    [Parameter(Mandatory = $true)][string]$Report,
    [Parameter(Mandatory = $true)][string]$Destination
)

$ErrorActionPreference = 'Stop'

try {
    $document = Get-Content -Raw -Encoding utf8 -LiteralPath $Report | ConvertFrom-Json
    $summary = switch ($Scanner) {
        'Semgrep' {
            if ($document.results -isnot [array] -or $document.errors -isnot [array]) {
                throw 'Unexpected Semgrep report format.'
            }
            @{
                findings = $document.results.Length
                errors = $document.errors.Length
            }
        }
        'DependencyCheck' {
            if ($document.dependencies -isnot [array]) {
                throw 'Unexpected Dependency-Check report format.'
            }
            $findings = 0
            foreach ($dependency in $document.dependencies) {
                $vulnerabilities = $dependency.vulnerabilities
                if ($null -ne $vulnerabilities) {
                    if ($vulnerabilities -isnot [array]) {
                        throw 'Unexpected Dependency-Check vulnerabilities format.'
                    }
                    $findings += $vulnerabilities.Length
                }
            }
            @{
                dependencies = $document.dependencies.Length
                findings = $findings
            }
        }
        'Trivy' {
            if ($document.SchemaVersion -ne 2 -or
                ($null -ne $document.Results -and $document.Results -isnot [array])) {
                throw 'Unexpected Trivy report format.'
            }
            $counts = @{ high = 0; critical = 0 }
            foreach ($result in $document.Results) {
                foreach ($vulnerability in $result.Vulnerabilities) {
                    switch -CaseSensitive ($vulnerability.Severity) {
                        'HIGH' { $counts.high++ }
                        'CRITICAL' { $counts.critical++ }
                    }
                }
            }
            $counts
        }
    }
    $json = $summary | ConvertTo-Json
    [System.IO.File]::WriteAllText($Destination, $json, [System.Text.UTF8Encoding]::new($false))
} catch {
    throw 'Scanner summary could not be generated.'
}
