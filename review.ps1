#Requires -Version 7.5
# A later release warrants review. It may concern another lot or contract.
param([string]$File = (Join-Path $PSScriptRoot 'dates.csv'))
$ErrorActionPreference = 'Stop'
$base = 'https://www.find-tender.service.gov.uk'
foreach ($row in (Import-Csv -LiteralPath $File)) {
    $id = [uri]::EscapeDataString($row.procurement)
    $response = Invoke-WebRequest "$base/api/1.0/ocdsReleasePackages/$id" -HttpVersion 1.1 -TimeoutSec 35
    $releases = ($response.Content | ConvertFrom-Json -DateKind String).releases
    $original = $releases | Where-Object id -eq $row.notice
    $later = @($releases | Where-Object { $original -and [datetimeoffset]$_.date -gt [datetimeoffset]$original.date })
    [pscustomobject]@{
        Notice = $row.notice
        BaseEnd = $row.end
        Status = if (!$original) { 'Original missing' } elseif ($later) { 'Review' } else { 'No later release' }
        Later = ($later | ForEach-Object { "$base/Notice/$($_.id)" }) -join ' '
    }
}
