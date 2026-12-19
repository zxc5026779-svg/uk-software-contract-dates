#Requires -Version 7.5
# One candidate per matching contract in a release. Review before sharing.
param([datetime]$Day = '2026-12-18', [string]$From = '00:00:00', [string]$To = '23:59:59')
$ErrorActionPreference = 'Stop'
$date = $Day.ToString('yyyy-MM-dd')
$url = "https://www.find-tender.service.gov.uk/api/1.0/ocdsReleasePackages?updatedFrom=${date}T$From&updatedTo=${date}T$To&limit=100"
$name = if ($From -eq '00:00:00' -and $To -eq '23:59:59') { $date } else { "$date-$From-$To".Replace(':','') }
$terms = '\b(software|saas|crm|erp|ehr|epr|cloud hosting|microsoft|oracle|adobe|autodesk|atlassian|servicenow|salesforce|vmware|google workspace|data platform|power bi|sap|tableau|zoom|m365|lims)\b'
$count = $signed = 0
$rows = while ($url) {
    for ($try = 1; $try -le 3; $try++) {
        try {
            $raw = Invoke-WebRequest -Uri $url -HttpVersion 1.1 -TimeoutSec 35
            break
        } catch {
            if ($_.Exception.Response -or $try -eq 3) { throw }
            Start-Sleep -Seconds 3
        }
    }
    $page = $raw.Content | ConvertFrom-Json -DateKind String
    $url = $page.links.next
    $count += $page.releases.Count
    foreach ($r in $page.releases) {
        $title = ([string]$r.tender.title -replace '\s+',' ').Trim()
        foreach ($c in $r.contracts) {
            if ($c.status -ne 'active' -or !$c.dateSigned -or !$c.period.endDate) { continue }
            $signed++
            if ($title -notmatch $terms -or $c.value.currency -ne 'GBP') { continue }
            $award = $r.awards | Where-Object id -eq $c.awardID
            if (!$award.suppliers.name) { continue }
            [pscustomobject][ordered]@{
                notice = $r.id
                procurement = $r.ocid
                contract = $c.id
                buyer = $r.buyer.name
                supplier = $award.suppliers.name -join ' / '
                title = $title
                gbp = $c.value.amount
                signed = ([string]$c.dateSigned).Substring(0,10)
                start = if ($c.period.startDate) {([string]$c.period.startDate).Substring(0,10)}
                end = ([string]$c.period.endDate).Substring(0,10)
                extension = if ($c.period.maxExtentDate) {([string]$c.period.maxExtentDate).Substring(0,10)} elseif ($c.hasRenewal) {'Check notice'}
                option = if ($c.hasOptions) {'Check notice'}
                source = "https://www.find-tender.service.gov.uk/Notice/$($r.id)"
                licence = 'Contains public sector information licensed under the Open Government Licence v3.0. https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/'
            }
        }
    }
}
$rows | Export-Csv (Join-Path (Get-Location) "$name.csv") -Encoding utf8BOM
"$name releases=$count signed=$signed titleMatches=$(@($rows).Count)"
