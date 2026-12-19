const { parseArgs } = require('node:util')
const { records, ...provenance } = require('../assets/records.json')

function query() {
  const string = { type: 'string' }
  const { values: { from, to, buyer, supplier, prior } } = parseArgs({
    options: { from: string, to: string, buyer: string, supplier: string, prior: { type: 'boolean' } }
  })
  for (const date of [from, to]) {
    if (date === undefined) continue
    if (!/^\d{4}-\d{2}-\d{2}$/.test(date) || !Number.isFinite(Date.parse(date)) ||
        new Date(date).toISOString().slice(0, 10) !== date) {
      throw new Error('Use a valid date in YYYY-MM-DD format.')
    }
  }
  if (from && to && from > to) throw new Error('--from must be on or before --to.')
  const hasHistory = Object.hasOwn(records[0], 'prior_notice')
  if (prior && !hasHistory) throw new Error('The sample has no prior-term comparisons.')
  const matches = (term, ...fields) => !term ||
    fields.some(field => field && field.toLowerCase().includes(term.toLowerCase()))
  const rows = records.filter(r =>
    (!from || r.end >= from) && (!to || r.end <= to) && (!prior || r.prior_notice) &&
    matches(buyer, r.buyer) && matches(supplier, r.supplier, r.register_name, r.company)
  ).sort((a, b) => a.end.localeCompare(b.end))
  return { edition: hasHistory ? 'December 2026' : 'December 2026 sample',
    total: records.length, count: rows.length, ...provenance, records: rows }
}

try {
  console.log(JSON.stringify(query()))
} catch (error) {
  console.error(error.message)
  process.exitCode = 1
}
