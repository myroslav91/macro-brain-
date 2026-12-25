# MacroBrain for n8n

**An n8n template that automates macro research: it collects more than 100 interconnected weekly indicators, merges them into composite readings, adds economic events and news feeds, and delivers structured daily, weekly and monthly briefings.**

> **Disclaimer:** This is educational and research software. It is **not** investment advice, it does not produce trading signals, and nothing in this repository is a recommendation to buy or sell any instrument. Use it at your own risk. See the [Disclaimer](#disclaimer) section.

---

## Table of contents

1. [What this is](#what-this-is)
2. [What you get](#what-you-get)
3. [How it works](#how-it-works)
4. [Indicator coverage](#indicator-coverage)
5. [Composite indicators](#composite-indicators)
6. [Outputs](#outputs)
7. [Requirements](#requirements)
8. [Setup](#setup)
9. [Customising the template](#customising-the-template)
10. [Repository structure](#repository-structure)
11. [Limitations and notes](#limitations-and-notes)
12. [Roadmap](#roadmap)
13. [Licence](#licence)
14. [Support the project](#support-the-project)
15. [Disclaimer](#disclaimer)

---

## What this is

Macro research usually means opening dozens of tabs: yield curves, credit spreads, funding markets, housing data, labour data, commodities, positioning reports, central-bank balance sheets, and the news on top of all that. MacroBrain turns that routine into an automated n8n pipeline.

It was built as a personal research tool and is shared here as a template. The idea is simple: collect the data once, keep it in a consistent structure, compute the relationships between indicators, and produce a readable briefing, so you spend your time thinking about the picture and not on gathering the pieces.

The template is built entirely on free, public data sources (see [Requirements](#requirements)).

## What you get

- **A set of n8n workflows** that collect, clean, merge and summarise macro data.
- **More than 100 indicators** across rates, credit, liquidity, FX, equities, volatility, sentiment, housing, labour, commodities, central banks and positioning.
- **Composite indicators** that combine related series (for example housing and consumer/labour) into one reading.
- **Economic-event and news feeds** (macro, commodities, central banks) merged into the same picture.
- **Structured daily, weekly and monthly briefings**, optionally written by a language model you connect with your own API key.
- **Clear setup notes** and placeholders instead of any hard-coded keys.

## How it works

```
Data sources                  n8n workflows                      Output
-----------                   -------------                      ------
FRED, ECB, Bundesbank,   -->  1. Collect (HTTP requests)    -->  Daily briefing
CFTC, market data,            2. Clean and standardise           Weekly briefing
news and calendar feeds       3. Merge by indicator label        Monthly summary
                              4. Compute composites and          (optional: saved to
                                 ratios/spreads                   Google Sheets)
                              5. Format the briefing input
                              6. Optional: LLM summary step
```

1. **Collect.** HTTP Request nodes pull series and feeds on a schedule.
2. **Standardise.** Code nodes unify dates, labels and units so different sources can be compared.
3. **Merge.** Related indicators are merged by label, so a composite always finds the series it needs.
4. **Compute.** Spreads, ratios and composite readings are calculated (for example BAA-AAA, HY-IG, IORB-SOFR, oil/copper, gold/oil, wheat-corn).
5. **Brief.** The result is formatted as a structured input and, if you add an LLM node and your own key, turned into a written briefing.

## Indicator coverage

The template covers the following groups. Not every series needs to be active; you can switch groups on or off.

### News and economic events
- Macro and commodity news (agriculture, metals, natural gas, oil, central banks, market news)
- Economic events (CPI, PMI and other releases)
- Citi Economic Surprise Index
- ZEW

### FX and the dollar
- DXY
- USD/CAD, EUR/USD, GBP/USD, USD/JPY, USD/CNH
- EUR/CHF, AUD/JPY
- EM broad dollar index

### Equities and sectors
- SPY, NASDAQ, DAX
- Euro stock, Euro banks
- Sector ETFs: XLY, XLP, XLF, XLU, XLE, XLK, XLV
- Size and style: IWM, IVE, IVM

### Volatility and sentiment
- VIX and VIX term structure
- AAII investor sentiment
- CNN Fear & Greed
- Put/call ratios: total, equity, index, S&P 500

### Rates and the yield curve
- US Treasuries: 2Y, 10Y, 30Y
- 3-month T-bills
- Fed funds rate
- Germany 10Y (10Y Bund rate), Italy 10Y, Japan 10Y
- Euro area 10Y AAA spread

### Credit and financial conditions
- Chicago Fed NFCI
- GS Financial Conditions Index
- Credit spreads: BAA-AAA, BB, CCC, HY, IG, HY-IG
- EMBI spread
- iTraxx Euro HY
- Bank lending data

### Liquidity and funding markets
- Fed balance sheet
- IORB, SOFR, IORB-SOFR
- Dollar funding stress
- Treasury General Account (TGA)
- Bank reserves
- Reverse repo and repo
- Standing Repo Facility (SRF) usage
- Discount window
- Fed central bank liquidity swaps
- Money market flows
- Commercial paper: Tier-2 CP / total CP outstanding ratio, financial CP outstanding
- 3-month financial / non-financial T-bills

### Euro area and central banks
- ECB balance sheet
- ECB deposit facility rate
- Eurosystem balance sheet
- Euro composite index

### Labour and consumer
- Weekly jobless claims
- Average weekly hours
- Prime-age participation rate and prime-age employment rate
- Real disposable income
- Personal savings rate
- Revolving credit
- Consumer expectations
- Atlanta Fed wage growth
- Kansas City Fed LMCI momentum
- Total notices and workers affected (layoff notices)
- Weekly Economic Index (WEI)

### Housing
- Months of supply
- Housing starts and building permits
- Pending, existing and new home sales
- FHFA House Price Index

### Commodities
- Prices: gold, oil, copper, natural gas, soybeans, aluminium, wheat, corn
- Indices: GSCI, Baltic Dry Index
- Ratios and spreads: oil/copper, gold/oil, wheat-corn spread
- Weekly US energy data: oil production, crude oil inventory, distillate inventory, gasoline inventory

### Positioning (CFTC Commitments of Traders)
- FX: EUR, CAD, CHF, GBP, JPY
- Equities and rates: S&P 500, 10Y Treasury
- Volatility: VIX
- Metals: gold, copper
- Energy: crude oil, natural gas
- Agriculture: soybeans, wheat, corn

### Global growth and credit
- China credit impulse

## Composite indicators

Several related series are combined into one reading so the briefing is not a wall of individual numbers. Examples:

- **Housing composite**, built from permits, starts, sales, supply and price data.
- **Consumer and labour composite**, built from jobless claims, hours, participation, income, savings and expectations.
- **Credit and funding composites**, built from spreads, funding-market and liquidity readings.

Composites are computed in n8n Code nodes, so you can open them, read the logic, and change the weights or the inputs.

## Outputs

- **Daily briefing:** what moved, what was released, and which indicators changed state.
- **Weekly briefing:** a structured summary across all indicator groups.
- **Monthly summary:** a longer roll-up of the month.
- **Optional storage:** results can be written to Google Sheets or another store of your choice.

The written briefing step is optional. Without an LLM node, you still get the structured data and composites. With one, you connect your own provider and key.

## Requirements

- **n8n**, self-hosted or n8n Cloud. Check the version noted in the workflow files.
- **A FRED API key** (free). Create one in your FRED account.
- **Optional:** an API key for a language model provider, if you want written briefings.
- **Optional:** a Google account if you want to save results to Google Sheets.
- **Data sources:** FRED, ECB Data Portal, Bundesbank, CFTC, and public news and calendar feeds. Some feeds, such as the economic calendar and some news sites, are third-party and have their own terms of use. **Check each source's terms before relying on it or redistributing its data.** The template ships with code and placeholders, not with the data itself.

No keys are included in this repository. Anything that needs a key uses a placeholder such as `YOUR_FRED_API_KEY`.

## Setup

1. **Import the workflows.** In n8n, open *Workflows → Import from file* and import each JSON file from the `workflows/` folder.
2. **Create credentials.** Add your own credentials in n8n. For FRED, use an HTTP *Query Auth* credential with the parameter name `api_key` and your key as the value. Don't paste keys into node URLs.
3. **Replace placeholders.** Search each workflow for `YOUR_` and fill in your own values (sheet IDs, folder IDs, email addresses, model provider).
4. **Test manually.** Run each workflow once with *Execute workflow* and check the output of the merge and composite nodes.
5. **Schedule.** Turn on the schedule triggers when the manual runs look correct.
6. **Optional:** connect an LLM node and your own key to produce the written briefings.

Read the sticky notes on each workflow canvas, which explain each step.

## Customising the template

- **Add an indicator:** duplicate an HTTP Request node, change the series ID or URL, and give it a unique label so the merge step can find it.
- **Remove an indicator group:** disconnect the group's merge input and its entries in the composite code.
- **Change a composite:** open the Code node and edit the list of inputs or the weights.
- **Change the schedule:** edit the Cron or Schedule Trigger nodes.
- **Change the briefing:** edit the text of the prompt or formatting node.

## Repository structure

```
macrobrain-n8n/
├── README.md
├── LICENSE
├── .github/
│   └── FUNDING.yml
├── docs/
│   └── architecture.png
├── workflows/          # sanitised n8n workflow JSON files
├── examples/           # sample outputs with public or fake data
```

## Limitations and notes

- **Research prototype.** The template collects and organises data. It has not been proven to predict markets.
- **Data quality.** Public series are revised, delayed, or occasionally discontinued. Check the latest observation date in each briefing.
- **Source changes.** Free feeds can change format or disappear. Expect to maintain the HTTP nodes.
- **No guarantees.** Output from any language model can be wrong or inconsistent. Verify against the primary data.
- **Rate limits.** Some free APIs limit requests. Spread schedules out if you hit limits.
- **Not a signal service.** The template does not generate trade ideas, entries, exits or position sizes.

## Roadmap

- Cleaner per-indicator documentation (source, frequency, series ID)
- A surprise index built from the economic calendar
- Optional database storage for long histories
- A public, dated forecast log with scoring against a baseline
- More non-US coverage (Japan, China, other emerging markets)

Ideas and pull requests are welcome.

## Licence

Released under the MIT Licence. See [`LICENSE`](LICENSE). Third-party data remains subject to its providers' terms.

## Support the project

If this template saved you time, you can support its maintenance:

- Ko-fi: `https://ko-fi.com/mirmiroslav51158`
- Buy Me a Coffee: `https://buymeacoffee.com/myro342`

A paid Starter Kit with a step-by-step setup guide and video walkthrough may be available. See the links above.

## Disclaimer

This repository is provided for educational and research purposes only. It is not investment, financial, legal or tax advice, and it is not an offer or solicitation to buy or sell any security or instrument. Markets involve risk, including loss of capital. The author makes no warranty of any kind, express or implied, about the accuracy, completeness or fitness of the software or any data it produces. You are solely responsible for your own decisions.

