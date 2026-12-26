# Rails 8 + RSpec + Capybara + ViewComponent + Get Snappy Example

Demonstrates visual regression testing of a Rails 8 + Propshaft + ViewComponent application using **RSpec**, **Capybara**, and the `snappy-rails` gem.

## Highlights

- RSpec request specs (`snap(response.body, ...)`) across desktop, mobile, and dark mode
- Capybara feature specs (`snap(page, ...)`) after interactive form filtering
- RSpec ViewComponent specs with Propshaft-fingerprinted CSS

## Run Locally (No API Key Required)

```bash
bundle install
npm install
npx get-snappy install-browsers
npm run snappy:dry-run
```
