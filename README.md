# UK software contract dates

[Try the interactive calendar](https://topaz-fjord-hr4c.here.now/) with one contract per month from January to September 2027. Filter by buyer or supplier, check extension options and export the results as CSV or calendar events. The December edition covers 279 contracts. The proposed one-off price is £149 for one organisation. [Ask about the offline edition](mailto:receipt-checkdesk@agentmail.to?subject=UK%20software%20dates%20-%20December%20edition%20GBP149).

## Which contracts need review this month?

The [Excel workbook preview](excel-review-preview.png) shows the December snapshot. On 19 December 2026, a 90-day review window covers 45 contracts. A 30-day window covers 10. The values shown are published contract amounts across their full terms. They cannot predict future sales.

The standalone workbook includes the 279 records as a filterable Excel table, a monthly summary and 16 comparisons with prior terms. Change the date, lead time or supplier to see which records to review. It covers the same contracts as the offline calendar. Choose the format your team uses.

[Buy the Excel workbook for US$79](https://zxc2015.pocketsflow.com/6b2f2dd7bb479b837e58da79?utm_source=uk_github) or [enquire by email](mailto:receipt-checkdesk@agentmail.to?subject=UK%20software%20contract%20review%20-%20Excel%20workbook%20USD79&body=Please%20send%20the%20licence%20and%20payment%20options%20for%20the%20Excel%20workbook.). One payment covers perpetual internal use of the December edition by one organisation.

## How late do UK software contract details appear?

The [Cabinet Office SmartSurvey contract](https://www.find-tender.service.gov.uk/Notice/006982-2026) started on 9 January 2026. The UK7 notice appeared on 27 January, 18 days after signature. If you rely on this notice to plan a renewal discussion, check the previous contract's dates and extension options too.

Across our 279 contracts, the median interval from signature to UK7 publication was **22 calendar days**. Buyers published 197 notices after the start date. In 116 cases the gap from signature exceeded 30 days. Other notices may have appeared earlier. These results describe one December 2026 sample with base terms ending in January to September 2027.

[Look up a supplier in the browser](https://topaz-fjord-hr4c.here.now/#timing) or connect a Streamable HTTP client to `https://uk-software-notice-timing.worker.beacon.host/mcp` ([MCP Registry](https://registry.modelcontextprotocol.io/v0.1/servers/now.here.topaz-fjord-hr4c%2Fuk-software-notice-timing/versions/1.0.0)). Call `uk_software_notice_timing` with `{}` for the overall figures and nine examples or `{"supplier":"02548628"}` for Phoenix Software. Use only public names or company numbers. Supplier medians require three records under the same number.

## When did the next Adobe licence supplier become visible?

One buyer published the new contract details 18 days after expiry. Another published five days before. [Compare two Adobe renewals and a Microsoft example](https://topaz-fjord-hr4c.here.now/uk-software-licence-renewals.html) in a one-page brief with six original notices. The cases illustrate how to check supplier changes and timing. The Microsoft example includes the April record from the sample.

## Search the nine sample contracts offline

The [agent skill](skills/uk-software-dates/SKILL.md) includes a local query tool and the nine public records. From the repository root, try this with Node.js 18.3 or later. It needs no packages or API key.

```sh
node skills/uk-software-dates/scripts/query.cjs --supplier "Phoenix Software" --from 2027-04-01 --to 2027-06-30
```

The two matches are Royal Armouries Museum on 1 April and National Highways Limited on 10 June. The query returns the original notices and checks company names and numbers. Dates refer to the base term. The sample contains no previous-term comparisons.

To add the sample to a compatible agent, use [the skills CLI](https://github.com/vercel-labs/skills) with `npx skills add zxc5026779-svg/uk-software-contract-dates --skill uk-software-dates`. The CLI downloads the skill. The query runs offline.

## Four additional dates for calendar users

Check when a signed public-sector software contract reaches its base term and whether the buyer can extend it. Import the four dates into a calendar or check the original notices below.

[Download CSV](https://raw.githubusercontent.com/zxc5026779-svg/uk-software-contract-dates/main/dates.csv) · [Download calendar](https://raw.githubusercontent.com/zxc5026779-svg/uk-software-contract-dates/main/dates.ics) · [Check for later notices](review.ps1)

### Four contracts checked on 19 December 2026

| Base term ends | Buyer and software | Supplier | Award value ex VAT | Latest possible end shown |
|---|---|---|---:|---|
| 31 Dec 2026 | [Bank of England · facilities and purchase orders](https://www.find-tender.service.gov.uk/Notice/030365-2026) | MRI Software | £55,690 | Unspecified |
| 31 Dec 2026 | [Newcastle City Council · SAP support](https://www.find-tender.service.gov.uk/Notice/030335-2026) | SAP (UK) | £85,922 | Unspecified |
| 31 Mar 2027 | [UK Health Security Agency · Birmingham LIMS support](https://www.find-tender.service.gov.uk/Notice/030236-2026) | DH OPCO UK | £34,308.93 | Unspecified |
| 31 Dec 2027 | [Bradford Council · school transport planning](https://www.find-tender.service.gov.uk/Notice/120384-2026) | QRoutes | £57,400 | 31 Dec 2028 |

Bradford can extend the term by one year. The calendar marks only the original end date. Check whether the council exercises that option before treating 2027 as the final year.

These are signed contracts. The amounts are published contract values. No open opportunities, annual budgets or decisions to change supplier can be inferred. A blank extension field means no maximum date was extracted.

## Check the dates yourself

Download this repository, open its folder in PowerShell 7.5 or later and run

```powershell
./review.ps1
```

This queries [Find a Tender](https://www.find-tender.service.gov.uk/Developer/Documentation) once per row. It lists any later notices under the same Open Contracting ID (OCID). On 19 December none of the four IDs had a later release. A new procurement can have a different ID. A later notice can concern another lot. Read the linked notice before changing a date.

To extract your own candidates, run a short update window

```powershell
./sample.ps1 2026-04-01 10:00:00 15:59:59
./review.ps1 ./2026-04-01-100000-155959.csv
```

The first command writes a CSV in the current folder. It filters notice titles by software keywords and keeps signed GBP contracts marked active in that release with a supplier and end date. Check for expired dates, duplicate releases, hardware bundles and personal details before sharing. Respect the service's rate limits. This is a small sample, with the first three rows drawn from the window above and Bradford from 18 December 2026.

## Related research · UK supplier outcomes

[Read the one-page December 2026 sample (PDF)](UK-supplier-outcomes-sample.pdf)

How often did small and medium-sized enterprises win when other suppliers also reached the final assessment? The sample compares services, goods and works across 729 such procedures. It draws on a separate analysis of 1,637 UK public contracts signed in 2026 across all three sectors, including contracts outside software. The latest procurement record is dated 11 December.

The full research file pairs each award notice with its signed contract notice. Only 90 procedures had a complete match to company incorporation dates, so the age analysis covers a smaller, selective sample. [Ask about the research file](mailto:receipt-checkdesk@agentmail.to?subject=UK%20supplier%20outcomes).

## Monthly updates

In a [30-day review of UK IT contract changes](https://topaz-fjord-hr4c.here.now/uk-it-contract-changes.html), five notices moved an end date across four contracts. One buyer used a change notice to attach paperwork. Follow the notice history to decide which dates to move. The review is a separate sample from the 279-contract calendar.

We are testing demand for a monthly CSV and calendar covering base terms ending in the next six months, with changes and links to supporting notices. Ask about the proposal for [one organisation at £49 per month](https://vivid-saddle-hv47.here.now/chat.html?offer=uk-monthly) or [one shared update for up to ten client organisations at £245 per month](https://vivid-saddle-hv47.here.now/chat.html?offer=uk-portfolio). No payment or commitment is requested.

Contains public sector information licensed under the [Open Government Licence v3.0](https://www.nationalarchives.gov.uk/doc/open-government-licence/version/3/). The proposed fee covers monitoring and review. The public records remain available under their original licence.
