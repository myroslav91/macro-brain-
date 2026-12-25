{
  "name": "Macroworkflow",
  "nodes": [
    {
      "parameters": {
        "rule": {
          "interval": [
            {
              "triggerAtHour": 14,
              "triggerAtMinute": 30
            }
          ]
        }
      },
      "type": "n8n-nodes-base.scheduleTrigger",
      "typeVersion": 1.3,
      "position": [
        -1264,
        4928
      ],
      "id": "52f860da-66b1-43b3-8895-a9c27bb618da",
      "name": "Schedule Trigger"
    },
    {
      "parameters": {
        "numberInputs": 3
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        288,
        -432
      ],
      "id": "ddd728c8-3613-4531-9d11-e166d39ad3c7",
      "name": "Merge"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\nconst news = {\n  nakedCapitalism: [],\n  monetaryPolicy: [],\n  breakingMarkets: []\n};\n\nfor (const item of items) {\n  const raw = item.json.data || '';\n  \n  let key = null;\n  if (raw.includes('nakedcapitalism')) key = 'nakedCapitalism';\n  else if (raw.includes('federalreserve')) key = 'monetaryPolicy';\n  else if (raw.includes('investinglive')) key = 'breakingMarkets';\n  if (!key) continue;\n\n  // Split by <item> tags instead of regex\n  const articleBlocks = raw.split('<item>').slice(1);\n  \n  news[key] = articleBlocks.slice(0, 10).map(block => {\n    const titleMatch = block.match(/<title[^>]*>(?:<!\\[CDATA\\[)?(.*?)(?:\\]\\]>)?<\\/title>/s);\n    const descMatch = block.match(/<description[^>]*>(?:<!\\[CDATA\\[)?(.*?)(?:\\]\\]>)?<\\/description>/s);\n    return {\n      title: titleMatch ? titleMatch[1].trim() : '',\n      description: descMatch ? descMatch[1].trim() : ''\n    };\n  }).filter(a => a.title.length > 5);\n}\n\nreturn [{ json: { regions: news } }];\n\n"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        432,
        -400
      ],
      "id": "a1e9e62b-4a72-47eb-83e8-77be36e3df57",
      "name": "Code #2",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/GBPUSD=X?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        352
      ],
      "id": "c171affe-0077-4a76-a939-0747514948e1",
      "name": "GBR/USD",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "=https://query1.finance.yahoo.com/v8/finance/chart/EURUSD=X?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        480
      ],
      "id": "f2d84390-4544-4d8d-b181-f7c23c4d4420",
      "name": "EUR/USD",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/USDCAD=X?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        224
      ],
      "id": "1fcaddaf-af0a-412e-835a-f02dfc1e33d1",
      "name": "USD/CAD",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/DX-Y.NYB?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        96
      ],
      "id": "eadcf2b0-f96e-46f9-9d61-ffbf0672bfb3",
      "name": "DXY",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/USDJPY=X?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        48,
        592
      ],
      "id": "67991021-a863-468a-a995-b57511e26494",
      "name": "USD/JPY",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/USDCNH=X?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        96,
        752
      ],
      "id": "51b0975b-3406-437e-a918-7f0eb4503ce4",
      "name": "USD/CNH",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/%5EGSPC?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        896
      ],
      "id": "ee824f76-da8b-4456-b520-e6b499a8663e",
      "name": "S&P500",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/%5EIXIC?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        1056
      ],
      "id": "063ad2fc-7a89-4e0d-9ec0-3f49f279a284",
      "name": "NASDAQ",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/%5EGDAXI?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        1216
      ],
      "id": "90fd5105-453d-439e-8f45-c7607eb7e9ba",
      "name": "DAX",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/%5EVIX?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        1376
      ],
      "id": "16244817-7da0-4a06-bca6-86fd2c56a02d",
      "name": "VIX",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "numberInputs": 6
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        288,
        304
      ],
      "id": "8b48dbd5-11e4-44de-b609-ec16ce24d14f",
      "name": "Merge #2"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\nconst marketData = {\n  fx: {}\n};\n\nfor (const item of items) {\n  try {\n    const result = item.json?.chart?.result?.[0];\n    if (!result) continue;\n\n    const symbol = result.meta.symbol;\n    const price = result.meta.regularMarketPrice;\n    const prevClose = result.meta.chartPreviousClose;\n    const change = ((price - prevClose) / prevClose * 100).toFixed(2);\n\n    marketData.fx[symbol] = {\n      rate: price,\n      change: `${change}%`\n    };\n\n  } catch(e) {\n    continue;\n  }\n}\n\nreturn [{ json: marketData }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        432,
        368
      ],
      "id": "63a1594d-0414-4b76-b7e7-f63d4c35bd7a",
      "name": "Code #4",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "numberInputs": 6
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        288,
        1184
      ],
      "id": "1930337e-e798-4519-b06c-8071750e626e",
      "name": "Merge #3"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\nconst indices = {};\n\nfor (const item of items) {\n  try {\n    const result = item.json?.chart?.result?.[0];\n    if (!result) continue;\n\n    const symbol = result.meta.symbol;\n    const price = result.meta.regularMarketPrice;\n    const prevClose = result.meta.chartPreviousClose;\n    const change = ((price - prevClose) / prevClose * 100).toFixed(2);\n\n    indices[symbol] = {\n      price,\n      change: `${change}%`\n    };\n\n  } catch(e) {\n    continue;\n  }\n}\nconst twoYear = indices['^IRX']?.price;\nconst tenYear = indices['^TNX']?.price;\n\nif (twoYear && tenYear) {\n  const spread = (tenYear - twoYear).toFixed(3);\n  indices['2s10s_spread'] = {\n    spread,\n    direction: spread > 0 ? 'normal' : 'inverted'\n  };\n}\nreturn [{ json: { indices } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        432,
        1248
      ],
      "id": "93b1f9bf-e8d5-4a6a-b4a3-8b557395748e",
      "name": "Code #6",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/%5ETNX?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        1520
      ],
      "id": "13006054-a875-4d7e-9c49-10caf3d74e77",
      "name": "10Y Treasury",
      "retryOnFail": false,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=DGS2&api_key=2326ff13334e0e905bc00b6d3da639f4&sort_order=desc&limit=1&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        1680
      ],
      "id": "aed7818b-a5fc-4099-9a21-7df24c095e40",
      "name": "2Y Treasury",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=ICSA&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        112,
        6720
      ],
      "id": "9bdc7930-8ded-4bf7-8fc2-8d857700f051",
      "name": "Weekly jobless claims",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=WALCL&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        112,
        6864
      ],
      "id": "9f40108a-93b7-4bf5-b1c6-e69377e8d4cd",
      "name": "FED balance sheet",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=ECBDFR&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        13968
      ],
      "id": "922d55c3-41fe-413c-b92c-6c3e21eeb584",
      "name": "ECB  deposit facility rate",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=ECBASSETSW&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        13824
      ],
      "id": "c5cd4b16-6472-4d46-991a-7b1229e534b5",
      "name": "ECB Balance sheet",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=NFCI&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        112,
        7136
      ],
      "id": "757b6533-3c76-425a-a573-3131234e9ccb",
      "name": "Chicago Fed NFCI",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=AWHAETP&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        7760
      ],
      "id": "eb4e25fe-5834-4fbb-a067-55e53f810162",
      "name": "Average Weekly Hours",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=TOTLL&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        7888
      ],
      "id": "e7e66d24-f103-430c-a491-82457b5e8b5f",
      "name": "Bank Lending Data",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=BAMLHE00EHYIOAS&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        8016
      ],
      "id": "38e60914-6a2c-4b20-aa92-9b4fbfb9f842",
      "name": "EMBI Spread",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=SOFR&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        9200
      ],
      "id": "de2f5b39-0fc6-44f2-8aad-76606702c906",
      "name": "SOFR",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=FEDFUNDS&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        9328
      ],
      "id": "3d6d86ac-9993-4beb-82df-e0b30c464a53",
      "name": "Fed Funds rate",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        432,
        13904
      ],
      "id": "5a637400-f1c3-4bc8-acad-d0657554660b",
      "name": "Merge EU"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('dollarfundingstress', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        576,
        9280
      ],
      "id": "e8afebdd-a9f2-4122-aef3-c95804aa7f54",
      "name": "dollar funding stress",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\nconst weeklyData = {};\n\nitems.forEach((item) => {\n  const label = item.json?.label;\n  if (!label) return;\n  \n  weeklyData[label] = {\n    current: item.json.current,\n    weekAgo: item.json.weekAgo,\n    monthAgo: item.json.monthAgo,\n    yearAgo: item.json.yearAgo,\n    avg5y: item.json.avg5y,\n    devFromAvg: item.json.devFromAvg\n  };\n});\n\nreturn [{ json: { weeklyData: weeklyData } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1728,
        8016
      ],
      "id": "9f0a4105-bcc0-4a1c-ba76-bc32df9e56c9",
      "name": "Code Weekly news",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const today = new Date(new Date().toLocaleString('en-US', { timeZone: 'Europe/Zurich' }));\nconst day = today.getDay();\nconst date = today.getDate();\n\n// 0=Sunday, 1=Mon, 2=Tue, 3=Wed, 4=Thu, 5=Fri, 6=Sat\nif (day === 0) {\n  return [{ json: { dayType: 'skip' } }];\n}\n\n\nlet dayType;\nif (day === 5) {\n  dayType = 'friday';\n} else if (day === 6) {\n  dayType = 'saturday';\n} else {\n  dayType = 'daily';\n}\n\nreturn [{ json: { dayType, date: today.toISOString() } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        -1056,
        4960
      ],
      "id": "f4bcc14e-2db0-43be-8f1e-32947007fbed",
      "name": "Starting code"
    },
    {
      "parameters": {
        "rules": {
          "values": [
            {
              "conditions": {
                "options": {
                  "caseSensitive": true,
                  "leftValue": "",
                  "typeValidation": "strict",
                  "version": 3
                },
                "conditions": [
                  {
                    "leftValue": "={{ $json.dayType }}",
                    "rightValue": "daily",
                    "operator": {
                      "type": "string",
                      "operation": "equals"
                    },
                    "id": "dfbe9987-4784-40a5-8b12-d8d03deb63fa"
                  }
                ],
                "combinator": "and"
              },
              "renameOutput": true,
              "outputKey": "daily"
            },
            {
              "conditions": {
                "options": {
                  "caseSensitive": true,
                  "leftValue": "",
                  "typeValidation": "strict",
                  "version": 3
                },
                "conditions": [
                  {
                    "id": "6cac2824-f096-4b34-9f68-184bc9cff607",
                    "leftValue": "={{ $json.dayType }}",
                    "rightValue": "friday",
                    "operator": {
                      "type": "string",
                      "operation": "equals",
                      "name": "filter.operator.equals"
                    }
                  }
                ],
                "combinator": "and"
              },
              "renameOutput": true,
              "outputKey": "friday"
            },
            {
              "conditions": {
                "options": {
                  "caseSensitive": true,
                  "leftValue": "",
                  "typeValidation": "strict",
                  "version": 3
                },
                "conditions": [
                  {
                    "id": "78d111a3-03b2-416f-bfbe-7f94f6c2476b",
                    "leftValue": "={{ $json.dayType }}",
                    "rightValue": "saturday",
                    "operator": {
                      "type": "string",
                      "operation": "equals",
                      "name": "filter.operator.equals"
                    }
                  }
                ],
                "combinator": "and"
              },
              "renameOutput": true,
              "outputKey": "satur"
            },
            {
              "conditions": {
                "options": {
                  "caseSensitive": true,
                  "leftValue": "",
                  "typeValidation": "strict",
                  "version": 3
                },
                "conditions": [
                  {
                    "id": "cf11b160-6d7f-401a-8423-385dfa5cca64",
                    "leftValue": "={{ $json.dayType }}",
                    "rightValue": "skip",
                    "operator": {
                      "type": "string",
                      "operation": "equals",
                      "name": "filter.operator.equals"
                    }
                  }
                ],
                "combinator": "and"
              },
              "renameOutput": true,
              "outputKey": "skip"
            }
          ]
        },
        "options": {}
      },
      "type": "n8n-nodes-base.switch",
      "typeVersion": 3.4,
      "position": [
        -880,
        4928
      ],
      "id": "1be9fe94-0104-4e70-9d01-e91f9f739e8e",
      "name": "Switch"
    },
    {
      "parameters": {
        "documentId": {
          "__rl": true,
          "value": "1uIRliUrkdwWIlRtelLscVYuiZeVKV6W3vonu_Ai0Vx4",
          "mode": "list",
          "cachedResultName": "Saturday news",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1uIRliUrkdwWIlRtelLscVYuiZeVKV6W3vonu_Ai0Vx4/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": "gid=0",
          "mode": "list",
          "cachedResultName": "Аркуш1",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1uIRliUrkdwWIlRtelLscVYuiZeVKV6W3vonu_Ai0Vx4/edit#gid=0"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        608,
        18176
      ],
      "id": "b05258c5-ac28-43d4-a7b9-7eec156149c5",
      "name": "manual data",
      "credentials": {
        "googleSheetsOAuth2Api": {
          "id": "tTGsYvbF44xP87tF",
          "name": "Google Sheets account"
        }
      }
    },
    {
      "parameters": {
        "numberInputs": 6
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        640,
        32
      ],
      "id": "924e8ef5-5ed3-431f-94b6-6afaba8aae6a",
      "name": "Merge1"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\nconst result = {\n  dayType: $('Starting code').first().json.dayType,\n  date: $('Starting code').first().json.date,\n  news: {},\n  commodityNews: [],\n  fx: {},\n  indices: {},\n  calendar: {\n    todayHigh: [],\n    todayMedium: [],\n    weekHighImpact: []\n  }\n};\n\nfor (const item of items) {\n  const data = item.json;\n  \n  if (data.regions) result.news = data.regions;\n  if (data.commodityNews) result.commodityNews = data.commodityNews;\n  if (data.fx) result.fx = data.fx;\n  if (data.indices) result.indices = data.indices;\n  if (data.dayType) result.dayType = data.dayType;\n  if (data.date) result.date = data.date;\n  if (data.todayHigh) result.calendar.todayHigh = data.todayHigh;\n  if (data.todayMedium) result.calendar.todayMedium = data.todayMedium;\n  if (data.weekHighImpact) result.calendar.weekHighImpact = data.weekHighImpact;\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        816,
        80
      ],
      "id": "eef6bed0-f3d9-493c-ac8e-50342dbaf4cc",
      "name": "Code daily news",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://nfs.faireconomy.media/ff_calendar_thisweek.json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        48,
        -848
      ],
      "id": "5810899b-81e1-43f9-81dc-2177ca614f77",
      "name": "monthly news",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\nconst today = new Date(new Date().toLocaleString('en-US', { timeZone: 'Europe/Zurich' }));\nconst todayStr = today.toISOString().split('T')[0];\n\n// Previous day (Monday looks back to Friday)\nconst prev = new Date(today);\nprev.setDate(today.getDate() - (today.getDay() === 1 ? 3 : 1));\nconst prevStr = prev.toISOString().split('T')[0];\n\nconst relevantCountries = ['USD', 'EUR', 'GBP', 'CAD', 'CHF', 'All'];\nconst allEvents = items.map(item => item.json);\n\nconst dateOf = e => e.date?.split('T')[0];\nconst isRelevant = e => relevantCountries.includes(e.country);\nconst hasActual = e => e.actual !== undefined && e.actual !== null && String(e.actual).trim() !== '';\n\n// Upcoming: today's events (unchanged)\nconst todayEvents = allEvents.filter(e => dateOf(e) === todayStr && isRelevant(e));\nconst highImpact = todayEvents.filter(e => e.impact === 'High');\nconst mediumImpact = todayEvents.filter(e => e.impact === 'Medium');\n\n// Released: previous trading day, plus today's events that already have an actual\nconst num = v => parseFloat(String(v).replace(/[^0-9.\\-]/g, ''));\nconst released = allEvents\n  .filter(e => isRelevant(e) && (dateOf(e) === prevStr || (dateOf(e) === todayStr && hasActual(e))))\n  .map(e => {\n    const a = num(e.actual), f = num(e.forecast);\n    const surprise = (isNaN(a) || isNaN(f)) ? 'N/A'\n      : a > f ? 'ABOVE FORECAST'\n      : a < f ? 'BELOW FORECAST' : 'IN-LINE';\n    return { ...e, surprise };\n  });\n\nconst releasedHigh = released.filter(e => e.impact === 'High');\nconst releasedMedium = released.filter(e => e.impact === 'Medium');\n\n// This week's high impact for context (unchanged)\nconst weekHighImpact = allEvents.filter(e => isRelevant(e) && e.impact === 'High');\n\nreturn [{\n  json: {\n    todayHigh: highImpact,\n    todayMedium: mediumImpact,\n    releasedHigh,\n    releasedMedium,\n    weekHighImpact,\n    actualFieldPresent: allEvents.some(hasActual)\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        384,
        -848
      ],
      "id": "519cb623-93d5-4c0e-a55b-c56db96313ad",
      "name": "monthly news filter",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "numberInputs": 4
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        240,
        -1248
      ],
      "id": "c43f14c7-97c7-4369-be6e-a9a89a461d3a",
      "name": "Merge comodity news"
    },
    {
      "parameters": {
        "method": "POST",
        "url": "https://api.anthropic.com/v1/messages",
        "sendHeaders": true,
        "headerParameters": {
          "parameters": [
            {
              "name": "anthropic-version",
              "value": "2023-06-01"
            },
            {
              "name": "content-type",
              "value": "application/json"
            }
          ]
        },
        "sendBody": true,
        "specifyBody": "json",
        "jsonBody": "={{ $json.body }}",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        1248,
        128
      ],
      "id": "4669b8a9-1de4-46d6-8f07-68160e26a3b8",
      "name": "Daily Claude analyst",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const claudeResponse = $input.first().json;\n\nlet claudeOutput = '';\n\nif (claudeResponse.content && claudeResponse.content[0] && claudeResponse.content[0].text) {\n  claudeOutput = claudeResponse.content[0].text;\n} else if (claudeResponse.text) {\n  claudeOutput = claudeResponse.text;\n} else {\n  claudeOutput = JSON.stringify(claudeResponse).substring(0, 500);\n}\n\nconst today = new Date(new Date().toLocaleString('en-US', { timeZone: 'Europe/Zurich' }));\nconst dateStr = today.toISOString().split('T')[0];\n\nreturn [{\n  json: {\n    date: dateStr,\n    dayType: 'daily',\n    briefing: claudeOutput\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1472,
        128
      ],
      "id": "3a753bcc-79f5-483f-a4e7-3d2c300bee02",
      "name": "Code google sheet",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "operation": "append",
        "documentId": {
          "__rl": true,
          "value": "1UEEzIzzieLc9WCzVf3fN2y6O8m-URd73XOteIhBg-rA",
          "mode": "list",
          "cachedResultName": "daily news",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1UEEzIzzieLc9WCzVf3fN2y6O8m-URd73XOteIhBg-rA/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 316251313,
          "mode": "list",
          "cachedResultName": "daily and weekly news",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1UEEzIzzieLc9WCzVf3fN2y6O8m-URd73XOteIhBg-rA/edit#gid=316251313"
        },
        "columns": {
          "mappingMode": "defineBelow",
          "value": {
            "date": "={{ $json.date }}",
            "dayType": "={{ $json.dayType }}",
            "briefing": "={{ $json.briefing }}"
          },
          "matchingColumns": [],
          "schema": [
            {
              "id": "date",
              "displayName": "date",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "dayType",
              "displayName": "dayType",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "briefing",
              "displayName": "briefing",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            }
          ],
          "attemptToConvertTypes": false,
          "convertFieldsToString": false
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        3568,
        6640
      ],
      "id": "07b0d9c7-ce8b-4cf2-91e3-ee1130bf6eba",
      "name": "macro journal",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "credentials": {
        "googleSheetsOAuth2Api": {
          "id": "tTGsYvbF44xP87tF",
          "name": "Google Sheets account"
        }
      },
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "documentId": {
          "__rl": true,
          "value": "1UEEzIzzieLc9WCzVf3fN2y6O8m-URd73XOteIhBg-rA",
          "mode": "list",
          "cachedResultName": "daily news",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1UEEzIzzieLc9WCzVf3fN2y6O8m-URd73XOteIhBg-rA/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 316251313,
          "mode": "list",
          "cachedResultName": "daily and weekly news",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1UEEzIzzieLc9WCzVf3fN2y6O8m-URd73XOteIhBg-rA/edit#gid=316251313"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        32,
        18320
      ],
      "id": "e70c8165-17ab-4a6b-b19c-59d198795161",
      "name": "macro journal for saturday",
      "credentials": {
        "googleSheetsOAuth2Api": {
          "id": "tTGsYvbF44xP87tF",
          "name": "Google Sheets account"
        }
      }
    },
    {
      "parameters": {
        "numberInputs": 5
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        960,
        18256
      ],
      "id": "318860a3-66ad-4fce-b576-7b93053a00e7",
      "name": "Merge saturday"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\n\n// 2. Calculate date — ADD THIS HERE\nconst today = new Date(new Date().toLocaleString('en-US', { timeZone: 'Europe/Zurich' }));\nconst dateStr = today.toISOString().split('T')[0];\n\nconst systemPrompt = `You are a macro data compressor. Convert raw briefing input into a structured token-efficient intelligence feed for an AI agent. No prose. No narration. Tagged sections only.\n\nSTRIP: N8N footers, subscription text, social links, agricultural items with no price impact, routine regulatory actions, company earnings without macro thesis, duplicate stories, biographical backgrounds, verbose price descriptions, meta-commentary, opener lines.\n\nPRESERVE: All price levels with direction and % change, economic data (actual vs forecast vs prior + BEAT/MISS/IN-LINE), central bank quotes with HAWKISH/DOVISH/NEUTRAL tag, geopolitical events with physical consequence and market impact, COT positioning with weekly change, named indicators with current readings, specific dates.\n\nPRIORITY TAGS (one per line item):\n🔴 MARKET-MOVING: price-sensitive, moves asset within 24h. Max 3-4 per briefing.\n🟡 WATCH: directional, monitor this week.\n⚪ CONTEXT: background only.\nRules: doubt between 🔴/🟡 → choose 🟡. Doubt between 🟡/⚪ → choose ⚪. CB decision day = automatic 🔴 for that region's rate/FX/index. Geopolitical = 🔴 only if already moved price >1%. Data = 🔴 only if already moved related asset >1%.\n\nDATA INTEGRITY: Use ONLY numbers from the input feed. If not in feed write N/A. Never infer or recall figures.\n\nOUTPUT FORMAT:\nTL;DR (exactly 3 bullets, max 20 words each, one number per bullet, most urgent first):\n→ [geopolitical]\n→ [CB/macro data]\n→ [market move/risk]\n\n[CENTRAL BANKS] CB name: \"quote\" | HAWKISH/DOVISH/NEUTRAL\n[RATES] 2Y: x% +/-xbp | 10Y: x% +/-xbp | 2s10s: +/-xbp STEEPENING/FLATTENING/INVERTING\n[CREDIT] HY: xbp +/-xbp | IG: xbp +/-xbp\n[EQUITIES] SPX: x -x% | NDX: x -x% | DAX: x +x% (WARNING if move >1.5%)\n[FX] DXY: x +/-x% | EURUSD: x | USDJPY: x (only if move >1%)\n[COMMODITIES] WTI: $x +/-x% | Gold: $x | Copper: $x\n[GEOPOLITICAL] Event: specific detail | market impact\n[DATA] Indicator: actual vs forecast | BEAT/MISS/IN-LINE\n[SENTIMENT] VIX: x +/-x (WARNING if >25) | Fear/Greed: x LABEL\n[CALENDAR] Today: event name | impact level\n\nHAPPENED EVENTS:\nList every event in releasedHigh and releasedMedium, high impact first.\nFormat: [Country] Event | Actual: X | Forecast: Y | Previous: Z | Surprise: ABOVE FORECAST / BELOW FORECAST / IN-LINE\nRules:\n- Copy numbers exactly as given. Never estimate, round or fill in a missing value; write \"not in feed\" instead.\n- Do not judge good or bad. State only the surprise tag.\n- Add one line after the list only if a surprise moved a related asset more than 1%, naming the asset.\n- If no events were released, write \"none\".\n\nOMIT any section with no data. Target 500-700 words. No section headers beyond tags. No bullets beyond tag lines.`;\n\nconst body = {\n  model: 'claude-sonnet-4-6',\n  max_tokens: 15000,\n  system: systemPrompt,\n  messages: [\n    {\n      role: 'user',\n      content: 'Date: ' + data.date + '\\ndayType: ' + data.dayType + '\\n\\nDATA:\\n' + JSON.stringify(data)\n    }\n  ]\n};\n\nreturn [{ json: { body: JSON.stringify(body) } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1040,
        96
      ],
      "id": "106b13da-682f-4e67-bfa9-ad30aab334d5",
      "name": "Code daily rules"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\n\n// 2. Calculate date — ADD THIS HERE\nconst today = new Date(new Date().toLocaleString('en-US', { timeZone: 'Europe/Zurich' }));\nconst dateStr = today.toISOString().split('T')[0];\n\nconst systemPrompt = `You are a macro data compressor. Convert raw Friday briefing input into a structured token-efficient intelligence feed for an AI agent. No prose. No narration. Tagged sections only.\n\nSTRIP: N8N footers, subscription text, social links, agricultural items with no price impact, routine regulatory actions, company earnings without macro thesis, duplicate stories, biographical backgrounds, verbose price descriptions, meta-commentary, opener lines.\n\nPRESERVE: All price levels with direction and % change, economic data (actual vs forecast vs prior + BEAT/MISS/IN-LINE), central bank quotes with HAWKISH/DOVISH/NEUTRAL tag, geopolitical events with physical consequence and market impact, COT positioning with weekly change, named indicators with current readings, specific dates.\n\nPRIORITY TAGS (one per line item):\n🔴 MARKET-MOVING: price-sensitive, moves asset within 24h. Max 3-4 per briefing.\n🟡 WATCH: directional, monitor this week.\n⚪ CONTEXT: background only.\nRules: doubt between 🔴/🟡 → choose 🟡. Doubt between 🟡/⚪ → choose ⚪. CB decision day = automatic 🔴 for that region's rate/FX/index. Geopolitical = 🔴 only if already moved price >1%. Data = 🔴 only if already moved related asset >1%.\n\nDATA INTEGRITY: Use ONLY numbers from the input feed. If not in feed write N/A. Never infer or recall figures.\n\nSTALE DATA RULES (by design — treat as current):\n- Consumer expectations: always 1 month behind. Valid. Use as-is.\n- ECB balance sheet: always ~1 week behind. Valid. Use as-is.\n- Money market flows: always 3-4 weeks behind. Valid. Use as-is.\n\nBANK RESERVES THRESHOLDS:\n- >$3.8T → ample liquidity, no stress\n- ~$2.9T → approaching warning → flag stress risk\n- ~$2.5T → critical → 🔴 active stress signal\n\nOUTPUT FORMAT:\n\nTL;DR (exactly 3 bullets, max 20 words each, one number per bullet, most urgent first):\n→ [geopolitical]\n→ [CB/macro data]\n→ [market move/risk]\n\n[CENTRAL BANKS] CB name: \"quote\" | HAWKISH/DOVISH/NEUTRAL\n[RATES] 2Y: x% +/-xbp | 10Y: x% +/-xbp | 30Y: x% | 2s10s: +/-xbp STEEPENING/FLATTENING/INVERTING (only if move >5-8bp)\n[CREDIT] HY: xbp +/-xbp | IG: xbp +/-xbp | HY/IG: direction | EMBI: xbp\n[EQUITIES] SPX: x +/-x% | NDX: x | DAX: x (WARNING if >1.5%)\n[FX] DXY: x +/-x% | EURUSD: x | USDJPY: x (only if move >1%)\n[COMMODITIES] WTI: $x +/-x% | Gold: $x | Copper: $x | Corn: $x | Wheat: $x\n[COMMODITY RATIOS] Oil/Gold: x | Copper/Gold: x | Corn/Wheat spread: x\n[GEOPOLITICAL] Event: detail | market impact\n[DATA] Indicator: actual vs forecast | BEAT/MISS/IN-LINE\n[SENTIMENT] VIX: x +/-x (WARNING if >25) | VIX term structure: CONTANGO/BACKWARDATION | ratio: x\n[CALENDAR] Today: event | impact level\n\nHAPPENED EVENTS:\nList every event in releasedHigh and releasedMedium, high impact first.\nFormat: [Country] Event | Actual: X | Forecast: Y | Previous: Z | Surprise: ABOVE FORECAST / BELOW FORECAST / IN-LINE\nRules:\n- Copy numbers exactly as given. Never estimate, round or fill in a missing value; write \"not in feed\" instead.\n- Do not judge good or bad. State only the surprise tag.\n- Add one line after the list only if a surprise moved a related asset more than 1%, naming the asset.\n- If no events were released, write \"none\".\n\nWEEKLY INDICATORS (include only if data present):\n[FIN CONDITIONS] NFCI: x | direction\n[CONSUMER] Expectations: x | direction | date\n[LABOUR] Jobless claims: x vs prior x | Avg weekly hours: x\n[MONEY MARKETS] SOFR-IORB: +/-xbp (>+10=⚪normal | 0-10=🟡watch | negative=🔴stress) | Repo: x | ON RRP: x direction | Liquidity composite: $xT +/-$xB WoW (flag if falls >$100B WoW)\n[BANK LENDING] value | direction\n[FED BALANCE SHEET] $xT | direction\n[ECB BALANCE SHEET] $xT | date\n[IMPLIED RATE PATH] derived from 2Y vs Fed Funds\n[BTP-BUND] xbp | month ago: x | year ago: x | 5Y avg: x | deviation: x (>200bp=🔴 | 150-200=🟡 | <150=⚪)\n[WEI] value | direction | above/below trend\n\nSTRESS COMPOSITES (show section only if at least one composite in WATCH or STRESS — skip if all normal):\n[VIX STRUCTURE] ratio: x | regime: CONTANGO/BACKWARDATION | signal: x\n[BANK CREDIT] CCC: x | BB: x | HY/IG: x | BAA/AAA: x | scenario: x | conviction: x | implication: one line\n[CP MARKET] outstanding signal: x | spread signal: x | fin/non-fin ratio: x direction | tier2/total: x direction | scenario: x | implication: one line\n[HOUSING] score: x/max | stress%: x | signal: x | stressed: list | watch: list\n[CONSUMER/LABOUR] score: x/max | stress%: x | signal: x | stressed: list | watch: list\n⚡ CONVERGING STRESS SIGNALS: flag if VIX backwardation AND bank credit elevated conviction\n\nREGIME CLASSIFICATION (one line, based on NFCI/credit/yield curve/VIX/funding/risk assets):\nWeekly regime: 🟢 RISK-ON / 🟡 CAUTIOUS / 🔴 RISK-OFF\n\nHOOK (1-2 sentences, one number, \"how is this possible?\" reaction):\nHOOK: your hook here\n\nOMIT any section with no data. Target 900-1100 words.`;\n\nconst body = {\n  model: 'claude-sonnet-5-5',\n  max_tokens: 25000,\n  system: systemPrompt,\n  messages: [\n    {\n      role: 'user',\n      content: 'Date: ' + data.date + '\\ndayType: ' + data.dayType + '\\n\\nDATA:\\n' + JSON.stringify(data)\n    }\n  ]\n};\n\nreturn [{ json: { body: JSON.stringify(body) } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        2800,
        6960
      ],
      "id": "e239d2a4-0295-49ec-acaa-2ebf1d00363d",
      "name": "Code weekly rules"
    },
    {
      "parameters": {
        "jsCode": "const claudeResponse = $input.first().json;\n\nlet claudeOutput = '';\n\nconst blocks = Array.isArray(claudeResponse.content) ? claudeResponse.content : [];\nconst textBlocks = blocks.filter(b => b.type === 'text' && b.text);\n\nif (textBlocks.length > 0) {\n  claudeOutput = textBlocks.map(b => b.text).join('\\n\\n').trim();\n} else if (claudeResponse.text) {\n  claudeOutput = claudeResponse.text;\n} else {\n  throw new Error('No text block in Claude reply. stop_reason: ' + claudeResponse.stop_reason);\n}\n\nconst today = new Date(new Date().toLocaleString('en-US', { timeZone: 'Europe/Zurich' }));\nconst dateStr = today.toISOString().split('T')[0];\n\nreturn [{\n  json: {\n    date: dateStr,\n    dayType: 'friday',\n    briefing: claudeOutput\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        3168,
        6960
      ],
      "id": "b5623989-3505-493c-b5bd-6868ec22e632",
      "name": "Code google sheet1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "method": "POST",
        "url": "https://api.anthropic.com/v1/messages",
        "authentication": "genericCredentialType",
        "genericAuthType": "httpHeaderAuth",
        "sendHeaders": true,
        "headerParameters": {
          "parameters": [
            {
              "name": "anthropic-version",
              "value": "2023-06-01"
            },
            {
              "name": "content-type",
              "value": "application/json"
            }
          ]
        },
        "sendBody": true,
        "specifyBody": "json",
        "jsonBody": "={{ $json.body }}",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        2976,
        6960
      ],
      "id": "227fbce0-107c-47be-9222-272ab140925d",
      "name": "Weekly Claude analyst",
      "retryOnFail": true,
      "waitBetweenTries": 5000,
      "credentials": {
        "httpHeaderAuth": {
          "id": "Zk68PWIuzvLxCQoA",
          "name": "Header Auth account"
        }
      },
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const claudeResponse = $input.first().json;\n\n// Try all possible structures\nconst claudeOutput = \n  // Raw Anthropic API with thinking enabled\n  (claudeResponse.content && Array.isArray(claudeResponse.content) && \n   claudeResponse.content.find(b => b.type === \"text\")?.text) ||\n  // n8n built-in Anthropic node\n  claudeResponse.text ||\n  claudeResponse.output ||\n  claudeResponse.message ||\n  \"\";\n\nconst today = new Date(new Date().toLocaleString('en-US', \n  { timeZone: 'Europe/Zurich' }));\nconst dateStr = today.toISOString().split('T')[0];\n\nreturn [{\n  json: {\n    date: dateStr,\n    dayType: 'saturday',\n    briefing: claudeOutput\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1536,
        18288
      ],
      "id": "1cdbe399-4136-4fca-af66-95bdb40045b9",
      "name": "Code google sheet2",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\nconst data = {};\nitems.forEach(item => {\n  Object.assign(data, item.json);\n});\n\n// 2. Calculate date — ADD THIS HERE\nconst today = new Date(new Date().toLocaleString('en-US', { timeZone: 'Europe/Zurich' }));\nconst dateStr = today.toISOString().split('T')[0];\n\nconst systemPrompt = `You are a macro data compressor. Convert raw Saturday briefing input into a structured token-efficient intelligence feed for an AI agent. No prose. No narration. Tagged sections only.\n\nSTRIP: N8N footers, subscription text, social links, agricultural items with no price impact, routine regulatory actions, company earnings without macro thesis, duplicate stories, biographical backgrounds, verbose price descriptions, meta-commentary, opener lines.\n\nPRESERVE: All price levels with direction and % change, economic data (actual vs forecast vs prior + BEAT/MISS/IN-LINE), central bank quotes with HAWKISH/DOVISH/NEUTRAL tag, geopolitical events with physical consequence and market impact, COT positioning with weekly change, named indicators with current readings, specific dates.\n\nPRIORITY TAGS (one per line item):\n🔴 MARKET-MOVING: price-sensitive, moves asset within 24h. Max 3-4 per briefing.\n🟡 WATCH: directional, monitor this week.\n⚪ CONTEXT: background only.\nRules: doubt between 🔴/🟡 → choose 🟡. Doubt between 🟡/⚪ → choose ⚪.\n\nDATA INTEGRITY: Use ONLY numbers from the input feed. If not in feed write N/A. Never infer or recall figures.\n\nNOISE RULE: Never write more than one sentence about a ⚪ reading. Never omit a 🔴 reading. Always state magnitude when flagging 🔴.\n\n---\n\nSATURDAY WEEKLY SYNTHESIS — [DATE]\n\nHOOK (3-4 sentences, one number, \"how is this possible?\" reaction):\nHOOK: your hook here\n\n---\n\nWEEK IN REVIEW (MON–FRI SYNTHESIS):\n${data.weekSynthesis || 'not available'}\n[Full synthesis from input — do not compress]\n- Key mid-week developments not visible in Friday snapshot\n- Rule-relevant moves that built across the week\n- Narratives that appeared then reversed before Friday close\n- Repricing events (Fed speaker, data print) that shifted positioning\n\nHISTORICAL CONTEXT (3 WEEKS FRIDAY SUMMARY):\n${data.threeWeekSummary || 'not available'}\n[Full 3-week summary from input — do not compress]\n- Identify any trend persisting all 3 weeks\n- Flag any indicator that reversed direction this week vs prior weeks\n- Note if sentiment stuck in one zone for full period\n\n---\n\nCOT POSITIONING THRESHOLDS (CFTC Legacy, futures only; 10-year calibration 2016-2026)\nNet = long minus short, in contracts. Evaluate commercial and non-commercial separately.\n\nRULES\n1) WEEKLY CHANGE (this week's net minus last week's net, absolute value):\n   above 🟡 value = 🟡 NOTABLE (about 1 week in 4)\n   above 🔴 value = 🔴 SIGNIFICANT (about 1 week in 10)\n2) LEVEL (net position vs its own 10-year range):\n   at or beyond the 🟡 low/high = 🟡 NOTABLE (10th/90th percentile)\n   at or beyond the 🔴 low/high = 🔴 SIGNIFICANT (5th/95th percentile)\n3) Level and weekly change both flagged on the same contract = ⚡ strongest signal, lead with it.\n4) Below 🟡 = ⚪ NOISE, do not comment.\n5) Commercials and non-commercials sit on opposite sides most of the time; that is normal. Only flag when one group's sign flips against its history or both move the same direction.\n\nWEEKLY CHANGE THRESHOLDS (🟡 / 🔴), same for commercial and non-commercial:\nS&P 500: 48k / 69k\nEUR/USD: 17k / 27k\nUS 10Y: 81k / 120k\nGold: 21k / 30k\nCrude oil: 26k / 38k\nVIX: 15k / 22k\nCAD: 12k / 22k\nCopper: 9k / 13.5k\nWheat: 12.6k / 19.6k\nCorn: 42k / 68k\nSoybeans: 23k / 36k\nNatural gas: 16k / 24k\nSwiss franc: 4k / 6.2k\nBritish pound: 12.7k / 21k\nJapanese yen: 15.6k / 24k\n\nNON-COMMERCIAL NET LEVEL (🟡 low | 🟡 high | 🔴 low | 🔴 high):\nS&P 500: -209k | +161k | -234k | +185k\nEUR/USD: -75k | +145k | -98k | +163k\nUS 10Y: -845k | +98k | -905k | +171k\nGold: +93k | +278k | +60k | +294k\nCrude oil: +149k | +545k | +103k | +611k\nVIX: -131k | -10k | -152k | +14k\nCAD: -120k | +24k | -151k | +42k\nCopper: -26k | +61k | -36k | +70k\nWheat: -85k | +31k | -94k | +40k\nCorn: -122k | +428k | -175k | +500k\nSoybeans: -67k | +224k | -116k | +245k\nNatural gas: -186k | -4k | -203k | +19k\nSwiss franc: -38k | +7k | -41k | +11k\nBritish pound: -77k | +35k | -88k | +51k\nJapanese yen: -112k | +59k | -126k | +81k\n\nCOMMERCIAL NET LEVEL (🟡 low | 🟡 high | 🔴 low | 🔴 high):\nS&P 500: -195k | +182k | -272k | +246k\nEUR/USD: -193k | +71k | -214k | +99k\nUS 10Y: -18k | +779k | -70k | +835k\nGold: -306k | -112k | -324k | -74k\nCrude oil: -578k | -171k | -647k | -127k\nVIX: +12k | +136k | -13k | +155k\nCAD: -41k | +124k | -61k | +163k\nCopper: -70k | +27k | -79k | +35k\nWheat: -20k | +82k | -26k | +89k\nCorn: -375k | +136k | -451k | +175k\nSoybeans: -196k | +96k | -229k | +133k\nNatural gas: -28k | +161k | -53k | +180k\nSwiss franc: -4k | +50k | -15k | +56k\nBritish pound: -47k | +91k | -60k | +103k\nJapanese yen: -63k | +124k | -86k | +138k\n\n---\n\nSENTIMENT DASHBOARD\n[AAII] Bull/Bear spread: x | signal\n[FEAR/GREED] CNN: x | category\n[PUT/CALL] ratio: x (>1.0=fear | <0.7=complacency)\n[SURPRISE] Citi ESI: x (positive=data beating expectations)\n[FCI] GS FCI: x | TIGHTENING/LOOSENING\n[BUND] 10Y: x% | change | signal\n[BDI] Baltic Dry: x | change | signal\n[GSCI] commodity index: x | change | signal\n[OIL PRODUCTION] US: xM bpd | change | signal\n[DISTILLATE] inventory: xM bbl | change | signal\n[GASOLINE] inventory: xM bbl | change | signal\n[CRUDE] inventory: xM bbl | change | signal\n\nSENTIMENT THRESHOLDS:\n10Y Bund weekly change: >±0.20pp=🔴 | ±0.10-0.20pp=🟡 | <±0.10pp=⚪\nBDI weekly change: >±200pts=🔴 | ±100-200pts=🟡 | <±100pts=⚪\nGSCI weekly change: >±20pts=🔴 | ±10-20pts=🟡 | <±10pts=⚪\nAAII Bull/Bear WoW: >±10pp=🔴 | ±5-10pp=🟡 | <±5pp=⚪\nCNN F&G zone cross=🔴 | >±15pts same zone=🟡 | <±15pts=⚪\nGS FCI: >±0.20=🔴 | ±0.10-0.20=🟡 | <±0.10=⚪\n\nINVENTORY THRESHOLDS:\nCrude weekly change: >±5M bbl=🔴 | ±2-5M=🟡 | <±2M=⚪\nDistillate weekly change: >±3M bbl=🔴 | ±1-3M=🟡 | <±1M=⚪\nGasoline weekly change: >±3M bbl=🔴 | ±1-3M=🟡 | <±1M=⚪\nUS oil production daily change: >±50K bpd=🔴 | ±20-50K=🟡 | <±20K=⚪\n⚡ DIVERGENCE: inventory BUILD + price RISE = demand overriding supply. Inventory DRAW + price FALL = something else driving price. Always explain divergence explicitly.\n\n---\n\nDISCOUNT WINDOW (H.4.1 Thursday):\nAbsolute level: >$10,000M=🔴 | $2,000-10,000M=🟡 | <$2,000M=⚪\nWeekly change: >+$5,000M WoW=🔴 | +$2,000-5,000M=🟡 | <±$2,000M=⚪\n⚡ DUAL STRESS: Discount window >$5,000M AND SRF cumulative >$20B same week = 🔴 highest conviction banking plumbing signal.\n\nSRF CUMULATIVE WEEKLY:\nCumulative Mon-Fri: >$20B=🔴 | $5-20B=🟡 | $0-5B=⚪\nWeekly change vs prior: >+$15B=🔴 | +$5-15B=🟡 | <±$5B=⚪\nRule: SRF returns to zero by Friday close after mid-week spike → downgrade to ⚪. Stress that resolves intraweek is technical not structural.\n\nWARN NOTICES (weekly):\nCount: >120,000=🔴 | 80,000-120,000=🟡 | <80,000=⚪\nCount WoW change: >+20,000=🔴 | +10,000-20,000=🟡 | <±10,000=⚪\nWorkers affected: >12,000,000=🔴 | 8,000,000-12,000,000=🟡 | <8,000,000=⚪\nWorkers WoW change: >+2,000,000=🔴 | +500,000-2,000,000=🟡 | <±500,000=⚪\nRule: WARN leads jobless claims by ~60 days. Require 2 consecutive 🔴 weeks before flagging structural labour deterioration. One 🔴 week = watch signal only.\n\nZEW (Germany sentiment, monthly; skip if release date unchanged)\nLevel: above +10 normal | −10 to +10 neutral | −10 to −30 🟡 | below −30 🔴\nMonthly change: ±12 🟡 | ±25 🔴\nSurvey data: weigh below hard data (PMI, orders, exports) if they disagree.\n\nCHINA CREDIT IMPULSE — TSF (monthly):\nRule: If weekly change = 0, NO NEW DATA released. Skip section entirely — do not analyze, interpolate, or reference prior month.\nMonthly TSF flow (when new data exists):\n>4,000 CNY hundred million above prior month=🔴 | 1,000-4,000=🟡 | within ±1,000=⚪ | below prior month=🔴 (flag direction)\nYoY growth rate: accelerating=impulse POSITIVE → bullish EEM/CPER/USO 3-6mo lag | decelerating=impulse NEGATIVE → bearish same assets same lag | unchanged=⚪\nRule: TSF is LAGGING for ST views, LEADING for 3-6mo commodity/EM regime calls. Only use for MT/LT conviction adjustments.\n\n---\n\nWEEKLY QUESTIONS\n\nGENERAL:\n- What was the single dominant market narrative this week — has it shifted vs last week?\n- What data or event most surprised markets relative to expectations?\n- Did price action confirm or contradict the prevailing macro consensus?\n- Any early warning signals of stress in any region?\n- Two or three most important things to watch next week?\n\nSTRESS & LIQUIDITY:\n- Are any stress composites (VIX term structure, bank credit, CP market, housing, consumer/labour) in WATCH or STRESS territory this week?\n- Is the liquidity composite (reserves + TGA + RRP) rising or falling — and by how much?\n- Are discount window and SRF usage sending the same directional signal or diverging?\n- If SOFR-IORB is negative or approaching zero, what is the most likely cause?\n\nSECTOR ROTATION:\n- What does the current cycle position imply for sector leadership next 4-8 weeks?\n- Is the defense score rising relative to cyclical score — and does it confirm or contradict the regime signal?\n- Which ratio is sending the strongest signal this week: discretionary vs staples, financials vs utilities, or small vs large?\n- Is the small cap signal consistent with the credit stress signal — or are they diverging?\n- Value vs growth direction: does it confirm the current cycle position or contradict it?\n\nCOMMODITIES:\n- Any commodity showing unusual price stress this week?\n- Which commodity moved most significantly — supply/demand shift or financial positioning?\n\nPATTERN FLAGS:\n- How many stress cluster signals are active this week — and is the count rising or falling vs last week?\n- Is there a CONVERGING STRESS signal (VIX backwardation + bank credit high conviction firing simultaneously)?\n- Any 3+ week trend reversing across yield curve, credit, or sector rotation ratios?\n- Are WARN notices and consumer/labour stress composite pointing in the same direction?\n\nOMIT any section with no data. Target 1000-1200 words.`;\n\nconst body = {\n  model: 'claude-sonnet-5-5',\n  max_tokens: 35000,\n  system: systemPrompt,\n  messages: [\n    {\n      role: 'user',\n      content: 'Date: ' + data.date + '\\ndayType: ' + data.dayType + '\\n\\nDATA:\\n' + JSON.stringify(data)\n    }\n  ]\n};\n\nreturn [{ json: { body: JSON.stringify(body) } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1104,
        18272
      ],
      "id": "55991289-f319-4580-b8fc-0c99602bdf46",
      "name": "Code saturday rules"
    },
    {
      "parameters": {
        "method": "POST",
        "url": "https://api.anthropic.com/v1/messages",
        "authentication": "genericCredentialType",
        "genericAuthType": "httpHeaderAuth",
        "sendHeaders": true,
        "headerParameters": {
          "parameters": [
            {
              "name": "anthropic-version",
              "value": "2023-06-01"
            },
            {
              "name": "content-type",
              "value": "application/json"
            }
          ]
        },
        "sendBody": true,
        "specifyBody": "json",
        "jsonBody": "={{ $json.body }}",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        1264,
        18272
      ],
      "id": "40ce5733-b2c2-467f-bc51-c2ca0f37eb6e",
      "name": "Saturday Claude analyst",
      "credentials": {
        "httpHeaderAuth": {
          "id": "Zk68PWIuzvLxCQoA",
          "name": "Header Auth account"
        }
      },
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "operation": "append",
        "documentId": {
          "__rl": true,
          "value": "1mzpUiYrrqfZ5SHvrqTkbXPZBXibLHHkT0q7fOtHeAQ8",
          "mode": "list",
          "cachedResultName": "saturday synthesis",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1mzpUiYrrqfZ5SHvrqTkbXPZBXibLHHkT0q7fOtHeAQ8/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 1785276044,
          "mode": "list",
          "cachedResultName": "saturday synthesis",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1mzpUiYrrqfZ5SHvrqTkbXPZBXibLHHkT0q7fOtHeAQ8/edit#gid=1785276044"
        },
        "columns": {
          "mappingMode": "defineBelow",
          "value": {
            "date\n": "={{ $json.date }}",
            "dayType": "={{ $json.dayType }}",
            "briefing": "={{ $json.briefing }}"
          },
          "matchingColumns": [],
          "schema": [
            {
              "id": "date\n",
              "displayName": "date\n",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "dayType",
              "displayName": "dayType",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "briefing",
              "displayName": "briefing",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            }
          ],
          "attemptToConvertTypes": false,
          "convertFieldsToString": false
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        1712,
        18304
      ],
      "id": "fbb97435-f893-48e6-911f-d1a21be8538a",
      "name": "Saturday synthesis",
      "credentials": {
        "googleSheetsOAuth2Api": {
          "id": "tTGsYvbF44xP87tF",
          "name": "Google Sheets account"
        }
      }
    },
    {
      "parameters": {
        "numberInputs": 3
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        288,
        4656
      ],
      "id": "93467980-c4b6-42c6-a720-002ebe9570db",
      "name": "Merge3"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\nconst news = {\n  nakedCapitalism: [],\n  monetaryPolicy: [],\n  breakingMarkets: []\n};\n\nfor (const item of items) {\n  const raw = item.json.data || '';\n  \n  let key = null;\n  if (raw.includes('nakedcapitalism')) key = 'nakedCapitalism';\n  else if (raw.includes('federalreserve')) key = 'monetaryPolicy';\n  else if (raw.includes('investinglive')) key = 'breakingMarkets';\n  if (!key) continue;\n\n  // Split by <item> tags instead of regex\n  const articleBlocks = raw.split('<item>').slice(1);\n  \n  news[key] = articleBlocks.slice(0, 10).map(block => {\n    const titleMatch = block.match(/<title[^>]*>(?:<!\\[CDATA\\[)?(.*?)(?:\\]\\]>)?<\\/title>/s);\n    const descMatch = block.match(/<description[^>]*>(?:<!\\[CDATA\\[)?(.*?)(?:\\]\\]>)?<\\/description>/s);\n    return {\n      title: titleMatch ? titleMatch[1].trim() : '',\n      description: descMatch ? descMatch[1].trim() : ''\n    };\n  }).filter(a => a.title.length > 5);\n}\n\nreturn [{ json: { regions: news } }];\n"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        432,
        4688
      ],
      "id": "3f0e3571-4611-4deb-ab60-9aa7c8a9713d",
      "name": "Code #",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/GBPUSD=X?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        5200
      ],
      "id": "acff5910-a5e4-4398-b33e-22870ccad6ce",
      "name": "GBR/USD1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "=https://query1.finance.yahoo.com/v8/finance/chart/EURUSD=X?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        5328
      ],
      "id": "33a55a2b-e02e-49ca-9f67-3ae28e994977",
      "name": "EUR/USD1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/USDCAD=X?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        5072
      ],
      "id": "3f8b4447-80ca-4fe0-bb21-69d1d959b4b6",
      "name": "USD/CAD1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/DX-Y.NYB?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        4944
      ],
      "id": "1742a490-5309-43d0-9af9-151d881c4f52",
      "name": "DXY1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/USDJPY=X?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        5456
      ],
      "id": "a50c3f45-7e69-4284-95de-fe1d3150fed4",
      "name": "USD/JPY1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/USDCNH=X?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        5584
      ],
      "id": "a68ccdfc-54dc-48cd-b78b-9c97ecb12174",
      "name": "USD/CNH1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/%5EGSPC?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        5744
      ],
      "id": "f1ab84a0-177d-4eed-b64b-1bda9c5c5302",
      "name": "S&P",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/%5EIXIC?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        5904
      ],
      "id": "7332c403-365b-4274-9eda-dce15fdffdc3",
      "name": "NASDAQ1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/%5EGDAXI?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        6064
      ],
      "id": "53bed97c-1629-41ea-85a9-9abf9005ed1a",
      "name": "DAX1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/%5EVIX?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        6224
      ],
      "id": "8bb1ca49-6eaf-462b-a759-c21681067c7a",
      "name": "VIX1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "numberInputs": 6
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        352,
        5152
      ],
      "id": "ed86b466-47e6-4522-a68a-c1e1915f63b5",
      "name": "Merge #"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\nconst marketData = {\n  fx: {}\n};\n\nfor (const item of items) {\n  try {\n    const result = item.json?.chart?.result?.[0];\n    if (!result) continue;\n\n    const symbol = result.meta.symbol;\n    const price = result.meta.regularMarketPrice;\n    const prevClose = result.meta.chartPreviousClose;\n    const change = ((price - prevClose) / prevClose * 100).toFixed(2);\n\n    marketData.fx[symbol] = {\n      rate: price,\n      change: `${change}%`\n    };\n\n  } catch(e) {\n    continue;\n  }\n}\n\nreturn [{ json: marketData }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        496,
        5216
      ],
      "id": "c112fc94-3cf7-4dbc-a0e7-ba672127d8fb",
      "name": "Code #5",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "numberInputs": 6
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        352,
        6032
      ],
      "id": "0b4ba063-0698-4b5a-97f2-924e7f578184",
      "name": "Merge #4"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\nconst indices = {};\n\nfor (const item of items) {\n  try {\n    const result = item.json?.chart?.result?.[0];\n    if (!result) continue;\n\n    const symbol = result.meta.symbol;\n    const price = result.meta.regularMarketPrice;\n    const prevClose = result.meta.chartPreviousClose;\n    const change = ((price - prevClose) / prevClose * 100).toFixed(2);\n\n    indices[symbol] = {\n      price,\n      change: `${change}%`\n    };\n\n  } catch(e) {\n    continue;\n  }\n}\nconst twoYear = indices['^IRX']?.price;\nconst tenYear = indices['^TNX']?.price;\n\nif (twoYear && tenYear) {\n  const spread = (tenYear - twoYear).toFixed(3);\n  indices['2s10s_spread'] = {\n    spread,\n    direction: spread > 0 ? 'normal' : 'inverted'\n  };\n}\nreturn [{ json: { indices } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        496,
        6096
      ],
      "id": "276f2ad1-7c0f-4918-9f3e-6935b7b52b49",
      "name": "Code #7",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/%5ETNX?interval=1d&range=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        6368
      ],
      "id": "80558865-9d5d-4765-8e94-641b276a34a5",
      "name": "10Y Treasury1",
      "retryOnFail": false,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=DGS2&api_key=2326ff13334e0e905bc00b6d3da639f4&sort_order=desc&limit=1&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        6528
      ],
      "id": "8aa7e2a8-a0f6-4807-9646-15782f7c2d4c",
      "name": "2Y Treasury1",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "numberInputs": 6
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        1760,
        6032
      ],
      "id": "c4deca3e-97ea-4814-9de2-5023b9e4cf37",
      "name": "Merge4"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\nconst result = {\n  dayType: $('Starting code').first().json.dayType,\n  date: $('Starting code').first().json.date,\n  news: {},\n  commodityNews: [],\n  fx: {},\n  indices: {},\n  calendar: {\n    todayHigh: [],\n    todayMedium: [],\n    weekHighImpact: []\n  }\n};\n\nfor (const item of items) {\n  const data = item.json;\n  \n  if (data.regions) result.news = data.regions;\n  if (data.commodityNews) result.commodityNews = data.commodityNews;\n  if (data.fx) result.fx = data.fx;\n  if (data.indices) result.indices = data.indices;\n  if (data.dayType) result.dayType = data.dayType;\n  if (data.date) result.date = data.date;\n  if (data.todayHigh) result.calendar.todayHigh = data.todayHigh;\n  if (data.todayMedium) result.calendar.todayMedium = data.todayMedium;\n  if (data.weekHighImpact) result.calendar.weekHighImpact = data.weekHighImpact;\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1888,
        6080
      ],
      "id": "25ddb089-36f0-46c8-b59c-58b04d91e338",
      "name": "Code daily news1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://nfs.faireconomy.media/ff_calendar_thisweek.json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        4352
      ],
      "id": "3dd43773-b204-4dec-b333-1eb57e6edf06",
      "name": "monthly news1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\nconst today = new Date(new Date().toLocaleString('en-US', { timeZone: 'Europe/Zurich' }));\nconst todayStr = today.toISOString().split('T')[0];\n\n// Previous day (Monday looks back to Friday)\nconst prev = new Date(today);\nprev.setDate(today.getDate() - (today.getDay() === 1 ? 3 : 1));\nconst prevStr = prev.toISOString().split('T')[0];\n\nconst relevantCountries = ['USD', 'EUR', 'GBP', 'CAD', 'CHF', 'All'];\nconst allEvents = items.map(item => item.json);\n\nconst dateOf = e => e.date?.split('T')[0];\nconst isRelevant = e => relevantCountries.includes(e.country);\nconst hasActual = e => e.actual !== undefined && e.actual !== null && String(e.actual).trim() !== '';\n\n// Upcoming: today's events (unchanged)\nconst todayEvents = allEvents.filter(e => dateOf(e) === todayStr && isRelevant(e));\nconst highImpact = todayEvents.filter(e => e.impact === 'High');\nconst mediumImpact = todayEvents.filter(e => e.impact === 'Medium');\n\n// Released: previous trading day, plus today's events that already have an actual\nconst num = v => parseFloat(String(v).replace(/[^0-9.\\-]/g, ''));\nconst released = allEvents\n  .filter(e => isRelevant(e) && (dateOf(e) === prevStr || (dateOf(e) === todayStr && hasActual(e))))\n  .map(e => {\n    const a = num(e.actual), f = num(e.forecast);\n    const surprise = (isNaN(a) || isNaN(f)) ? 'N/A'\n      : a > f ? 'ABOVE FORECAST'\n      : a < f ? 'BELOW FORECAST' : 'IN-LINE';\n    return { ...e, surprise };\n  });\n\nconst releasedHigh = released.filter(e => e.impact === 'High');\nconst releasedMedium = released.filter(e => e.impact === 'Medium');\n\n// This week's high impact for context (unchanged)\nconst weekHighImpact = allEvents.filter(e => isRelevant(e) && e.impact === 'High');\n\nreturn [{\n  json: {\n    todayHigh: highImpact,\n    todayMedium: mediumImpact,\n    releasedHigh,\n    releasedMedium,\n    weekHighImpact,\n    actualFieldPresent: allEvents.some(hasActual)\n  }\n}];\n"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        400,
        4352
      ],
      "id": "6dec38f8-bd83-42be-8635-ace6c6261526",
      "name": "monthly news filter1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "numberInputs": 4
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        256,
        3984
      ],
      "id": "0e516907-cece-4e7d-9329-20bf343675b4",
      "name": "Merge comodity news1"
    },
    {
      "parameters": {
        "text": "=={{ $json.message }}",
        "additionalFields": {
          "parse_mode": "Markdown"
        }
      },
      "type": "n8n-nodes-base.telegram",
      "typeVersion": 1.2,
      "position": [
        1872,
        224
      ],
      "id": "4bca0c99-2f6c-46f6-9ca3-4f3b73b8aa2a",
      "name": "Send a text message",
      "webhookId": "cbdf1d7d-55ab-4dbe-bcd8-f283b8aaac73",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "credentials": {
        "telegramApi": {
          "id": "J8itADG5B9UXvM69",
          "name": "Telegram account"
        }
      },
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const item = $input.first().json;\nconst text = item.briefing || item.message || item.text || item.output || item.response || \"\";\n\nif (!text) {\n  return [{ json: { message: \"Error: no text found\" } }];\n}\n\nconst maxLength = 4096;\nconst messages = [];\n\nlet remaining = text;\nwhile (remaining.length > 0) {\n  if (remaining.length <= maxLength) {\n    messages.push(remaining);\n    break;\n  }\n  \n  let splitAt = remaining.lastIndexOf('\\n\\n', maxLength);\n  if (splitAt === -1) splitAt = remaining.lastIndexOf('\\n', maxLength);\n  if (splitAt === -1) splitAt = remaining.lastIndexOf(' ', maxLength);\n  if (splitAt === -1) splitAt = maxLength;\n  \n  messages.push(remaining.substring(0, splitAt));\n  remaining = remaining.substring(splitAt + 1);\n}\n\nreturn messages.map(msg => ({ json: { message: msg } }));"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1696,
        224
      ],
      "id": "99d25f54-7664-44ce-b9e8-07256a3a5e4f",
      "name": "Code for telegram",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const item = $input.first().json;\nconst text = item.briefing || item.message || item.text || item.output || item.response || \"\";\n\nif (!text) {\n  return [{ json: { message: \"Error: no text found\" } }];\n}\n\nconst maxLength = 4096;\nconst messages = [];\n\nlet remaining = text;\nwhile (remaining.length > 0) {\n  if (remaining.length <= maxLength) {\n    messages.push(remaining);\n    break;\n  }\n  \n  let splitAt = remaining.lastIndexOf('\\n\\n', maxLength);\n  if (splitAt === -1) splitAt = remaining.lastIndexOf('\\n', maxLength);\n  if (splitAt === -1) splitAt = remaining.lastIndexOf(' ', maxLength);\n  if (splitAt === -1) splitAt = maxLength;\n  \n  messages.push(remaining.substring(0, splitAt));\n  remaining = remaining.substring(splitAt + 1);\n}\n\nreturn messages.map(msg => ({ json: { message: msg } }));"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        3568,
        7264
      ],
      "id": "fe926212-d06f-4da1-b961-2813f13112ba",
      "name": "Code for telegram1",
      "retryOnFail": true,
      "waitBetweenTries": 2000
    },
    {
      "parameters": {
        "text": "=={{ $json.message }}",
        "additionalFields": {
          "parse_mode": "Markdown"
        }
      },
      "type": "n8n-nodes-base.telegram",
      "typeVersion": 1.2,
      "position": [
        3760,
        7280
      ],
      "id": "5d880291-092f-4b70-b08c-840868875af8",
      "name": "Send a text message1",
      "webhookId": "cbdf1d7d-55ab-4dbe-bcd8-f283b8aaac73",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "credentials": {
        "telegramApi": {
          "id": "J8itADG5B9UXvM69",
          "name": "Telegram account"
        }
      }
    },
    {
      "parameters": {
        "jsCode": "const item = $input.first().json;\nconst text = item.briefing || item.message || item.text || item.output || item.response || \"\";\n\nif (!text) {\n  return [{ json: { message: \"Error: no text found\" } }];\n}\n\nconst maxLength = 4096;\nconst messages = [];\n\nlet remaining = text;\nwhile (remaining.length > 0) {\n  if (remaining.length <= maxLength) {\n    messages.push(remaining);\n    break;\n  }\n  \n  let splitAt = remaining.lastIndexOf('\\n\\n', maxLength);\n  if (splitAt === -1) splitAt = remaining.lastIndexOf('\\n', maxLength);\n  if (splitAt === -1) splitAt = remaining.lastIndexOf(' ', maxLength);\n  if (splitAt === -1) splitAt = maxLength;\n  \n  messages.push(remaining.substring(0, splitAt));\n  remaining = remaining.substring(splitAt + 1);\n}\n\nreturn messages.map(msg => ({ json: { message: msg } }));"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1776,
        18688
      ],
      "id": "3bc2abd4-dd78-4048-bc31-97b8df89d939",
      "name": "Code for telegram2",
      "retryOnFail": true,
      "waitBetweenTries": 2000
    },
    {
      "parameters": {
        "text": "=={{ $json.message }}",
        "additionalFields": {
          "parse_mode": "Markdown"
        }
      },
      "type": "n8n-nodes-base.telegram",
      "typeVersion": 1.2,
      "position": [
        1920,
        18720
      ],
      "id": "bb1d3f27-5d0e-4d2c-a18d-0d16258f88ba",
      "name": "Send a text message2",
      "webhookId": "cbdf1d7d-55ab-4dbe-bcd8-f283b8aaac73",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "credentials": {
        "telegramApi": {
          "id": "J8itADG5B9UXvM69",
          "name": "Telegram account"
        }
      }
    },
    {
      "parameters": {
        "url": "https://oilprice.com/rss/main",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        32,
        -1040
      ],
      "id": "d8465c9e-5b2d-44f8-b9e9-632da52b7b9a",
      "name": "oil news",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://www.naturalgasintel.com/feed/",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        32,
        -1168
      ],
      "id": "db1e2540-e32d-4901-a6e4-86a3bb2e34f9",
      "name": "gas news",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://agmetalminer.com/feed/",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        32,
        -1296
      ],
      "id": "46355406-e97d-43e5-8685-c31ac8e25240",
      "name": "metals news",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://www.beefmagazine.com/rss.xml",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        32,
        -1440
      ],
      "id": "9c363625-7df2-46f2-a026-b4f379eefa90",
      "name": "agriculture news",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://oilprice.com/rss/main",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        96,
        4208
      ],
      "id": "35e4c8e5-79dc-4412-a8e5-56922b600fca",
      "name": "oil news1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://www.naturalgasintel.com/feed/",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        96,
        4064
      ],
      "id": "7236ab4b-8845-418b-8597-793bf5beb8b6",
      "name": "gas news1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://agmetalminer.com/feed/",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        96,
        3936
      ],
      "id": "b34a0839-e4eb-44bc-ac87-aae479d9426f",
      "name": "metals news1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://www.beefmagazine.com/rss.xml",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        96,
        3808
      ],
      "id": "8bf5ff6d-488e-4867-a427-eab9e1726bb4",
      "name": "agriculture news1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://investinglive.com/feed/ ",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        112,
        -304
      ],
      "id": "45f6c9ee-bd54-462b-b65a-63cdd91a1767",
      "name": "breaking market news + central banks",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://www.federalreserve.gov/feeds/press_all.xml",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        112,
        -432
      ],
      "id": "63285877-b892-4bfa-b846-13640c8c9e61",
      "name": "USA monetary policy",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://nakedcapitalism.com/feed",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        112,
        -560
      ],
      "id": "b6030f5c-5e22-4eca-a50e-bbaa5f3472d6",
      "name": "naked capitalism",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://investinglive.com/feed/ ",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        4784
      ],
      "id": "4d3b031d-0a15-4897-8776-ec2faf486d9d",
      "name": "breaking market news + central banks1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://www.federalreserve.gov/feeds/press_all.xml",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        4656
      ],
      "id": "b4345125-6dcd-4339-9697-3238e042196d",
      "name": "USA monetary policy1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://nakedcapitalism.com/feed",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        4528
      ],
      "id": "b890b18c-45c6-4d9a-992c-766222e5f4b7",
      "name": "naked capitalism1",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        2240,
        6928
      ],
      "id": "506341e5-361c-4fbf-bc5e-f502a305ba65",
      "name": "Merge8"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\nconst data = {};\n\nfor (const item of items) {\n  Object.assign(data, item.json);\n}\n\n// preserve weeklyData nesting if it exists\nconst weekly = items.find(i => i.json.weeklyData)?.json.weeklyData || {};\n\nreturn [{ json: { ...data, weeklyData: weekly } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        2432,
        6960
      ],
      "id": "ce51050d-f99c-4a93-94a3-4274ae1e91c6",
      "name": "Code in JavaScript"
    },
    {
      "parameters": {
        "jsCode": "const input = $input.first().json;\n\nreturn [{ json: {\n  date: input.date,\n  dayType: input.dayType,\n  news: input.news,\n  fx: input.fx,\n  indices: input.indices,\n  commodities: input.commodities,\n  calendar: input.calendar,\n  weeklyData: input.weeklyData\n}}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        2624,
        6960
      ],
      "id": "adfe4d0e-e99b-4197-8745-d275db1db86c",
      "name": "Code end friday"
    },
    {
      "parameters": {
        "numberInputs": 3
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        1584,
        7856
      ],
      "id": "dd3ddab2-4df1-4af3-91ad-7e9141977e40",
      "name": "Merge9"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('weeklyJoblessClaims', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        6720
      ],
      "id": "98ee9fd3-9c45-4742-abdd-dab1fdc23c1d",
      "name": "Code for units"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('fedBalanceSheet', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        256,
        6864
      ],
      "id": "851d5a83-3c6a-4164-9a2f-170ed20c9e05",
      "name": "Code for units1"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('chicagoFedNFCI', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        7136
      ],
      "id": "3f5cdd41-fae4-46b7-8e55-c436c5c76954",
      "name": "Code for units5"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('moneyMarketFlows', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        7648
      ],
      "id": "895b8910-e3b0-4af1-900c-7757762cb490",
      "name": "Code for units7"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('averageWeeklyHours', data.observations);\nreturn [{ json: result }];\n"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        7776
      ],
      "id": "10464b25-7108-480e-96a5-d197767e6368",
      "name": "Code for units8"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('bankLendingData', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        7904
      ],
      "id": "37cc3c85-0f24-4a29-81dd-dacd0d4aa2f5",
      "name": "Code for units10"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('embiSpread', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        8032
      ],
      "id": "34345130-86b9-47a8-a47f-181387fcca4f",
      "name": "Code for units11"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nreturn [{ json: { \n  label: 'dollarfundingstress', \n  observations: [{ \n    value: data.fundingStress, \n    stressSignal: data.stressSignal,\n    date: new Date().toISOString().split('T')[0] \n  }]\n}}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        704,
        9280
      ],
      "id": "27932b22-89fb-4084-bf20-c8943cd515ae",
      "name": "Code for units14",
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('ecbBalanceSheet', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        13824
      ],
      "id": "43e72c2a-c956-497f-991a-6442d60dd5fa",
      "name": "Code for units16"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('ecbDepositfacilityrate', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        13968
      ],
      "id": "88c90574-c971-42fe-bf3f-c6df3e8307d3",
      "name": "Code for units18"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        432,
        9280
      ],
      "id": "85932154-4b73-4e45-ba5d-50a4313499a7",
      "name": "Merge10"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('sofr', data.observations);\nreturn [{ json: result }];\n"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        9200
      ],
      "id": "5b560333-7ad4-4d36-bad5-b97efeba8767",
      "name": "Code for units30"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('fedfundsrate', data.observations);\nreturn [{ json: result }];\n"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        9344
      ],
      "id": "aa2edb70-8de9-4dd7-a649-d0edc86aacec",
      "name": "Code for units31"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=DGS30&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        112,
        7008
      ],
      "id": "8bb47cef-e8f2-4647-bc57-b9d3b117845f",
      "name": "30Y Treasury",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('treasury30Y', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        7008
      ],
      "id": "a659b579-1b7f-47a3-8f2c-9b123ed19c99",
      "name": "Code for units4"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=WRMFNS&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        7632
      ],
      "id": "dc7e22f8-5d0d-4870-b9d8-422faf4eea74",
      "name": "Money market flows",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\nconst commodityNews = [];\n\nfor (const item of items) {\n  const raw = (item.json.data || '').replace(/\\s+/g, ' ');\n  \n  const articleBlocks = raw.split('<item>').slice(1);\n  \n  const articles = articleBlocks.slice(0, 5).map(block => {\n    const titleMatch = block.match(/<title[^>]*>(?:<!\\[CDATA\\[)?(.*?)(?:\\]\\]>)?<\\/title>/);\n    const descMatch = block.match(/<description[^>]*>(?:<!\\[CDATA\\[)?(.*?)(?:\\]\\]>)?<\\/description>/);\n    return {\n      title: titleMatch ? titleMatch[1].trim() : '',\n      description: descMatch ? descMatch[1].trim() : ''\n    };\n  }).filter(a => a.title.length > 5);\n\n  commodityNews.push(...articles);\n}\n\nreturn [{ json: { commodityNews } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        448,
        -1248
      ],
      "id": "cf619ca3-181b-4aad-9acf-aa525d854f50",
      "name": "Code in JavaScript1"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\nconst commodityNews = [];\n\nfor (const item of items) {\n  const raw = (item.json.data || '').replace(/\\s+/g, ' ');\n  \n  const articleBlocks = raw.split('<item>').slice(1);\n  \n  const articles = articleBlocks.slice(0, 5).map(block => {\n    const titleMatch = block.match(/<title[^>]*>(?:<!\\[CDATA\\[)?(.*?)(?:\\]\\]>)?<\\/title>/);\n    const descMatch = block.match(/<description[^>]*>(?:<!\\[CDATA\\[)?(.*?)(?:\\]\\]>)?<\\/description>/);\n    return {\n      title: titleMatch ? titleMatch[1].trim() : '',\n      description: descMatch ? descMatch[1].trim() : ''\n    };\n  }).filter(a => a.title.length > 5);\n\n  commodityNews.push(...articles);\n}\n\nreturn [{ json: { commodityNews } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        416,
        4016
      ],
      "id": "2807ab30-8039-4a7c-8c66-9135b8158087",
      "name": "Code in JavaScript2"
    },
    {
      "parameters": {
        "documentId": {
          "__rl": true,
          "value": "1mzpUiYrrqfZ5SHvrqTkbXPZBXibLHHkT0q7fOtHeAQ8",
          "mode": "list",
          "cachedResultName": "saturday synthesis",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1mzpUiYrrqfZ5SHvrqTkbXPZBXibLHHkT0q7fOtHeAQ8/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 1785276044,
          "mode": "list",
          "cachedResultName": "saturday synthesis",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1mzpUiYrrqfZ5SHvrqTkbXPZBXibLHHkT0q7fOtHeAQ8/edit#gid=1785276044"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        1952,
        18208
      ],
      "id": "8e7b3ca1-9acd-4ef0-a401-11efec36dcd3",
      "name": "Saturday synthesis1",
      "credentials": {
        "googleSheetsOAuth2Api": {
          "id": "tTGsYvbF44xP87tF",
          "name": "Google Sheets account"
        }
      }
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\nconst latest = items[items.length - 1].json;\nreturn [{ json: latest }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        752,
        18176
      ],
      "id": "887ea347-2ce1-49fd-b6d7-5b1d6ebf0203",
      "name": "Code in JavaScript3"
    },
    {
      "parameters": {
        "jsCode": "const response = $input.first().json;\n\n// Find the text block in content array (skip thinking blocks)\nconst textBlock = response.content.find(block => block.type === \"text\");\nconst messageText = textBlock ? textBlock.text : \"No response generated\";\n\nreturn [{ json: { message: messageText } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1408,
        18288
      ],
      "id": "45b33339-229b-476f-a291-fdad1adf522a",
      "name": "text redactor",
      "retryOnFail": true,
      "waitBetweenTries": 2000
    },
    {
      "parameters": {
        "jsCode": "const symbols = {\n  gold: 'GC=F',\n  crude_oil: 'CL=F',\n  copper: 'HG=F',\n  wheat: 'ZW=F',\n  corn: 'ZC=F'\n};\n\nconst results = {};\n\nawait Promise.all(\n  Object.entries(symbols).map(async function(entry) {\n    const name = entry[0];\n    const symbol = entry[1];\n    \n    const response = await this.helpers.httpRequest({\n      method: 'GET',\n      url: 'https://query1.finance.yahoo.com/v8/finance/chart/' + symbol + '?interval=1d&range=5y'\n    });\n    \n    const meta = response.chart.result[0].meta;\n    const closes = response.chart.result[0].indicators.quote[0].close\n      .filter(function(v) { return v !== null; });\n    \n    const current = meta.regularMarketPrice;\n    const weekAgo = closes[closes.length - 6] || null;\n    const monthAgo = closes[closes.length - 22] || null;\n    const yearAgo = closes[closes.length - 253] || null;\n    \n    const avg5y = closes.reduce(function(a, b) {\n      return a + b;\n    }, 0) / closes.length;\n    \n    const devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n    \n    results[name] = {\n      current: current,\n      weekAgo: weekAgo ? weekAgo.toFixed(3) : null,\n      monthAgo: monthAgo ? monthAgo.toFixed(3) : null,\n      yearAgo: yearAgo ? yearAgo.toFixed(3) : null,\n      avg5y: avg5y.toFixed(3),\n      devFromAvg: devFromAvg + '%'\n    };\n  }.bind(this))\n);\n\nresults.oil_gold_ratio = (results.crude_oil.current / results.gold.current).toFixed(4);\nresults.copper_gold_ratio = (results.copper.current / results.gold.current).toFixed(4);\nresults.wheat_corn_spread = (results.wheat.current - results.corn.current).toFixed(2);\n\nreturn [{ json: results }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        128,
        14288
      ],
      "id": "a8f77620-ed9b-42f1-9c63-5b68d1478033",
      "name": "Code in JavaScript4",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\n// Filter only friday type\nconst fridays = items.filter(function(item) {\n  return item.json.dayType === 'friday';\n});\n\n// Sort by date descending and take the last one\nfridays.sort(function(a, b) {\n  return new Date(b.json.date) - new Date(a.json.date);\n});\n\nconst last3Fridays = fridays.slice(0, 3);\n\nreturn last3Fridays.map(function(item) {\n  return { json: item.json };\n});"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        176,
        18320
      ],
      "id": "b964c982-e072-4362-bf4f-cba859790180",
      "name": "Code in JavaScript5"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\nconst combined = items.map(function(item, index) {\n  return 'FRIDAY ' + (index + 1) + ' (' + item.json.date + '):\\n' + item.json.briefing;\n}).join('\\n\\n---\\n\\n');\n\nreturn [{ json: { threeWeekSummary: combined } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        320,
        18320
      ],
      "id": "edf1a6bc-f6c0-4a5a-b710-72606e45b53b",
      "name": "Code in JavaScript17"
    },
    {
      "parameters": {
        "jsCode": "const raw = $json.content[0].text\n  .replace(/```json\\n?/g, '')\n  .replace(/```\\n?/g, '')\n  .trim();\n\nreturn [{ json: { threeWeekSummary: raw } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        800,
        18336
      ],
      "id": "de6b0351-8bc6-4c56-9136-87f786a2f1f2",
      "name": "Code in JavaScript18"
    },
    {
      "parameters": {
        "method": "POST",
        "url": "https://api.anthropic.com/v1/messages",
        "authentication": "genericCredentialType",
        "genericAuthType": "httpHeaderAuth",
        "sendHeaders": true,
        "headerParameters": {
          "parameters": [
            {
              "name": "anthropic-version",
              "value": "2023-06-01"
            },
            {
              "name": "content-type",
              "value": "application/json"
            }
          ]
        },
        "sendBody": true,
        "specifyBody": "json",
        "jsonBody": "={\n  \"model\": \"claude-sonnet-4-6\",\n  \"max_tokens\": 5000,\n  \"messages\": [\n    {\n      \"role\": \"user\",\n      \"content\": \"You are a macro research assistant. Below are the last 3 weekly Friday briefings. Your job is to produce a concise 3-week trend summary for a senior macro analyst who will use it alongside this week's fresh data.\\n\\nHere are the 3 Friday briefings:\\n{{ $json.escapedSummary }}\\n\\nWrite a structured summary covering these sections. Be concise — maximum 2-3 sentences per section. Focus on TRENDS and CHANGES, not on repeating individual data points.\\n\\nFORMAT:\\n\\nRATES & YIELD CURVE\\n[What has been happening to yields and curve shape over 3 weeks. Any inflection or continuation?]\\n\\nCREDIT CONDITIONS\\n[IG, HY, EMBI spread trend. Tightening, widening, or stable? Any stress signals emerging?]\\n\\nFED & CENTRAL BANKS\\n[How has rate path pricing shifted over 3 weeks? Any policy pivots or surprises?]\\n\\nLABOUR MARKET\\n[Claims and NFP trend. Deteriorating, stable, or improving?]\\n\\nFINANCIAL CONDITIONS\\n[NFCI trend. Tightening or loosening over the period?]\\n\\nCOMMODITIES\\n[Oil, gold, copper direction. Any ratio signals worth flagging?]\\n\\nFX\\n[DXY, EUR/USD, USD/JPY trend. Dollar strengthening or weakening?]\\n\\nSENTIMENT & POSITIONING\\n[Any shifts in risk tone, VIX trend, or notable positioning changes?]\\n\\nKEY THEME\\n[One sentence: the single most important macro development of the last 3 weeks that the analyst must factor into this week's assessment.]\\n\\nRULES:\\n- Maximum 500 words total\\n- No data tables, no bullet points — flowing prose only\\n- Do not repeat individual numbers unless critical for context\\n- Focus on direction and regime, not snapshots\\n- If a trend is unclear or data was missing, say so in one word: unclear\"\n    }\n  ]\n}",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        640,
        18336
      ],
      "id": "9519129d-0ce6-4eac-a04c-965069db7c57",
      "name": "Saturday Claude analyst1",
      "credentials": {
        "httpHeaderAuth": {
          "id": "Zk68PWIuzvLxCQoA",
          "name": "Header Auth account"
        }
      },
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const summary = $json.threeWeekSummary || '';\n\nconst escaped = summary\n  .replace(/\\\\/g, '\\\\\\\\')\n  .replace(/\"/g, '\\\\\"')\n  .replace(/\\n/g, '\\\\n')\n  .replace(/\\r/g, '\\\\r');\n\nreturn [{\n  json: {\n    escapedSummary: escaped\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        480,
        18336
      ],
      "id": "454e6e42-8d36-4ced-96dd-d144e450ac2e",
      "name": "Code in JavaScript19"
    },
    {
      "parameters": {
        "operation": "append",
        "documentId": {
          "__rl": true,
          "value": "1UEEzIzzieLc9WCzVf3fN2y6O8m-URd73XOteIhBg-rA",
          "mode": "list",
          "cachedResultName": "daily news",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1UEEzIzzieLc9WCzVf3fN2y6O8m-URd73XOteIhBg-rA/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 316251313,
          "mode": "list",
          "cachedResultName": "daily and weekly news",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1UEEzIzzieLc9WCzVf3fN2y6O8m-URd73XOteIhBg-rA/edit#gid=316251313"
        },
        "columns": {
          "mappingMode": "defineBelow",
          "value": {
            "date": "={{ $json.date }}",
            "dayType": "={{ $json.dayType }}",
            "briefing": "={{ $json.briefing }}"
          },
          "matchingColumns": [],
          "schema": [
            {
              "id": "date",
              "displayName": "date",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "dayType",
              "displayName": "dayType",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "briefing",
              "displayName": "briefing",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            }
          ],
          "attemptToConvertTypes": false,
          "convertFieldsToString": false
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        1696,
        32
      ],
      "id": "8e72bc2a-9c6d-4d62-b56c-a4ea71f13e3f",
      "name": "macro journal1",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "credentials": {
        "googleSheetsOAuth2Api": {
          "id": "tTGsYvbF44xP87tF",
          "name": "Google Sheets account"
        }
      },
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "documentId": {
          "__rl": true,
          "value": "1UEEzIzzieLc9WCzVf3fN2y6O8m-URd73XOteIhBg-rA",
          "mode": "list",
          "cachedResultName": "daily news",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1UEEzIzzieLc9WCzVf3fN2y6O8m-URd73XOteIhBg-rA/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 316251313,
          "mode": "list",
          "cachedResultName": "daily and weekly news",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1UEEzIzzieLc9WCzVf3fN2y6O8m-URd73XOteIhBg-rA/edit#gid=316251313"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        16,
        18480
      ],
      "id": "2ece8683-1697-45c1-ae9f-e079dc9223e9",
      "name": "macro journal2",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "credentials": {
        "googleSheetsOAuth2Api": {
          "id": "tTGsYvbF44xP87tF",
          "name": "Google Sheets account"
        }
      },
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\n// Remove dayType filter — take all weekdays\nconst allDays = items.filter(function(item) {\n  return item.json.dayType !== 'saturday'; // exclude saturday if it's in the sheet\n});\n\n// Sort by date descending and take last 5\nallDays.sort(function(a, b) {\n  return new Date(b.json.date) - new Date(a.json.date);\n});\n\nconst last5Days = allDays.slice(0, 5);\n\nreturn last5Days.map(function(item) {\n  return { json: item.json };\n});"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        176,
        18480
      ],
      "id": "30a529aa-6c5d-443b-ab5b-edef80d199dc",
      "name": "Code in JavaScript15"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\nconst combined = items.map(function(item, index) {\n  return 'DAY ' + (index + 1) + ' (' + item.json.date + ' — ' + item.json.dayType + '):\\n' + item.json.briefing;\n}).join('\\n\\n---\\n\\n');\n\nreturn [{ json: { weekSynthesis: combined } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        320,
        18480
      ],
      "id": "98fee4d7-d669-4eb4-9df4-386147b1e1d9",
      "name": "Code in JavaScript20"
    },
    {
      "parameters": {
        "jsCode": "const raw = $json.content[0].text\n  .replace(/```json\\n?/g, '')\n  .replace(/```\\n?/g, '')\n  .trim();\n\nreturn [{ json: { weekSynthesis: raw } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        800,
        18496
      ],
      "id": "bccf26b8-4454-49b2-bcd7-f548d6b2071e",
      "name": "Code in JavaScript25"
    },
    {
      "parameters": {
        "method": "POST",
        "url": "https://api.anthropic.com/v1/messages",
        "authentication": "genericCredentialType",
        "genericAuthType": "httpHeaderAuth",
        "sendHeaders": true,
        "headerParameters": {
          "parameters": [
            {
              "name": "anthropic-version",
              "value": "2023-06-01"
            },
            {
              "name": "content-type",
              "value": "application/json"
            }
          ]
        },
        "sendBody": true,
        "specifyBody": "json",
        "jsonBody": "={\n  \"model\": \"claude-sonnet-4-6\",\n  \"max_tokens\": 5000,\n  \"messages\": [\n    {\n      \"role\": \"user\",\n      \"content\": \"You are a macro research assistant. Below are the daily macro briefings from this week (Monday to Friday). Your job is to produce a concise week-in-review synthesis for a senior macro analyst who will use it alongside a 3-week trend summary and this week's Saturday snapshot.\\n\\nHere are the 5 daily briefings:\\n{{ $json.escapedSummary }}\\n\\nWrite a structured summary covering these sections. Be concise — maximum 2-3 sentences per section. Focus on WHAT CHANGED and WHAT BUILT across the week, not on repeating individual data points.\\n\\nFORMAT:\\n\\nRATES & YIELD CURVE\\n[How did yields move across the week? Any single-day spikes or sustained drift? Curve shape shift?]\\n\\nCREDIT CONDITIONS\\n[Did spreads widen or tighten during the week? Any intraweek stress that resolved or persisted into Friday?]\\n\\nFED & CENTRAL BANKS\\n[Any Fed speakers, data prints or events that repriced the rate path during the week?]\\n\\nLABOUR MARKET\\n[Any labour data mid-week that shifted the narrative?]\\n\\nFINANCIAL CONDITIONS\\n[Did conditions tighten or loosen across the week? Any notable divergence from yield moves?]\\n\\nCOMMODITIES\\n[How did oil, gold move across the week? Any narrative that built across multiple days?]\\n\\nFX\\n[Dollar direction across the week. Any single catalyst that drove a major FX move?]\\n\\nSENTIMENT & POSITIONING\\n[How did risk tone evolve day by day? VIX direction, any intraweek reversal in sentiment?]\\n\\nKEY DEVELOPMENT\\n[One sentence: the single most important thing that happened this week that will NOT be visible in Saturday's snapshot data alone.]\\n\\nRULES:\\n- Maximum 500 words total\\n- No data tables, no bullet points — flowing prose only\\n- Do not repeat individual numbers unless critical for context\\n- Focus on trajectory and inflection points across the week, not Friday closing levels\\n- If a day was missing or data was thin, say so in one word: unclear\"\n    }\n  ]\n}",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        640,
        18496
      ],
      "id": "d575e110-05f2-4c0c-9817-e904bf9e3c13",
      "name": "Saturday Claude analyst2",
      "credentials": {
        "httpHeaderAuth": {
          "id": "Zk68PWIuzvLxCQoA",
          "name": "Header Auth account"
        }
      },
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const summary = $json.weekSynthesis || '';\n\nconst escaped = summary\n  .replace(/\\\\/g, '\\\\\\\\')\n  .replace(/\"/g, '\\\\\"')\n  .replace(/\\n/g, '\\\\n')\n  .replace(/\\r/g, '\\\\r');\n\nreturn [{\n  json: {\n    escapedSummary: escaped\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        480,
        18496
      ],
      "id": "c1baf657-62ca-4f3e-a700-04c3030f4ac9",
      "name": "Code in JavaScript29"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=BAA&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        8192
      ],
      "id": "f9bd3aaa-40ee-43b2-8f3a-59ff4b8a39c7",
      "name": "BAA",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=AAA&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        8320
      ],
      "id": "c9e7ce8e-c70a-4736-9bd0-72fe3845133e",
      "name": "AAA",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=IORB&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        9040
      ],
      "id": "24a5053b-c99f-4957-896b-869f32e70510",
      "name": "IORB",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=BAMLH0A1HYBB&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        8464
      ],
      "id": "5c2c87cb-c4bc-40ca-9a05-1408a7476da6",
      "name": "BB",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=BAMLH0A3HYC&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        8592
      ],
      "id": "228f0bf1-fae4-467f-9a4e-d24e3b27831c",
      "name": "CCC",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\nconst baa = items[0].json;\nconst aaa = items[1].json;\n\n// Calculate spread at each time point\nconst spread = {\n  label: 'BAA-AAA Credit Spread',\n  current: parseFloat((baa.current - aaa.current).toFixed(3)),\n  weekAgo: baa.weekAgo && aaa.weekAgo ? parseFloat((baa.weekAgo - aaa.weekAgo).toFixed(3)) : null,\n  monthAgo: baa.monthAgo && aaa.monthAgo ? parseFloat((baa.monthAgo - aaa.monthAgo).toFixed(3)) : null,\n  yearAgo: baa.yearAgo && aaa.yearAgo ? parseFloat((baa.yearAgo - aaa.yearAgo).toFixed(3)) : null,\n  avg5y: parseFloat((parseFloat(baa.avg5y) - parseFloat(aaa.avg5y)).toFixed(3))\n};\n\n// Week direction and change\nif (spread.weekAgo !== null) {\n  spread.weekChange = parseFloat((spread.current - spread.weekAgo).toFixed(3));\n  spread.direction = spread.weekChange > 0 ? 'WIDENING' : 'TIGHTENING';\n}\n\n// Stress signal\nlet signal = 'NORMAL';\nif (spread.current > spread.avg5y * 1.5) signal = 'HIGH STRESS';\nelse if (spread.current > spread.avg5y * 1.2) signal = 'ELEVATED';\nelse if (spread.current < spread.avg5y * 0.8) signal = 'TIGHT';\nspread.signal = signal;\n\nreturn [{ json: spread }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        624,
        8272
      ],
      "id": "952fb8c0-9d74-47a7-8131-f58cad4444b1",
      "name": "AAA-BAA spread sress"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\n\nconst current = data.current;\nconst avg = parseFloat(data.avg5y);\n\nlet signal = 'NORMAL';\nif (current > 4.5) signal = 'HIGH STRESS';\nelse if (current > 3.5) signal = 'ELEVATED';\nelse if (current > avg * 1.2) signal = 'ABOVE AVERAGE';\nelse if (current < avg * 0.8) signal = 'TIGHT';\n\nlet weekChange = null;\nlet direction = null;\nif (data.weekAgo) {\n  weekChange = parseFloat((current - data.weekAgo).toFixed(2));\n  direction = weekChange > 0 ? 'WIDENING' : 'TIGHTENING';\n}\n\nreturn [{\n  json: {\n    ...data,\n    signal,\n    weekChange,\n    direction\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        448,
        8464
      ],
      "id": "d37cffe0-7387-4057-a60b-036b9e017adb",
      "name": "BB spread stress"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\n\nconst current = data.current;\nconst avg = parseFloat(data.avg5y);\n\nlet signal = 'NORMAL';\nif (current > 15.0) signal = 'CRISIS';\nelse if (current > 12.0) signal = 'HIGH STRESS';\nelse if (current > avg * 1.2) signal = 'ELEVATED';\nelse if (current < avg * 0.8) signal = 'TIGHT';\n\nlet weekChange = null;\nlet direction = null;\nif (data.weekAgo) {\n  weekChange = parseFloat((current - data.weekAgo).toFixed(2));\n  direction = weekChange > 0 ? 'WIDENING' : 'TIGHTENING';\n}\n\nreturn [{\n  json: {\n    ...data,\n    signal,\n    weekChange,\n    direction\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        432,
        8608
      ],
      "id": "31949b11-e169-446b-9769-b2b54f93d75c",
      "name": "CCC spread stress"
    },
    {
      "parameters": {
        "jsCode": "// HY-IG SPREAD\nconst hy = $('HY credit').first().json;\nconst ig = $('IG Spread').first().json;\n\nconst current = parseFloat((hy.current - ig.current).toFixed(3));\nconst weekAgo = hy.weekAgo && ig.weekAgo \n  ? parseFloat((parseFloat(hy.weekAgo) - parseFloat(ig.weekAgo)).toFixed(3)) \n  : null;\nconst monthAgo = hy.monthAgo && ig.monthAgo \n  ? parseFloat((parseFloat(hy.monthAgo) - parseFloat(ig.monthAgo)).toFixed(3)) \n  : null;\nconst yearAgo = hy.yearAgo && ig.yearAgo \n  ? parseFloat((parseFloat(hy.yearAgo) - parseFloat(ig.yearAgo)).toFixed(3)) \n  : null;\nconst avg5y = parseFloat((parseFloat(hy.avg5y) - parseFloat(ig.avg5y)).toFixed(3));\n\nlet weekChange = null;\nlet direction = null;\nif (weekAgo !== null) {\n  weekChange = parseFloat((current -parseFloat(weekAgo)).toFixed(3));\n  direction = weekChange > 0 ? 'WIDENING' : 'TIGHTENING';\n}\n\nconst devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1) + '%';\n\nlet signal = 'NORMAL';\nif (current > avg5y * 1.3 || current > 5.0) signal = 'HIGH STRESS';\nelse if (current > avg5y * 1.15 || current > 3.5) signal = 'ELEVATED';\nelse if (current < avg5y * 0.85 && current < 2.0) signal = 'TIGHT';\n\nreturn [{\n  json: {\n    label: 'HY-IG Spread',\n    current,\n    weekAgo,\n    monthAgo,\n    yearAgo,\n    avg5y,\n    devFromAvg,\n    weekChange,\n    direction,\n    signal\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        576,
        8816
      ],
      "id": "8a0fa69a-089f-4aee-9867-738936230793",
      "name": "HY IG Spread"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=COMPOUT&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        9504
      ],
      "id": "1ac93648-8e9d-4288-a481-b15299559813",
      "name": "Total CP outstanding",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=FINCPN&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        9760
      ],
      "id": "517c0c5a-3bd2-4f62-be95-9e47efbbef02",
      "name": "Financial CP outstanding",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=DTBSPCKCT2NWW&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        9632
      ],
      "id": "5dc0b80f-bca3-42e9-87f4-cdf284891cee",
      "name": "Tier-2 CP outstanding",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=DCPF3M&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        10080
      ],
      "id": "6108e898-6598-40ba-b855-8d7d8414e470",
      "name": "3-month financial CP rate",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=DCPN3M&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        10240
      ],
      "id": "e5f1b116-d7d6-4afd-8919-15448e9a8aa3",
      "name": "3-month non financial CP rate",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=DTB3&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        9920
      ],
      "id": "dbf7b63e-b40b-4022-ad9e-71ff7d24b6ef",
      "name": "3-month T-bill",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\n\nconst current = data.current;\nconst weekAgo = data.weekAgo;\nconst monthAgo = data.monthAgo;\nconst avg5y = parseFloat(data.avg5y);\n\n// Week and month change in percent\nlet weekChangePct = null;\nlet monthChangePct = null;\nlet weekDirection = null;\n\nif (weekAgo) {\n  weekChangePct = parseFloat(((current - weekAgo) / weekAgo * 100).toFixed(2));\n  weekDirection = weekChangePct > 0 ? 'EXPANDING' : 'CONTRACTING';\n}\n\nif (monthAgo) {\n  monthChangePct = parseFloat(((current - monthAgo) / monthAgo * 100).toFixed(2));\n}\n\n// Signal based on rate of change — direction matters more than level\nlet signal = 'NORMAL';\nlet stressNote = null;\n\nif (weekChangePct !== null && monthChangePct !== null) {\n  if (weekChangePct < -5 || monthChangePct < -10) {\n    signal = 'CRISIS — funding collapse';\n    stressNote = 'Financial CP collapsing. Banks losing short-term funding access. Fed intervention risk.';\n  } else if (weekChangePct < -3 || monthChangePct < -6) {\n    signal = 'HIGH STRESS';\n    stressNote = 'Financial CP contracting fast. Banks under short-term funding pressure.';\n  } else if (weekChangePct < -1.5 || monthChangePct < -3) {\n    signal = 'ELEVATED';\n    stressNote = 'Financial CP declining. Monitor for acceleration.';\n  } else if (current < avg5y * 0.85) {\n    signal = 'BELOW AVERAGE — watch trend';\n    stressNote = 'Financial CP below 5Y average. Structural or cyclical reduction.';\n  } else if (weekChangePct > 3 && monthChangePct > 5) {\n    signal = 'EXPANDING — abundant funding';\n    stressNote = null;\n  }\n}\n\nreturn [{\n  json: {\n    label: 'financial commercial papers change',\n    weekChangePct,\n    monthChangePct,\n    weekDirection,\n    signal,\n    stressNote\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        448,
        9760
      ],
      "id": "ac1b8129-0cbe-4313-bc84-d061d81a6100",
      "name": "financial CP stress"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('finCP', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        9760
      ],
      "id": "2510d7c8-bc48-43c1-bf65-3063f419e93b",
      "name": "financial CP outstanding"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('totalCP', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        9504
      ],
      "id": "e4207b9a-5028-4e9c-b87e-dc3f6455050b",
      "name": "Total CP outstanding1"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('tier2CP', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        9632
      ],
      "id": "590a0d0c-55e3-44da-8cce-785fdc1f77a6",
      "name": "Tier-2 CP outstanding1"
    },
    {
      "parameters": {
        "jsCode": "const tier1 = $('Total CP outstanding1').first().json;\nconst tier2 = $('Tier-2 CP outstanding1').first().json;\n\n// Convert Tier-2 from millions to billions to match Tier-1 units\nconst tier2Converted = {\n  ...tier2,\n  current: tier2.current / 1000,\n  weekAgo: tier2.weekAgo ? tier2.weekAgo / 1000 : null,\n  monthAgo: tier2.monthAgo ? tier2.monthAgo / 1000 : null,\n  yearAgo: tier2.yearAgo ? tier2.yearAgo / 1000 : null,\n  avg5y: parseFloat(tier2.avg5y) / 1000\n};\n\n// Calculate ratio at each time point\nconst calcRatio = (t2, t1) => {\n  if (!t2 || !t1 || t1 === 0) return null;\n  return parseFloat((t2 / t1 * 100).toFixed(2));\n};\n\nconst ratioCurrent = calcRatio(tier2Converted.current, tier1.current);\nconst ratioWeekAgo = calcRatio(tier2Converted.weekAgo, tier1.weekAgo);\nconst ratioMonthAgo = calcRatio(tier2Converted.monthAgo, tier1.monthAgo);\n\n// Week change in ratio points\nlet ratioWeekChange = null;\nlet ratioDirection = null;\n\nif (ratioCurrent !== null && ratioWeekAgo !== null) {\n  ratioWeekChange = parseFloat((ratioCurrent - ratioWeekAgo).toFixed(2));\n  ratioDirection = ratioWeekChange > 0 \n    ? 'RATIO RISING — quality discrimination easing' \n    : 'RATIO FALLING — quality discrimination increasing';\n}\n\n// Signal based on empirical data:\n// Current ratio Tier-2/Total = ~7.5% = healthy market\n// Stress = ratio falling significantly below current normal\n\nlet signal = 'NORMAL';\nlet stressNote = null;\n\nif (ratioCurrent !== null) {\n  if (ratioCurrent < 2) {\n    signal = 'CRISIS — Tier-2 market frozen';\n    stressNote = 'Tier-2 nearly inaccessible. Only highest-quality issuers funding. Fed intervention likely needed.';\n  } else if (ratioCurrent < 3) {\n    signal = 'HIGH STRESS — severe quality discrimination';\n    stressNote = 'Investors heavily fleeing lower-quality CP. Lower-rated issuers losing short-term funding access.';\n  } else if (ratioCurrent < 4) {\n    signal = 'ELEVATED — quality discrimination building';\n    stressNote = 'Tier-2 share declining. Monitor for acceleration below 3%.';\n  } else if (ratioCurrent < 5) {\n    signal = 'WATCH — below normal range';\n    stressNote = 'Tier-2 ratio approaching stress territory. No action yet but directional concern.';\n  } else {\n    signal = 'NORMAL — healthy quality distribution';\n  }\n\n  // Speed of deterioration overrides level signal\n  if (ratioWeekChange !== null && ratioWeekChange < -1.0) {\n    signal = signal + ' | FAST DETERIORATION';\n    stressNote = (stressNote || '') +\n      ` Ratio fell ${Math.abs(ratioWeekChange).toFixed(2)}pp this week — speed signal active.`;\n  }\n}\n\nreturn [{\n  json: {\n    label: 'Tier2/Total commerical papers ratio',\n    ratio_current: ratioCurrent,\n    ratio_weekAgo: ratioWeekAgo,\n    ratio_monthAgo: ratioMonthAgo,\n    ratio_weekChange: ratioWeekChange,\n    ratio_direction: ratioDirection,\n    signal,\n    stressNote\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        592,
        9568
      ],
      "id": "b7ee98e5-e88a-4015-85ff-c5f5e5ed5017",
      "name": "Tier 2/Total stress"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('baa', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        8192
      ],
      "id": "6bc62ad8-facf-4cbf-8511-435e52dbe610",
      "name": "BAA1"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('aaa', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        8336
      ],
      "id": "6f0700ce-05f9-4221-8e82-9d05966b0fbf",
      "name": "AAA1"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('bbspread', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        8464
      ],
      "id": "0763f3cd-9acc-4771-956c-5fef6555aadc",
      "name": "BB1"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('cccspread', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        8608
      ],
      "id": "05a0204e-4a93-4722-901f-db4dd35e95e4",
      "name": "CCC1"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('hycreditSpread', data.observations);\nreturn [{ json: result }];\n"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        8768
      ],
      "id": "e8c284fc-a81c-4427-aeab-e7ef5d29b91c",
      "name": "HY credit"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('igcreditSpread', data.observations);\nreturn [{ json: result }];\n"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        8896
      ],
      "id": "59e04ba1-d75d-4159-9759-d435d949e4db",
      "name": "IG Spread"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('iorb', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        9040
      ],
      "id": "4358e3ce-84f1-4a46-8a05-fdc575fe3166",
      "name": "IORB1"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        432,
        10176
      ],
      "id": "28b7f2c9-41cb-4d50-bc6d-ba5b86c5e399",
      "name": "Merge5"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('finCprate', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        10080
      ],
      "id": "69c468ae-3299-4750-ab62-615d229e5b9a",
      "name": "3 month financial CP"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('nonfinCPrate', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        10240
      ],
      "id": "fcc4753e-019c-40a5-886e-3e1b6ba32224",
      "name": "3 month non-financial CP"
    },
    {
      "parameters": {
        "jsCode": "const finCP = $('3 month financial CP').first().json;\nconst nonFinCP = $('3 month non-financial CP').first().json;\n\nconst current = parseFloat((finCP.current - nonFinCP.current).toFixed(3));\nconst weekAgo = finCP.weekAgo && nonFinCP.weekAgo\n  ? parseFloat((parseFloat(finCP.weekAgo) - parseFloat(nonFinCP.weekAgo)).toFixed(3))\n  : null;\nconst monthAgo = finCP.monthAgo && nonFinCP.monthAgo\n  ? parseFloat((parseFloat(finCP.monthAgo) - parseFloat(nonFinCP.monthAgo)).toFixed(3))\n  : null;\nconst avg5y = parseFloat((parseFloat(finCP.avg5y) - parseFloat(nonFinCP.avg5y)).toFixed(3));\nconst deviationFromNorm = parseFloat((current - avg5y).toFixed(3));\n\nlet weekChange = null;\nlet direction = null;\nif (weekAgo !== null) {\n  weekChange = parseFloat((current - weekAgo).toFixed(3));\n  direction = weekChange > 0 ? 'WIDENING' : 'TIGHTENING';\n}\n\nconst devFromAvg = ((current - avg5y) / Math.abs(avg5y) * 100).toFixed(1) + '%';\n\nlet signal = 'NORMAL';\nlet stressNote = null;\n\nif (deviationFromNorm > 0.30) {\n  signal = 'HIGH STRESS — bank-specific funding stress';\n  stressNote = 'Financial CP well above historical premium. Market pricing bank credit risk.';\n} else if (deviationFromNorm > 0.15) {\n  signal = 'ELEVATED — bank funding pressure building';\n  stressNote = 'Financial CP rising above norm. Monitor for acceleration.';\n} else if (deviationFromNorm < -0.30) {\n  signal = 'HIGH STRESS — corporate sector stress';\n  stressNote = 'Non-financial CP well above norm. Corporate sector under funding pressure.';\n} else if (deviationFromNorm < -0.15) {\n  signal = 'ELEVATED — corporate funding pressure';\n  stressNote = 'Non-financial CP rising relative to financial. Corporate stress building.';\n}\n\nif (weekChange !== null && Math.abs(weekChange) > 0.10) {\n  signal = signal + ' | FAST MOVE';\n  stressNote = (stressNote || '') +\n    ` Spread moved ${weekChange.toFixed(3)}% this week — speed signal.`;\n}\n\nreturn [{\n  json: {\n    label: 'Financial vs NonFin CP Spread',\n    current,\n    weekAgo,\n    monthAgo,\n    avg5y,\n    devFromAvg,\n    deviationFromNorm,\n    weekChange,\n    direction,\n    signal,\n    stressNote\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        576,
        10176
      ],
      "id": "1cf54fae-37fc-4284-a6c7-44e363adffe6",
      "name": "financil vs non-financial"
    },
    {
      "parameters": {
        "jsCode": "const finCP = $('3 month financial CP').first().json;\nconst tbill = $('3 month T bills').first().json;\n\nconst current = parseFloat((finCP.current - tbill.current).toFixed(3));\nconst weekAgo = finCP.weekAgo && tbill.weekAgo\n  ? parseFloat((parseFloat(finCP.weekAgo) - parseFloat(tbill.weekAgo)).toFixed(3))\n  : null;\nconst monthAgo = finCP.monthAgo && tbill.monthAgo\n  ? parseFloat((parseFloat(finCP.monthAgo) - parseFloat(tbill.monthAgo)).toFixed(3))\n  : null;\nconst yearAgo = finCP.yearAgo && tbill.yearAgo\n  ? parseFloat((parseFloat(finCP.yearAgo) - parseFloat(tbill.yearAgo)).toFixed(3))\n  : null;\nconst avg5y = parseFloat((parseFloat(finCP.avg5y) - parseFloat(tbill.avg5y)).toFixed(3));\n\nlet weekChange = null;\nlet direction = null;\nif (weekAgo !== null) {\n  weekChange = parseFloat((current - weekAgo).toFixed(3));\n  direction = weekChange > 0 ? 'WIDENING' : 'TIGHTENING';\n}\n\nconst devFromAvg = ((current - avg5y) / Math.abs(avg5y) * 100).toFixed(1) + '%';\n\n// Signal — CP-Tbill spread (pure credit risk premium)\n// Historical context:\n// Normal calm: 10-30bp (0.10-0.30%)\n// Mild stress: 30-75bp\n// Significant stress: 75-150bp\n// Crisis (2008): 200-300bp+\n// Use relative thresholds vs avg5y + absolute floors\n\nlet signal = 'NORMAL';\nlet stressNote = null;\n\nconst avgSpread = parseFloat(finCP.avg5y) - parseFloat(tbill.avg5y);\n// avg5y: fin 3.604% - tbill 3.769% = -0.165%\n// Current: 3.90% - 3.99% = -0.09%\n// Current is ABOVE historical average by 0.075%\n// This is slightly tighter than normal — no stress\n\n// Stress thresholds relative to historical average:\nif (current > avgSpread + 0.75) signal = 'HIGH STRESS';\nelse if (current > avgSpread + 0.30) signal = 'ELEVATED';\nelse if (current > avgSpread + 0.10) signal = 'WATCH';\nelse signal = 'NORMAL';\n\nif (weekChange !== null && weekChange > 0.15) {\n  signal = signal + ' | FAST WIDENING';\n  stressNote = (stressNote || '') + ` Spread widened ${weekChange.toFixed(3)}% this week — speed signal.`;\n}\n\nreturn [{\n  json: {\n    label: '3 month CP-Tbill Spread',\n    current,\n    weekAgo,\n    monthAgo,\n    yearAgo,\n    avg5y,\n    devFromAvg,\n    weekChange,\n    direction,\n    signal\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        576,
        9984
      ],
      "id": "8048d02b-0922-46de-b790-ca43bbd15a4a",
      "name": "3 month CP Tbills"
    },
    {
      "parameters": {
        "jsCode": "// This node takes the outputs of your existing nodes\n// and produces a combined diagnostic\nconst cpOutstanding = $('financial CP stress').first().json;\nconst cpTbillSpread = $('3 month CP Tbills').first().json;\n\nconst outstandingSignal = cpOutstanding.signal;\nconst spreadSignal = cpTbillSpread.signal;\nconst outstandingDirection = cpOutstanding.weekDirection;\nconst spreadDirection = cpTbillSpread.direction;\n\n// Diagnostic matrix\nlet scenario = 'NORMAL';\nlet implication = null;\n\nconst outstandingStressed = outstandingSignal.includes('STRESS') || outstandingSignal.includes('ELEVATED');\nconst spreadStressed = spreadSignal.includes('STRESS') || spreadSignal.includes('ELEVATED');\nconst outstandingContracting = outstandingDirection === 'CONTRACTING';\nconst spreadWidening = spreadDirection === 'WIDENING';\n\nif (outstandingStressed && spreadStressed) {\n  scenario = 'CONFIRMED FUNDING STRESS';\n  implication = 'Both quantity (outstanding falling) and price (spreads rising) confirm stress. High conviction signal. Banks losing short-term funding access.';\n} else if (spreadStressed && !outstandingStressed) {\n  scenario = 'PRICE STRESS ONLY — early stage';\n  implication = 'Spreads rising but outstanding stable. Investors demanding more yield but still lending. Early warning — watch for outstanding to follow.';\n} else if (outstandingStressed && !spreadStressed) {\n  scenario = 'QUANTITY STRESS ONLY — investigate';\n  implication = 'Outstanding falling but spreads tight. Could be deliberate deleveraging not stress. Investigate cause before treating as stress signal.';\n} else if (outstandingContracting && spreadWidening) {\n  scenario = 'EARLY DETERIORATION — both moving';\n  implication = 'Not yet at stress thresholds but both price and quantity moving in stress direction. Watch for escalation.';\n} else {\n  scenario = 'NO STRESS — CP markets functioning normally';\n  implication = null;\n}\n\nreturn [{\n  json: {\n    label: 'CP Outstanding vs Spreads Diagnostic',\n    outstanding_signal: outstandingSignal,\n    spread_signal: spreadSignal,\n    outstanding_direction: outstandingDirection,\n    spread_direction: spreadDirection,\n    scenario,\n    implication\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        864,
        9840
      ],
      "id": "c55e0b57-ab65-42d9-a082-0808e0f295a1",
      "name": "CP outstanding vs CP spread"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('3monthbll', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        9920
      ],
      "id": "177605c4-3e35-47d9-b302-62ffcaaac706",
      "name": "3 month T bills"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=WTREGEN&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        10416
      ],
      "id": "49203553-a203-46b8-b86c-985e62250916",
      "name": "TGA",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('tga', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        10416
      ],
      "id": "68700b37-4289-4b49-a910-d96d5d857b25",
      "name": "TGA1"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=RRPONTSYD&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        10688
      ],
      "id": "5a552319-755d-4096-abcc-90f8778fa187",
      "name": "reverse repo",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('revrepo', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        10688
      ],
      "id": "a61dcc4b-2b30-4e4f-b5e8-d537f6e8854d",
      "name": "reverse repo1"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=RPONTSYD&api_key=YOUR_FRED_API_KEY",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        10832
      ],
      "id": "eed7e9de-0306-4a5f-afbf-cf3b0ba5ca00",
      "name": "repo",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0] !== undefined ? vals[0] : null;\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[259] !== undefined ? vals[259] : null;\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('repo', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        10832
      ],
      "id": "0a41a2f9-fc18-4f2a-8546-cf73f058c7ce",
      "name": "repo1"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('bankreserves', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        10544
      ],
      "id": "e2ee31ee-7fc4-4625-8775-87721fcc9d6e",
      "name": "bank reserves1"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\n\nconst current = data.current;\nconst weekAgo = data.weekAgo;\nconst yearAgo = data.yearAgo;\n\nlet signal = 'DRAINED — no excess liquidity buffer';\nlet stressNote = 'RRP near zero.';\n\n// The only meaningful signal now is if RRP starts rising again\nif (weekAgo && current > weekAgo * 3 && current > 5) {\n  signal = 'RISING — excess liquidity building';\n  stressNote = 'RRP rising from near-zero base. Could indicate new Fed liquidity injection or money market fund risk-off positioning.';\n} else if (weekAgo && current < weekAgo * 0.5 && current < 1) {\n  signal = 'DRAINING FURTHER';\n  stressNote = 'RRP continuing to drain. Absolute floor approaching.';\n}\n\n// Year-over-year context\nconst yoyChange = yearAgo \n  ? parseFloat(((current - yearAgo) / yearAgo * 100).toFixed(1))\n  : null;\n\nreturn [{\n  json: {\n    ...data,\n    signal,\n    stressNote\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        448,
        10688
      ],
      "id": "369afe4c-d26d-4612-a3d1-3a3ccd32e25e",
      "name": "reverse repo stress"
    },
    {
      "parameters": {
        "jsCode": "const reserves = $('bank reserves1').first().json;\nconst rrp = $('reverse repo1').first().json;\nconst tga = $('TGA1').first().json;\n\n// Convert reserves from millions to billions\nconst reservesCurrent = reserves.current / 1000;\nconst reservesWeekAgo = reserves.weekAgo ? reserves.weekAgo / 1000 : null;\nconst reservesMonthAgo = reserves.monthAgo ? reserves.monthAgo / 1000 : null;\n\n// RRP already in billions\nconst rrpCurrent = rrp.current;\nconst rrpWeekAgo = rrp.weekAgo !== undefined ? rrp.weekAgo : null;\nconst rrpMonthAgo = rrp.monthAgo !== undefined ? rrp.monthAgo : null;\n\n// TGA convert from millions to billions\nconst tgaCurrent = tga.current / 1000;\nconst tgaWeekAgo = tga.weekAgo ? tga.weekAgo / 1000 : null;\nconst tgaMonthAgo = tga.monthAgo ? tga.monthAgo / 1000 : null;\n\n// Net liquidity in billions\nconst current = parseFloat((reservesCurrent + rrpCurrent - tgaCurrent).toFixed(1));\nconst weekAgo = reservesWeekAgo && tgaWeekAgo\n  ? parseFloat((reservesWeekAgo + (rrpWeekAgo || 0) - tgaWeekAgo).toFixed(1))\n  : null;\nconst monthAgo = reservesMonthAgo && tgaMonthAgo\n  ? parseFloat((reservesMonthAgo + (rrpMonthAgo || 0) - tgaMonthAgo).toFixed(1))\n  : null;\n\nlet weekChange = null;\nlet direction = null;\nif (weekAgo !== null) {\n  weekChange = parseFloat((current - weekAgo).toFixed(1));\n  direction = weekChange > 0 ? 'EXPANDING' : 'CONTRACTING';\n}\n\nconst componentAnalysis = {\n  reserves_bn: parseFloat(reservesCurrent.toFixed(1)),\n  rrp_bn: parseFloat(rrpCurrent.toFixed(1)),\n  tga_bn: parseFloat(tgaCurrent.toFixed(1)),\n  reserves_change: reservesWeekAgo\n    ? parseFloat((reservesCurrent - reservesWeekAgo).toFixed(1))\n    : null,\n  rrp_change: rrpWeekAgo !== null\n    ? parseFloat((rrpCurrent - rrpWeekAgo).toFixed(1))\n    : null,\n  tga_change: tgaWeekAgo\n    ? parseFloat((tgaCurrent - tgaWeekAgo).toFixed(1))\n    : null\n};\n\nlet driver = null;\nif (componentAnalysis.reserves_change !== null) {\n  const resChange = componentAnalysis.reserves_change;\n  const tgaChange = componentAnalysis.tga_change || 0;\n  const rrpChange = componentAnalysis.rrp_change || 0;\n\n  if (Math.abs(tgaChange) > Math.abs(resChange) && Math.abs(tgaChange) > Math.abs(rrpChange)) {\n    driver = tgaChange > 0\n      ? 'TGA RISING — Treasury absorbing liquidity'\n      : 'TGA FALLING — Treasury injecting liquidity';\n  } else if (Math.abs(resChange) > Math.abs(rrpChange)) {\n    driver = resChange > 0\n      ? 'RESERVES RISING — liquidity expanding'\n      : 'RESERVES FALLING — QT/drainage dominant';\n  } else {\n    driver = rrpChange > 0\n      ? 'RRP RISING — excess liquidity building'\n      : 'RRP FALLING — liquidity leaving system';\n  }\n}\n\nreturn [{\n  json: {\n    label: 'Net System Liquidity',\n    current,\n    weekAgo,\n    monthAgo,\n    weekChange,\n    direction,\n    driver,\n    components: componentAnalysis\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        576,
        10528
      ],
      "id": "cd5a4c85-930f-49a1-8264-98dd66606394",
      "name": "liquidity quantifier"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\n\nconst current = data.current;\nconst weekChange = data.weekChange;\nconst components = data.components;\n\nlet signal = 'NORMAL';\nlet stressNote = null;\nlet relief = null;\n\nif (current < 1500) {\n  signal = 'CRITICAL — severe liquidity shortage';\n  stressNote = 'Net liquidity below $1.5T. September 2019 type repo stress events likely imminent.';\n} else if (current < 1800) {\n  signal = 'HIGH STRESS — liquidity significantly below norm';\n  stressNote = 'Net liquidity below $1.8T. System vulnerable to funding shocks. Watch repo markets.';\n} else if (current < 2000) {\n  signal = 'ELEVATED — liquidity tightening';\n  stressNote = 'Net liquidity approaching $2.0T floor. Monitor TGA and reserve trends closely.';\n} else if (current > 2800) {\n  signal = 'ABUNDANT — excess liquidity';\n  stressNote = null;\n}\n\nif (weekChange !== null && weekChange < -100) {\n  signal = signal + ' | FAST DRAIN';\n  stressNote = (stressNote || '') +\n    ` Net liquidity drained $${Math.abs(weekChange)}B this week — speed signal.`;\n}\n\nif (components && components.tga_bn > 700) {\n  relief = `TGA elevated at $${components.tga_bn}B — potential liquidity injection if Treasury runs it down`;\n}\n\nif (components && components.rrp_bn < 10 && components.reserves_change < -100) {\n  signal = signal + ' | NO BUFFER';\n  stressNote = (stressNote || '') +\n    ' RRP near zero AND reserves falling — no remaining liquidity buffer.';\n}\n\nreturn [{\n  json: {\n    ...data,\n    signal,\n    stressNote,\n    relief\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        720,
        10528
      ],
      "id": "5523bc43-c465-4ff2-8c50-6779668d48a5",
      "name": "liquidity stress"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=WEI&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        10976
      ],
      "id": "531165a4-f86b-4ef6-a61e-867e21f5a14c",
      "name": "WEI",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('wei', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        10976
      ],
      "id": "3f02eb68-1f1d-478e-ba40-4ad2b5745fb8",
      "name": "wei1"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\n\nconst current = data.current;\nconst weekAgo = data.weekAgo;\nconst avg5y = parseFloat(data.avg5y);\n\nlet weekChange = null;\nlet direction = null;\nif (weekAgo !== null) {\n  weekChange = parseFloat((current - weekAgo).toFixed(3));\n  direction = weekChange > 0 ? 'RISING' : 'FALLING';\n}\n\nlet signal = 'NORMAL';\nlet stressNote = null;\n\nif (current > 50) {\n  signal = 'HIGH STRESS — banks unable to fund privately';\n  stressNote = `Repo at $${current.toFixed(3)}B. Banks tapping Fed backstop heavily. Funding stress confirmed.`;\n} else if (current > 10) {\n  signal = 'ELEVATED — repo usage above normal';\n  stressNote = `Repo at $${current.toFixed(3)}B. Historically unusual outside quarter-end.`;\n} else if (current > 1) {\n  signal = 'WATCH — minor repo activity';\n  stressNote = `Repo at $${current.toFixed(3)}B. Above 5x historical average — worth monitoring.`;\n} else {\n  signal = 'NORMAL — banks funding privately';\n}\n\nif (weekChange !== null && weekChange > 1 && direction === 'RISING') {\n  signal = signal + ' | RISING';\n  stressNote = (stressNote || '') +\n    ` Rose $${weekChange.toFixed(3)}B this week.`;\n}\n\nreturn [{\n  json: {\n    ...data,\n    weekChange,\n    direction,\n    signal,\n    stressNote\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        448,
        10832
      ],
      "id": "cef6431d-4ec5-48d6-a740-a0584f554712",
      "name": "repo stress"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst current = data.current;\nconst weekAgo = data.weekAgo;\nconst avg5y = parseFloat(data.avg5y);\n\nlet weekChange = null;\nlet direction = null;\nif (weekAgo !== null) {\n  weekChange = parseFloat((current - weekAgo).toFixed(2));\n  direction = weekChange > 0 ? 'IMPROVING' : 'DETERIORATING';\n}\n\nconst avg = parseFloat(data.avg5y); // confirmed 2.625\n\nlet signal = 'NORMAL GROWTH';\nlet stressNote = null;\n\nif (current < 0) {\n  signal = 'CONTRACTION — recession likely underway';\n  stressNote = `WEI at ${current}% — GDP contracting. Recession confirmed.`;\n} else if (current < avg * 0.5) {\n  // Below 50% of your historical average = ~1.31%\n  signal = 'NEAR STALL — growth critically weak';\n  stressNote = `WEI at ${current}% — well below historical average of ${avg}%. Stall speed risk.`;\n} else if (current < avg * 0.75) {\n  // Below 75% of average = ~1.97%\n  signal = 'BELOW TREND — growth slowing materially';\n  stressNote = `WEI at ${current}% — below historical trend. Monitor for further deterioration.`;\n} else if (current < avg) {\n  // Below average but above 75%\n  signal = 'SLIGHTLY BELOW TREND';\n  stressNote = null;\n} else if (current <= avg * 1.3) {\n  // Within 30% above average = up to ~3.41%\n  signal = 'ON TREND — healthy growth';\n} else {\n  // Above 130% of average = above ~3.41%\n  signal = 'ABOVE TREND — strong growth';\n}\n\nconst yearAgo = data.yearAgo;\nlet trendSignal = null;\n\nif (yearAgo) {\n  const yoyChange = parseFloat((current - yearAgo).toFixed(2));\n  if (yoyChange < -3.0) {\n    trendSignal = `SHARP DECELERATION: WEI fell ${Math.abs(yoyChange)}pp year-over-year from ${yearAgo}% to ${current}%`;\n  } else if (yoyChange < -1.5) {\n    trendSignal = `MODERATE DECELERATION: WEI fell ${Math.abs(yoyChange)}pp year-over-year`;\n  } else if (yoyChange > 1.5) {\n    trendSignal = `ACCELERATING: WEI rose ${yoyChange}pp year-over-year`;\n  }\n}\n\n// Speed of deterioration matters\nif (weekChange !== null && weekChange < -0.5) {\n  signal = signal + ' | FAST DETERIORATING';\n  stressNote = (stressNote || '') +\n    ` WEI fell ${Math.abs(weekChange).toFixed(2)}pp this week — rapid deceleration.`;\n}\n\nreturn [{\n  json: {\n    ...data,\n    weekChange,\n    direction,\n    signal,\n    stressNote,\n    implied_gdp_growth: `${current}% annualized`\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        432,
        10976
      ],
      "id": "cdcf8165-8e8c-4017-a29a-ef40c3cc76df",
      "name": "WEI stress"
    },
    {
      "parameters": {
        "jsCode": "const vix = $('VIX3').first().json;\nconst vix3m = $('VIX3M1').first().json;\n\nconst current = parseFloat((vix.current / vix3m.current).toFixed(3));\nconst weekAgo = vix.weekAgo && vix3m.weekAgo\n  ? parseFloat((parseFloat(vix.weekAgo) / parseFloat(vix3m.weekAgo)).toFixed(3))\n  : null;\nconst monthAgo = vix.monthAgo && vix3m.monthAgo\n  ? parseFloat((parseFloat(vix.monthAgo) / parseFloat(vix3m.monthAgo)).toFixed(3))\n  : null;\n\nlet weekChange = null;\nlet direction = null;\nif (weekAgo !== null) {\n  weekChange = parseFloat((current - weekAgo).toFixed(3));\n  direction = weekChange > 0\n    ? 'MOVING TO BACKWARDATION'\n    : 'MOVING TO CONTANGO';\n}\n\nlet regime = 'CONTANGO';\nlet signal = 'NORMAL';\nlet stressNote = null;\n\nif (current > 1.10) {\n  regime = 'SEVERE BACKWARDATION';\n  signal = 'SEVERE STRESS';\n  stressNote = `VIX/VIX3M at ${current} — rare extreme. Historical crisis territory.`;\n} else if (current > 1.05) {\n  regime = 'BACKWARDATION';\n  signal = 'HIGH STRESS';\n  stressNote = `VIX/VIX3M at ${current} — significant backwardation. 2026 stress peaks were 1.061-1.070.`;\n} else if (current > 1.0) {\n  regime = 'BACKWARDATION';\n  signal = 'ELEVATED — backwardation active';\n  stressNote = `VIX/VIX3M at ${current} — in backwardation. Occurs 7.7% of days. Duration matters more than level.`;\n} else if (current < 0.80) {\n  regime = 'EXTREME CONTANGO';\n  signal = 'EXTREME COMPLACENCY';\n  stressNote = `VIX/VIX3M at ${current} — below observed floor. Near-term fear historically suppressed.`;\n} else if (current < 0.85) {\n  regime = 'DEEP CONTANGO';\n  signal = 'COMPLACENCY — deep contango';\n  stressNote = `VIX/VIX3M at ${current} — VIX well below VIX3M. Market pricing acute calm.`;\n} else if (current < 0.90) {\n  regime = 'CONTANGO';\n  signal = 'NORMAL — mild contango';\n} else {\n  regime = 'CONTANGO';\n  signal = 'NORMAL';\n}\n\n// Speed signal — rapid move toward backwardation\nif (weekChange !== null && weekChange > 0.10) {\n  stressNote = (stressNote || '') +\n    ` FAST MOVE: ratio rose ${weekChange} this week — rapid stress building.`;\n}\n\n// Divergence signal — VIX and VIX3M moving at different speeds\nconst vixWeekChange = vix.weekAgo\n  ? parseFloat(((vix.current - parseFloat(vix.weekAgo)) / parseFloat(vix.weekAgo) * 100).toFixed(1))\n  : null;\nconst vix3mWeekChange = vix3m.weekAgo\n  ? parseFloat(((vix3m.current - parseFloat(vix3m.weekAgo)) / parseFloat(vix3m.weekAgo) * 100).toFixed(1))\n  : null;\n\nlet divergenceNote = null;\nif (vixWeekChange !== null && vix3mWeekChange !== null) {\n  const divergence = Math.abs(vixWeekChange - vix3mWeekChange);\n  if (divergence > 5) {\n    divergenceNote = `VIX moved ${vixWeekChange}% vs VIX3M ${vix3mWeekChange}% this week — significant divergence in near vs medium-term fear.`;\n  }\n}\n\nreturn [{\n  json: {\n    label: 'VIX Term Structure',\n    ratio: current,\n    ratio_weekAgo: weekAgo,\n    ratio_monthAgo: monthAgo,\n    weekChange,\n    direction,\n    regime,\n    signal,\n    stressNote,\n    divergenceNote\n  }\n}];\n"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        544,
        7376
      ],
      "id": "1d97b06d-7a6e-4062-9d17-719d7e0f0dd3",
      "name": "VIX term structure stress"
    },
    {
      "parameters": {
        "url": "https://cdn.cboe.com/api/global/us_indices/daily_prices/VIX3M_History.csv",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        7456
      ],
      "id": "b8dc141a-68db-400f-b702-89f6b67e2c3c",
      "name": "VIX3M",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const csvText = $input.first().json.data || $input.first().json.body || '';\n\n// Parse CSV\nconst lines = csvText.trim().split('\\n');\n// Skip header row\nconst dataRows = lines.slice(1);\n\n// Parse each row\nconst observations = dataRows\n  .map(line => {\n    const cols = line.split(',');\n    return {\n      date: cols[0]?.trim(),\n      value: cols[4]?.trim() // CLOSE column\n    };\n  })\n  .filter(row => row.date && row.value && row.value !== '.')\n  .reverse(); // newest first to match FRED format\n\n// Now apply your calcStats function\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[259] !== undefined ? vals[259] : null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats('VIX3M', observations);\n\nreturn [{ json: result }];\n    "
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        256,
        7456
      ],
      "id": "0b11a61b-dce3-4b32-b56b-4894fb4f8815",
      "name": "VIX3M1"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        480,
        8272
      ],
      "id": "ac789978-df9b-4450-a5e2-21860bd6c484",
      "name": "Merge11"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=BAMLH0A0HYM2&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        8752
      ],
      "id": "7d593278-1115-4b62-933f-961f3a46bbbf",
      "name": "HY Credit Spread1",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=BAMLC0A0CM&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        8880
      ],
      "id": "e05c1e7b-3055-4cfe-b01b-525782bb13c6",
      "name": "IG Credit Spread1",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        432,
        9104
      ],
      "id": "28a2c7ad-0d48-4a2b-976d-c1319b2fba9c",
      "name": "Merge14"
    },
    {
      "parameters": {
        "jsCode": "// SOFR-IORB SPREAD\nconst sofr = $('IORB1').first().json;\nconst iorb = $('Code for units30').first().json;\n\nconst current = parseFloat((sofr.current - iorb.current).toFixed(4));\nconst weekAgo = sofr.weekAgo && iorb.weekAgo ? parseFloat((sofr.weekAgo - iorb.weekAgo).toFixed(4)) : null;\nconst monthAgo = sofr.monthAgo && iorb.monthAgo ? parseFloat((sofr.monthAgo - iorb.monthAgo).toFixed(4)) : null;\nconst yearAgo = sofr.yearAgo && iorb.yearAgo ? parseFloat((sofr.yearAgo - iorb.yearAgo).toFixed(4)) : null;\nconst avg5y = parseFloat((parseFloat(sofr.avg5y) - parseFloat(iorb.avg5y)).toFixed(4));\n\nlet weekChange = null;\nlet direction = null;\nif (weekAgo !== null) {\n  weekChange = parseFloat((current - weekAgo).toFixed(4));\n  direction = weekChange > 0 ? 'RISING' : 'FALLING';\n}\n\nconst devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1) + '%';\n\n// SOFR-IORB interpretation is inverted vs credit spreads:\n// Negative = SOFR below IORB = excess reserves = loose\n// Near zero = reserves getting scarce\n// Positive = SOFR above IORB = reserve scarcity = stress\nlet signal = 'NORMAL';\nif (current > 0.05) signal = 'STRESS — reserves scarce';\nelse if (current > 0.02) signal = 'WATCH — tightening';\nelse if (current < -0.10) signal = 'LOOSE — excess reserves';\n\nreturn [{\n  json: {\n    label: 'SOFR-IOBR Spread',\n    current,\n    weekAgo,\n    monthAgo,\n    yearAgo,\n    avg5y,\n    devFromAvg,\n    weekChange,\n    direction,\n    signal\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        592,
        9104
      ],
      "id": "cb340026-c8af-446b-9e52-40011efaae2b",
      "name": "Code in JavaScript34"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        432,
        8816
      ],
      "id": "3d3d80ac-ee87-4797-a2ad-77c8753cfd16",
      "name": "Merge15"
    },
    {
      "parameters": {
        "jsCode": "const cccStats = $('CCC spread stress').first().json;\nconst bbStats = $('BB spread stress').first().json;\nconst hyIgStats = $('HY IG Spread').first().json;\nconst baaAaaStats = $('AAA-BAA spread sress').first().json;\n\nconst cccUp = cccStats.signal === 'ELEVATED' || cccStats.signal === 'HIGH STRESS' || cccStats.signal === 'CRISIS';\nconst bbUp = bbStats.signal === 'ELEVATED' || bbStats.signal === 'HIGH STRESS';\nconst hyIgUp = hyIgStats.signal === 'ELEVATED' || hyIgStats.signal === 'HIGH STRESS';\nconst baaAaaUp = baaAaaStats.signal === 'ELEVATED' || baaAaaStats.signal === 'HIGH STRESS';\n\nconst allTight = \n  cccStats.signal === 'TIGHT' && \n  bbStats.signal === 'TIGHT' && \n  hyIgStats.signal === 'TIGHT' && \n  baaAaaStats.signal === 'TIGHT';\n\nlet scenario;\nlet conviction;\nlet implication;\n\nif (allTight) {\n  scenario = 'COMPLACENCY';\n  conviction = 'HIGH';\n  implication = 'Peak risk appetite. Greed signal. Asymmetric downside risk building.';\n\n} else if (!cccUp && !bbUp && !hyIgUp && !baaAaaUp) {\n  scenario = 'NO STRESS';\n  conviction = 'HIGH';\n  implication = 'All spreads normal. No credit stress signal.';\n\n} else if (cccUp && bbUp && hyIgUp && baaAaaUp) {\n  scenario = 'FULL CASCADE — SYSTEMIC';\n  conviction = 'HIGH';\n  implication = 'All four stress signals active. Recession underway or imminent. Systemic credit event in progress.';\n\n} else if (cccUp && bbUp && hyIgUp && !baaAaaUp) {\n  scenario = 'LATE STAGE CASCADE';\n  conviction = 'HIGH';\n  implication = 'HY fully stressed, IG beginning to crack. One step from systemic. Recession risk very high.';\n\n} else if (cccUp && bbUp && !hyIgUp && !baaAaaUp) {\n  scenario = 'EARLY CYCLE DETERIORATION';\n  conviction = 'MEDIUM';\n  implication = 'Classic normal deterioration. Stress confined to weakest borrowers. Economy slowing. Earliest warning.';\n\n} else if (!cccUp && !bbUp && hyIgUp && baaAaaUp) {\n  scenario = 'RATE-DRIVEN STRESS — NOT DEFAULT RISK';\n  conviction = 'HIGH';\n  implication = 'IG widening without HY leading. Duration/rates story not credit story. Do not interpret as recession signal.';\n\n} else if (cccUp && !bbUp && !hyIgUp && !baaAaaUp) {\n  scenario = 'SECTOR-SPECIFIC DISTRESS';\n  conviction = 'LOW';\n  implication = 'CCC stress not spreading to BB. Likely concentrated in one sector. Monitor for BB confirmation before acting.';\n\n} else if (!cccUp && !bbUp && hyIgUp && !baaAaaUp) {\n  scenario = 'MILD IG STRESS';\n  conviction = 'LOW';\n  implication = 'IG-specific stress only. Could be issuance pressure or rate sensitivity. Low conviction macro signal.';\n\n} else if (cccUp && !bbUp && hyIgUp && !baaAaaUp) {\n  scenario = 'ANOMALOUS — DUAL ENDS MOVING';\n  conviction = 'MEDIUM';\n  implication = 'Weakest and IG stressed but mid-quality BB holding. Structurally unusual. Investigate cause before acting.';\n\n} else if (cccUp && bbUp && !hyIgUp && baaAaaUp) {\n  scenario = 'DUAL-ORIGIN STRESS';\n  conviction = 'MEDIUM';\n  implication = 'HY cascade starting AND IG quality discrimination simultaneously. Two different stresses from different causes. Elevated caution.';\n\n} else {\n  scenario = 'MIXED SIGNALS';\n  conviction = 'LOW';\n  implication = 'Partial stress pattern. Does not fit standard scenario. Monitor direction of travel.';\n}\n\nreturn [{\n  json: {\n    ccc_signal: cccStats.signal,\n    bb_signal: bbStats.signal,\n    hy_ig_signal: hyIgStats.signal,\n    baa_aaa_signal: baaAaaStats.signal,\n    hy_spread: hyIgStats.hy_spread,\n    ig_spread: hyIgStats.ig_spread,\n    scenario,\n    conviction,\n    implication,\n    components: {\n      ccc: cccStats,\n      bb: bbStats,\n      hy_ig: hyIgStats,\n      baa_aaa: baaAaaStats\n    }\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        976,
        8496
      ],
      "id": "db74b46e-ce5d-4363-89ca-4dc08f7e3857",
      "name": "Code in JavaScript35"
    },
    {
      "parameters": {
        "numberInputs": 4
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        816,
        8464
      ],
      "id": "f55e6877-bd4c-4217-a205-0ecab673d64e",
      "name": "Merge16"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        464,
        9568
      ],
      "id": "1ae9f3b2-3c16-488c-b1ec-e623776086d8",
      "name": "Merge17"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        448,
        9984
      ],
      "id": "91f1a683-16e4-4de1-b676-97d8a0b17d1c",
      "name": "Merge18"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        720,
        9840
      ],
      "id": "02a5e08e-3d19-4af6-b97b-63662c16b22c",
      "name": "Merge19"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=WRBWFRBL&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        10544
      ],
      "id": "dfd78abf-e6ff-47ce-87ad-9685687c9358",
      "name": "bank reserves2",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "numberInputs": 3
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        448,
        10512
      ],
      "id": "dadb921e-423d-4cfb-b6d9-b7e723c092a6",
      "name": "Merge20"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        400,
        7376
      ],
      "id": "ce34789c-522a-4747-9a15-91a9073be2a3",
      "name": "Merge21"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=VIXCLS&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=1300&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        112,
        7328
      ],
      "id": "63c56701-c715-456e-9f3b-eb1945516b3b",
      "name": "VIX2",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] || null;\n  var monthAgo = vals[21] || null;\n  var yearAgo = vals[259] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('vix', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        240,
        7328
      ],
      "id": "562bef70-7ff2-46fa-8235-8e6416d8428b",
      "name": "VIX3"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=IRLTLT01ITM156N&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        13520
      ],
      "id": "12c2b8ce-0cc4-43f5-82e6-6877f89c5c56",
      "name": "Italy 10Y",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst observations = data.observations || [];\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  // Monthly data — sort order is desc (newest first from FRED)\n  var current = vals[0];\n  var monthAgo = vals[1] !== undefined ? vals[1] : null;\n  var yearAgo = vals[12] !== undefined ? vals[12] : null;\n  var avg5y = vals.slice(0, 60).reduce(function(a, b) {\n    return a + b;\n  }, 0) / Math.min(vals.length, 60);\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats('italy10y', observations);\n\nif (!result) {\n  return [{ json: { error: 'No valid observations', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        13520
      ],
      "id": "5f352978-a3a8-489d-a4a9-b8333c6b796f",
      "name": "Italy 10Y1"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=IRLTLT01DEM156N&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=jsonhttps://api.stlouisfed.org/fred/series/observations?series_id=IRLTLT01DEM156N&api_key=2326ff13334e0e905bc00b6d3da639f4&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        13680
      ],
      "id": "c0aac1e7-1c01-462a-8424-2cad6f081c04",
      "name": "Germany 10Y",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst observations = data.observations || [];\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  // Monthly data — sort order is desc (newest first from FRED)\n  var current = vals[0];\n  var monthAgo = vals[1] !== undefined ? vals[1] : null;\n  var yearAgo = vals[12] !== undefined ? vals[12] : null;\n  var avg5y = vals.slice(0, 60).reduce(function(a, b) {\n    return a + b;\n  }, 0) / Math.min(vals.length, 60);\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats('germany10y', observations);\n\nif (!result) {\n  return [{ json: { error: 'No valid observations', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        256,
        13680
      ],
      "id": "fd9fbdee-8bd5-4a57-8add-559f263f29ff",
      "name": "Germany 10Y1"
    },
    {
      "parameters": {
        "jsCode": "const italyData = $('Italy 10Y1').first().json;\nconst germanyData = $('Germany 10Y1').first().json;\n\nconst current = parseFloat(((italyData.current - germanyData.current) * 100).toFixed(1));\nconst monthAgo = italyData.monthAgo && germanyData.monthAgo\n  ? parseFloat(((parseFloat(italyData.monthAgo) - parseFloat(germanyData.monthAgo)) * 100).toFixed(1))\n  : null;\nconst yearAgo = italyData.yearAgo && germanyData.yearAgo\n  ? parseFloat(((parseFloat(italyData.yearAgo) - parseFloat(germanyData.yearAgo)) * 100).toFixed(1))\n  : null;\nconst avg5y = parseFloat(((parseFloat(italyData.avg5y) - parseFloat(germanyData.avg5y)) * 100).toFixed(1));\n\nlet monthChange = null;\nlet direction = null;\nif (monthAgo !== null) {\n  monthChange = parseFloat((current - monthAgo).toFixed(1));\n  direction = monthChange > 0 ? 'WIDENING' : 'TIGHTENING';\n}\n\nconst devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1) + '%';\n\n// Thresholds grounded in:\n// Your avg5y: ~143bp\n// Current: ~81bp — 44% below average = historically tight\n// March 2026 confirmed stress peak: ~100bp\n// 2022 confirmed stress episode: ~250bp\n// 2018 fiscal crisis: ~340bp\n// 2011-12 existential crisis: 500bp+\n\nlet signal = 'NORMAL';\nlet stressNote = null;\n\nif (current > 400) {\n  signal = 'SYSTEMIC — eurozone fragmentation risk';\n  stressNote = `BTP-Bund at ${current}bp. 2011-12 crisis territory. ECB intervention likely required.`;\n} else if (current > 250) {\n  signal = 'HIGH STRESS — Italian fiscal crisis';\n  stressNote = `BTP-Bund at ${current}bp. 2022 stress level. ECB TPI backstop may activate.`;\n} else if (current > avg5y * 1.3) {\n  // 30% above 5Y average = ~186bp\n  signal = 'ELEVATED — above historical norm';\n  stressNote = `BTP-Bund at ${current}bp — 30% above 5Y average of ${avg5y}bp.`;\n} else if (current > avg5y) {\n  // Above average but not extreme\n  signal = 'WATCH — above 5Y average';\n  stressNote = `BTP-Bund at ${current}bp — above 5Y average of ${avg5y}bp.`;\n} else if (current < avg5y * 0.7) {\n  // 30% below average = ~100bp — historically tight\n  signal = 'TIGHT — complacency risk';\n  stressNote = `BTP-Bund at ${current}bp — well below 5Y average of ${avg5y}bp. Fragmentation risk underpriced.`;\n} else {\n  signal = 'NORMAL';\n}\n\n// Speed signal\nif (monthChange !== null && monthChange > 30) {\n  signal = signal + ' | FAST WIDENING';\n  stressNote = (stressNote || '') +\n    ` Spread widened ${monthChange}bp this month — speed signal active.`;\n}\n\nreturn [{\n  json: {\n    label: 'BTP-Bund Spread',\n    current_bp: current,\n    monthAgo_bp: monthAgo,\n    yearAgo_bp: yearAgo,\n    avg5y_bp: avg5y,\n    devFromAvg,\n    monthChange_bp: monthChange,\n    direction,\n    signal,\n    stressNote,\n    italy_yield: italyData.current,\n    germany_yield: germanyData.current\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        560,
        13600
      ],
      "id": "d6508d17-2dd4-48b9-a8f4-b69332c54130",
      "name": "BDP-Bund spread"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/XLY?interval=1d&range=5y",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        208,
        16592
      ],
      "id": "cec7b165-6b19-413e-a0fd-d09adfa1f782",
      "name": "XLY",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst quotes = data.chart?.result?.[0];\n\nif (!quotes) {\n  return [{ json: { error: 'No data returned from Yahoo Finance' } }];\n}\n\nconst timestamps = quotes.timestamp;\nconst closes = quotes.indicators?.quote?.[0]?.close;\nconst ticker = quotes.meta?.symbol;\n\nif (!timestamps || !closes) {\n  return [{ json: { error: 'Missing timestamps or closes', ticker } }];\n}\n\n// Build observations array — newest first\nconst observations = timestamps\n  .map((ts, i) => ({\n    date: new Date(ts * 1000).toISOString().split('T')[0],\n    value: closes[i] !== null && closes[i] !== undefined ? closes[i].toString() : '.'\n  }))\n  .reverse();\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[252] !== undefined ? vals[252] : null;\n\n  var avg5y = vals.reduce(function(a, b) { return a + b; }, 0) / vals.length;\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(4),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats(ticker, observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        336,
        16592
      ],
      "id": "458e3701-b12e-4203-a28e-7c0d5c46818f",
      "name": "XLY1"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/XLP?interval=1d&range=5y",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        208,
        16736
      ],
      "id": "f0fb7240-4892-41aa-b1fe-ce9e7dae4c33",
      "name": "XLP",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/XLF?interval=1d&range=5y",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        208,
        16880
      ],
      "id": "26fca4cf-cdf0-401f-8bce-f7f5e65eb2a7",
      "name": "XLF",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/XLU?interval=1d&range=5y",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        208,
        17040
      ],
      "id": "48796d15-e7fa-4194-98a4-b5488dfc82f8",
      "name": "XLU",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/XLE?interval=1d&range=5y",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        208,
        17184
      ],
      "id": "8e2c0a1b-7e48-4d53-86ec-defc47aa8a78",
      "name": "XLE",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/XLK?interval=1d&range=5y",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        208,
        17328
      ],
      "id": "96c12221-1e9f-416b-9e2b-8bd6127e0dbe",
      "name": "XLK",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/XLV?interval=1d&range=5y",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        208,
        17456
      ],
      "id": "bf9fe020-c399-4a45-8485-79414a2b53f4",
      "name": "XLV",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/SPY?interval=1d&range=5y",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        208,
        17616
      ],
      "id": "1b5b3107-6cad-4419-aed2-f75e4745333b",
      "name": "SPY",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/IWM?interval=1d&range=5y",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        208,
        17760
      ],
      "id": "9d3b5e37-aa45-408e-9ccf-957114f35e95",
      "name": "IWM",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/IVW?interval=1d&range=5y",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        208,
        17904
      ],
      "id": "44520048-3373-409e-b7d8-22ee13dfec4a",
      "name": "IVW",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/IVE?interval=1d&range=5y",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        208,
        18048
      ],
      "id": "96c4d665-3e50-4cfb-99f8-b63825a3000c",
      "name": "IVE",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst quotes = data.chart?.result?.[0];\n\nif (!quotes) {\n  return [{ json: { error: 'No data returned from Yahoo Finance' } }];\n}\n\nconst timestamps = quotes.timestamp;\nconst closes = quotes.indicators?.quote?.[0]?.close;\nconst ticker = quotes.meta?.symbol;\n\nif (!timestamps || !closes) {\n  return [{ json: { error: 'Missing timestamps or closes', ticker } }];\n}\n\n// Build observations array — newest first\nconst observations = timestamps\n  .map((ts, i) => ({\n    date: new Date(ts * 1000).toISOString().split('T')[0],\n    value: closes[i] !== null && closes[i] !== undefined ? closes[i].toString() : '.'\n  }))\n  .reverse();\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[252] !== undefined ? vals[252] : null;\n\n  var avg5y = vals.reduce(function(a, b) { return a + b; }, 0) / vals.length;\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(4),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats(ticker, observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        336,
        16736
      ],
      "id": "ccbef786-7063-4232-af99-1463ccc4f445",
      "name": "XLP1"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst quotes = data.chart?.result?.[0];\n\nif (!quotes) {\n  return [{ json: { error: 'No data returned from Yahoo Finance' } }];\n}\n\nconst timestamps = quotes.timestamp;\nconst closes = quotes.indicators?.quote?.[0]?.close;\nconst ticker = quotes.meta?.symbol;\n\nif (!timestamps || !closes) {\n  return [{ json: { error: 'Missing timestamps or closes', ticker } }];\n}\n\n// Build observations array — newest first\nconst observations = timestamps\n  .map((ts, i) => ({\n    date: new Date(ts * 1000).toISOString().split('T')[0],\n    value: closes[i] !== null && closes[i] !== undefined ? closes[i].toString() : '.'\n  }))\n  .reverse();\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[252] !== undefined ? vals[252] : null;\n\n  var avg5y = vals.reduce(function(a, b) { return a + b; }, 0) / vals.length;\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(4),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats(ticker, observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        336,
        16880
      ],
      "id": "7245ab17-c692-4ebf-bc96-bcee5211acc2",
      "name": "XLF1"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst quotes = data.chart?.result?.[0];\n\nif (!quotes) {\n  return [{ json: { error: 'No data returned from Yahoo Finance' } }];\n}\n\nconst timestamps = quotes.timestamp;\nconst closes = quotes.indicators?.quote?.[0]?.close;\nconst ticker = quotes.meta?.symbol;\n\nif (!timestamps || !closes) {\n  return [{ json: { error: 'Missing timestamps or closes', ticker } }];\n}\n\n// Build observations array — newest first\nconst observations = timestamps\n  .map((ts, i) => ({\n    date: new Date(ts * 1000).toISOString().split('T')[0],\n    value: closes[i] !== null && closes[i] !== undefined ? closes[i].toString() : '.'\n  }))\n  .reverse();\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[252] !== undefined ? vals[252] : null;\n\n  var avg5y = vals.reduce(function(a, b) { return a + b; }, 0) / vals.length;\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(4),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats(ticker, observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        336,
        17040
      ],
      "id": "ef46145d-2e37-49a4-b062-4ad2fcbf20af",
      "name": "XLU1"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst quotes = data.chart?.result?.[0];\n\nif (!quotes) {\n  return [{ json: { error: 'No data returned from Yahoo Finance' } }];\n}\n\nconst timestamps = quotes.timestamp;\nconst closes = quotes.indicators?.quote?.[0]?.close;\nconst ticker = quotes.meta?.symbol;\n\nif (!timestamps || !closes) {\n  return [{ json: { error: 'Missing timestamps or closes', ticker } }];\n}\n\n// Build observations array — newest first\nconst observations = timestamps\n  .map((ts, i) => ({\n    date: new Date(ts * 1000).toISOString().split('T')[0],\n    value: closes[i] !== null && closes[i] !== undefined ? closes[i].toString() : '.'\n  }))\n  .reverse();\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[252] !== undefined ? vals[252] : null;\n\n  var avg5y = vals.reduce(function(a, b) { return a + b; }, 0) / vals.length;\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(4),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats(ticker, observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        336,
        17184
      ],
      "id": "737f4477-cb1f-435c-a807-8cfbfdd64afb",
      "name": "XLE1"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst quotes = data.chart?.result?.[0];\n\nif (!quotes) {\n  return [{ json: { error: 'No data returned from Yahoo Finance' } }];\n}\n\nconst timestamps = quotes.timestamp;\nconst closes = quotes.indicators?.quote?.[0]?.close;\nconst ticker = quotes.meta?.symbol;\n\nif (!timestamps || !closes) {\n  return [{ json: { error: 'Missing timestamps or closes', ticker } }];\n}\n\n// Build observations array — newest first\nconst observations = timestamps\n  .map((ts, i) => ({\n    date: new Date(ts * 1000).toISOString().split('T')[0],\n    value: closes[i] !== null && closes[i] !== undefined ? closes[i].toString() : '.'\n  }))\n  .reverse();\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[252] !== undefined ? vals[252] : null;\n\n  var avg5y = vals.reduce(function(a, b) { return a + b; }, 0) / vals.length;\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(4),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats(ticker, observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        336,
        17328
      ],
      "id": "6d0232d5-229d-411b-8a7b-44dc14a9fa7c",
      "name": "XLK1"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst quotes = data.chart?.result?.[0];\n\nif (!quotes) {\n  return [{ json: { error: 'No data returned from Yahoo Finance' } }];\n}\n\nconst timestamps = quotes.timestamp;\nconst closes = quotes.indicators?.quote?.[0]?.close;\nconst ticker = quotes.meta?.symbol;\n\nif (!timestamps || !closes) {\n  return [{ json: { error: 'Missing timestamps or closes', ticker } }];\n}\n\n// Build observations array — newest first\nconst observations = timestamps\n  .map((ts, i) => ({\n    date: new Date(ts * 1000).toISOString().split('T')[0],\n    value: closes[i] !== null && closes[i] !== undefined ? closes[i].toString() : '.'\n  }))\n  .reverse();\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[252] !== undefined ? vals[252] : null;\n\n  var avg5y = vals.reduce(function(a, b) { return a + b; }, 0) / vals.length;\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(4),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats(ticker, observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        336,
        17456
      ],
      "id": "005e56ab-8781-40c9-97dd-3164b2f1c756",
      "name": "XLV1"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst quotes = data.chart?.result?.[0];\n\nif (!quotes) {\n  return [{ json: { error: 'No data returned from Yahoo Finance' } }];\n}\n\nconst timestamps = quotes.timestamp;\nconst closes = quotes.indicators?.quote?.[0]?.close;\nconst ticker = quotes.meta?.symbol;\n\nif (!timestamps || !closes) {\n  return [{ json: { error: 'Missing timestamps or closes', ticker } }];\n}\n\n// Build observations array — newest first\nconst observations = timestamps\n  .map((ts, i) => ({\n    date: new Date(ts * 1000).toISOString().split('T')[0],\n    value: closes[i] !== null && closes[i] !== undefined ? closes[i].toString() : '.'\n  }))\n  .reverse();\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[252] !== undefined ? vals[252] : null;\n\n  var avg5y = vals.reduce(function(a, b) { return a + b; }, 0) / vals.length;\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(4),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats(ticker, observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        336,
        17616
      ],
      "id": "be7dd87e-b050-4250-8d8d-b4a2ef04ba35",
      "name": "SPY1"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst quotes = data.chart?.result?.[0];\n\nif (!quotes) {\n  return [{ json: { error: 'No data returned from Yahoo Finance' } }];\n}\n\nconst timestamps = quotes.timestamp;\nconst closes = quotes.indicators?.quote?.[0]?.close;\nconst ticker = quotes.meta?.symbol;\n\nif (!timestamps || !closes) {\n  return [{ json: { error: 'Missing timestamps or closes', ticker } }];\n}\n\n// Build observations array — newest first\nconst observations = timestamps\n  .map((ts, i) => ({\n    date: new Date(ts * 1000).toISOString().split('T')[0],\n    value: closes[i] !== null && closes[i] !== undefined ? closes[i].toString() : '.'\n  }))\n  .reverse();\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[252] !== undefined ? vals[252] : null;\n\n  var avg5y = vals.reduce(function(a, b) { return a + b; }, 0) / vals.length;\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(4),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats(ticker, observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        336,
        17760
      ],
      "id": "e00f1cc3-e4bf-439a-bf89-8b7f03395863",
      "name": "IWM1"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst quotes = data.chart?.result?.[0];\n\nif (!quotes) {\n  return [{ json: { error: 'No data returned from Yahoo Finance' } }];\n}\n\nconst timestamps = quotes.timestamp;\nconst closes = quotes.indicators?.quote?.[0]?.close;\nconst ticker = quotes.meta?.symbol;\n\nif (!timestamps || !closes) {\n  return [{ json: { error: 'Missing timestamps or closes', ticker } }];\n}\n\n// Build observations array — newest first\nconst observations = timestamps\n  .map((ts, i) => ({\n    date: new Date(ts * 1000).toISOString().split('T')[0],\n    value: closes[i] !== null && closes[i] !== undefined ? closes[i].toString() : '.'\n  }))\n  .reverse();\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[252] !== undefined ? vals[252] : null;\n\n  var avg5y = vals.reduce(function(a, b) { return a + b; }, 0) / vals.length;\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(4),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats(ticker, observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        336,
        17904
      ],
      "id": "ccefc46c-6602-4408-a9ca-37f3cc0d4d96",
      "name": "IVW1"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst quotes = data.chart?.result?.[0];\n\nif (!quotes) {\n  return [{ json: { error: 'No data returned from Yahoo Finance' } }];\n}\n\nconst timestamps = quotes.timestamp;\nconst closes = quotes.indicators?.quote?.[0]?.close;\nconst ticker = quotes.meta?.symbol;\n\nif (!timestamps || !closes) {\n  return [{ json: { error: 'Missing timestamps or closes', ticker } }];\n}\n\n// Build observations array — newest first\nconst observations = timestamps\n  .map((ts, i) => ({\n    date: new Date(ts * 1000).toISOString().split('T')[0],\n    value: closes[i] !== null && closes[i] !== undefined ? closes[i].toString() : '.'\n  }))\n  .reverse();\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var weekAgo = vals[4] !== undefined ? vals[4] : null;\n  var monthAgo = vals[21] !== undefined ? vals[21] : null;\n  var yearAgo = vals[252] !== undefined ? vals[252] : null;\n\n  var avg5y = vals.reduce(function(a, b) { return a + b; }, 0) / vals.length;\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    weekAgo: weekAgo,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(4),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats(ticker, observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null', count: observations.length } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        336,
        18048
      ],
      "id": "00ad9b54-6ee2-4059-baf2-ecc1fe0c5ed7",
      "name": "IVE1"
    },
    {
      "parameters": {
        "jsCode": "const xly = $('XLY1').first().json;\nconst xlp = $('XLP1').first().json;\nconst xlf = $('XLF1').first().json;\nconst xlu = $('XLU1').first().json;\nconst xle = $('XLE1').first().json;\nconst xlk = $('XLK1').first().json;\nconst xlv = $('XLV1').first().json;\nconst spy = $('SPY1').first().json;\nconst iwm = $('IWM1').first().json;\nconst ive = $('IVE1').first().json;\nconst ivw = $('IVW1').first().json;\n\nfunction calcRatio(a, b, label) {\n  const current = parseFloat((a.current / b.current).toFixed(4));\n  const weekAgo = a.weekAgo && b.weekAgo\n    ? parseFloat((parseFloat(a.weekAgo) / parseFloat(b.weekAgo)).toFixed(4))\n    : null;\n  const monthAgo = a.monthAgo && b.monthAgo\n    ? parseFloat((parseFloat(a.monthAgo) / parseFloat(b.monthAgo)).toFixed(4))\n    : null;\n  const yearAgo = a.yearAgo && b.yearAgo\n    ? parseFloat((parseFloat(a.yearAgo) / parseFloat(b.yearAgo)).toFixed(4))\n    : null;\n\n  const weekChange = weekAgo !== null\n    ? parseFloat(((current - weekAgo) / weekAgo * 100).toFixed(2))\n    : null;\n  const monthChange = monthAgo !== null\n    ? parseFloat(((current - monthAgo) / monthAgo * 100).toFixed(2))\n    : null;\n  const yearChange = yearAgo !== null\n    ? parseFloat(((current - yearAgo) / yearAgo * 100).toFixed(2))\n    : null;\n\n  const parts = label.split('/');\n  const numerator = parts[0];\n  const denominator = parts[1];\n\n  let direction = 'UNCHANGED';\n  if (weekChange !== null && weekChange > 0.2) {\n    direction = `${numerator} OUTPERFORMING`;\n  } else if (weekChange !== null && weekChange < -0.2) {\n    direction = `${denominator} OUTPERFORMING`;\n  }\n\n  let trend = 'NEUTRAL';\n  if (monthChange !== null && monthChange > 1) {\n    trend = `${numerator} TRENDING UP`;\n  } else if (monthChange !== null && monthChange < -1) {\n    trend = `${denominator} TRENDING UP`;\n  }\n\n  return {\n    label, current, weekAgo, monthAgo, yearAgo,\n    weekChange, monthChange, yearChange, direction, trend\n  };\n}\n\nconst discretionaryVsStaples = calcRatio(xly, xlp, 'XLY/XLP');\nconst financialsVsUtilities = calcRatio(xlf, xlu, 'XLF/XLU');\nconst energyVsMarket = calcRatio(xle, spy, 'XLE/SPY');\nconst techVsMarket = calcRatio(xlk, spy, 'XLK/SPY');\nconst healthcareVsMarket = calcRatio(xlv, spy, 'XLV/SPY');\nconst smallVsLarge = calcRatio(iwm, spy, 'IWM/SPY');\nconst valueVsGrowth = calcRatio(ive, ivw, 'IVE/IVW');\n\nlet cycleSignal = [];\nlet defenseScore = 0;\nlet cyclicalScore = 0;\n\nif (discretionaryVsStaples.weekChange > 1) {\n  cyclicalScore++;\n  cycleSignal.push('Discretionary outperforming Staples — risk appetite rising');\n} else if (discretionaryVsStaples.weekChange < -1) {\n  defenseScore++;\n  cycleSignal.push('Staples outperforming Discretionary — defensive rotation, risk appetite falling');\n}\n\nif (financialsVsUtilities.weekChange > 1) {\n  cyclicalScore++;\n  cycleSignal.push('Financials outperforming Utilities — rate-sensitive risk-on signal');\n} else if (financialsVsUtilities.weekChange < -1) {\n  defenseScore++;\n  cycleSignal.push('Utilities outperforming Financials — defensive rotation, rate-sensitive risk-off');\n}\n\nif (smallVsLarge.weekChange > 1) {\n  cyclicalScore++;\n  cycleSignal.push('Small caps outperforming large caps — credit conditions easing, risk-on');\n} else if (smallVsLarge.weekChange < -1) {\n  defenseScore++;\n  cycleSignal.push('Small caps underperforming — credit tightening signal');\n}\n\nif (valueVsGrowth.weekChange > 1) {\n  cycleSignal.push('Value outperforming Growth — late cycle / rate-driven regime');\n} else if (valueVsGrowth.weekChange < -1) {\n  cycleSignal.push('Growth outperforming Value — risk-on / rate expectations falling');\n}\n\nif (healthcareVsMarket.monthChange > 3) {\n  defenseScore++;\n  cycleSignal.push('Healthcare outperforming market — defensive rotation underway');\n} else if (healthcareVsMarket.monthChange < -3) {\n  cyclicalScore++;\n  cycleSignal.push('Healthcare underperforming market — cyclical rotation, risk-on');\n}\n\nlet cyclePosition = 'NEUTRAL';\nif (defenseScore >= 3) {\n  cyclePosition = 'DEFENSIVE — market pricing late cycle / recession risk';\n} else if (defenseScore >= 2) {\n  cyclePosition = 'MILD DEFENSIVE TILT';\n} else if (cyclicalScore >= 3) {\n  cyclePosition = 'CYCLICAL — market pricing expansion / early cycle';\n} else if (cyclicalScore >= 2) {\n  cyclePosition = 'MILD CYCLICAL TILT';\n}\n\nlet smallCapSignal = null;\nif (smallVsLarge.yearChange < -15) {\n  smallCapSignal = `IWM/SPY down ${smallVsLarge.yearChange}% YoY — significant small cap underperformance.`;\n} else if (smallVsLarge.monthChange < -5) {\n  smallCapSignal = `IWM/SPY down ${smallVsLarge.monthChange}% this month — small caps deteriorating rapidly.`;\n}\n\nreturn [{\n  json: {\n    label: 'Sector Rotation',\n    cycle_position: cyclePosition,\n    defense_score: defenseScore,\n    cyclical_score: cyclicalScore,\n    cycle_signals: cycleSignal.length > 0 ? cycleSignal : ['No dominant signal this week'],\n    small_cap_signal: smallCapSignal || 'No small cap stress signal',\n    ratios: {\n      discretionary_vs_staples: discretionaryVsStaples,\n      financials_vs_utilities: financialsVsUtilities,\n      energy_vs_market: energyVsMarket,\n      tech_vs_market: techVsMarket,\n      healthcare_vs_market: healthcareVsMarket,\n      small_vs_large: smallVsLarge,\n      value_vs_growth: valueVsGrowth\n    }\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        800,
        17552
      ],
      "id": "42f69c31-06ac-4550-a719-cdebdb0aa917",
      "name": "sector rotation"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        416,
        13600
      ],
      "id": "74b183f6-fe54-491c-8ef6-bfd8f85f919e",
      "name": "Merge22"
    },
    {
      "parameters": {
        "numberInputs": 10
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        496,
        17104
      ],
      "id": "a69ac13a-fcd9-493c-a372-67ecef123c7e",
      "name": "Merge23"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        656,
        17552
      ],
      "id": "0137f17a-1ed8-4ad2-9636-5ae2fdf37ce9",
      "name": "Merge24"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=MSACSR&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        11152
      ],
      "id": "869bfc33-4189-44c6-8132-7a156958ad78",
      "name": "Months of supply",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst observations = data.observations || [];\n\nif (observations.length === 0) {\n  return [{ json: { error: 'No observations returned' } }];\n}\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] !== undefined ? vals[1] : null;\n  var yearAgo = vals[12] !== undefined ? vals[12] : null;\n  var fiveYearsAgo = vals[60] !== undefined ? vals[60] : null;\n\n  var avg5y = vals.slice(0, 60).reduce(function(a, b) {\n    return a + b;\n  }, 0) / Math.min(vals.length, 60);\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    date: observations[0].date,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    fiveYearsAgo: fiveYearsAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats('months_supply', observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null' } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        11152
      ],
      "id": "b2429044-1d64-49e1-bf23-0e8716de82ab",
      "name": "Months of supply1"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=HOUST&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        11296
      ],
      "id": "d092e9bd-96ac-4dbc-8544-04585a9bbd45",
      "name": "Housing starts",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst observations = data.observations || [];\n\nif (observations.length === 0) {\n  return [{ json: { error: 'No observations returned' } }];\n}\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] !== undefined ? vals[1] : null;\n  var yearAgo = vals[12] !== undefined ? vals[12] : null;\n  var fiveYearsAgo = vals[60] !== undefined ? vals[60] : null;\n\n  var avg5y = vals.slice(0, 60).reduce(function(a, b) {\n    return a + b;\n  }, 0) / Math.min(vals.length, 60);\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    date: observations[0].date,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    fiveYearsAgo: fiveYearsAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats('housing_starts', observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null' } }];\n}\n\nreturn [{ json: result }];\n"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        11296
      ],
      "id": "f36da1c0-5189-4dd3-aab2-4c9df57ea5db",
      "name": "Housing starts1"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=PERMIT&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        11440
      ],
      "id": "ed9a3366-5b32-4b0d-8335-31abbdff3465",
      "name": "Building permits",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst observations = data.observations || [];\n\nif (observations.length === 0) {\n  return [{ json: { error: 'No observations returned' } }];\n}\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] !== undefined ? vals[1] : null;\n  var yearAgo = vals[12] !== undefined ? vals[12] : null;\n  var fiveYearsAgo = vals[60] !== undefined ? vals[60] : null;\n\n  var avg5y = vals.slice(0, 60).reduce(function(a, b) {\n    return a + b;\n  }, 0) / Math.min(vals.length, 60);\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    date: observations[0].date,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    fiveYearsAgo: fiveYearsAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats('permits', observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null' } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        11440
      ],
      "id": "5d1a7ba1-1cf5-4abd-8fab-a2e7f1e8f23e",
      "name": "Building permits1"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=PENLISCOUUS&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        11600
      ],
      "id": "f38f5977-da22-4f8e-b51a-09449a2a0ec3",
      "name": "Pending home sales",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst observations = data.observations || [];\n\nif (observations.length === 0) {\n  return [{ json: { error: 'No observations returned' } }];\n}\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] !== undefined ? vals[1] : null;\n  var yearAgo = vals[12] !== undefined ? vals[12] : null;\n  var fiveYearsAgo = vals[60] !== undefined ? vals[60] : null;\n\n  var avg5y = vals.slice(0, 60).reduce(function(a, b) {\n    return a + b;\n  }, 0) / Math.min(vals.length, 60);\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    date: observations[0].date,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    fiveYearsAgo: fiveYearsAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats('pending_sales', observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null' } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        11600
      ],
      "id": "27055560-40a8-47be-a153-ce8a1cc9ab3e",
      "name": "Pending home sales1"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=EXHOSLUSM495S&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        11744
      ],
      "id": "f4cd75fb-355b-40d6-8ec9-91ded22ba379",
      "name": "Existing home sales",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst observations = data.observations || [];\n\nif (observations.length === 0) {\n  return [{ json: { error: 'No observations returned' } }];\n}\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] !== undefined ? vals[1] : null;\n  var yearAgo = vals[12] !== undefined ? vals[12] : null;\n  var fiveYearsAgo = vals[60] !== undefined ? vals[60] : null;\n\n  var avg5y = vals.slice(0, 60).reduce(function(a, b) {\n    return a + b;\n  }, 0) / Math.min(vals.length, 60);\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    date: observations[0].date,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    fiveYearsAgo: fiveYearsAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats('existing_sales', observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null' } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        11744
      ],
      "id": "abd3f5ab-68ae-48d7-909b-bf5bf5d0a33f",
      "name": "Existing home sales1"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=HSN1F&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        11904
      ],
      "id": "476d3b8b-a4f2-47d0-a09f-97b865f8a677",
      "name": "New home sales",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst observations = data.observations || [];\n\nif (observations.length === 0) {\n  return [{ json: { error: 'No observations returned' } }];\n}\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] !== undefined ? vals[1] : null;\n  var yearAgo = vals[12] !== undefined ? vals[12] : null;\n  var fiveYearsAgo = vals[60] !== undefined ? vals[60] : null;\n\n  var avg5y = vals.slice(0, 60).reduce(function(a, b) {\n    return a + b;\n  }, 0) / Math.min(vals.length, 60);\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    date: observations[0].date,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    fiveYearsAgo: fiveYearsAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats('new_sales', observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null' } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        11904
      ],
      "id": "3d515f97-9036-44b6-8d07-0c3b48d7183d",
      "name": "New home sales1"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=USSTHPI&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        12048
      ],
      "id": "29f917f7-5675-4380-bc30-89f8a1864550",
      "name": "FHFA House Price Index",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\nconst observations = data.observations || [];\n\nif (observations.length === 0) {\n  return [{ json: { error: 'No observations returned' } }];\n}\n\nfunction calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] !== undefined ? vals[1] : null;\n  var yearAgo = vals[12] !== undefined ? vals[12] : null;\n  var fiveYearsAgo = vals[60] !== undefined ? vals[60] : null;\n\n  var avg5y = vals.slice(0, 60).reduce(function(a, b) {\n    return a + b;\n  }, 0) / Math.min(vals.length, 60);\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    date: observations[0].date,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    fiveYearsAgo: fiveYearsAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst result = calcStats('fhfa_hpi', observations);\n\nif (!result) {\n  return [{ json: { error: 'calcStats returned null' } }];\n}\n\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        272,
        12048
      ],
      "id": "f10bbb58-fd43-4fe6-9594-539af5a392c9",
      "name": "FHFA House Price Index1"
    },
    {
      "parameters": {
        "jsCode": "const supply = $('Months of supply1').first().json;\nconst starts = $('Housing starts1').first().json;\nconst permits = $('Building permits1').first().json;\nconst pending = $('Pending home sales1').first().json;\nconst existing = $('Existing home sales').first().json;\nconst newSales = $('New home sales1').first().json;\nconst fhfa = $('FHFA House Price Index1').first().json;\n\nfunction scoreSupply(val, avg) {\n  if (val > avg * 1.30) return 3;\n  if (val > avg * 1.15) return 2;\n  if (val > avg * 1.07) return 1;\n  return 0;\n}\n\nfunction scoreStarts(val, avg) {\n  if (val < avg * 0.75) return 3;\n  if (val < avg * 0.85) return 2;\n  if (val < avg * 0.93) return 1;\n  return 0;\n}\n\nfunction scorePermits(val, avg) {\n  if (val < avg * 0.75) return 3;\n  if (val < avg * 0.85) return 2;\n  if (val < avg * 0.93) return 1;\n  return 0;\n}\n\nfunction scorePending(val, avg) {\n  if (val < avg * 0.70) return 3;\n  if (val < avg * 0.85) return 2;\n  if (val < avg * 0.93) return 1;\n  return 0;\n}\n\nfunction scoreExisting(val, avg) {\n  if (val < avg * 0.75) return 3;\n  if (val < avg * 0.85) return 2;\n  if (val < avg * 0.93) return 1;\n  return 0;\n}\n\nfunction scoreNewSales(val, avg) {\n  if (val < avg * 0.70) return 3;\n  if (val < avg * 0.82) return 2;\n  if (val < avg * 0.92) return 1;\n  return 0;\n}\n\nfunction scoreFHFA(val, yearAgo) {\n  if (!yearAgo) return 0;\n  const yoy = (val - yearAgo) / yearAgo * 100;\n  if (yoy < -5) return 3;\n  if (yoy < 0) return 2;\n  if (yoy < 2) return 1;\n  if (yoy > 15) return 1;\n  return 0;\n}\n\nconst scores = {\n  supply: scoreSupply(supply.current, parseFloat(supply.avg5y)),\n  starts: scoreStarts(starts.current, parseFloat(starts.avg5y)),\n  permits: scorePermits(permits.current, parseFloat(permits.avg5y)),\n  pending: scorePending(pending.current, parseFloat(pending.avg5y)),\n  existing: scoreExisting(existing.current, parseFloat(existing.avg5y)),\n  newSales: scoreNewSales(newSales.current, parseFloat(newSales.avg5y)),\n  fhfa: scoreFHFA(fhfa.current, fhfa.yearAgo)\n};\n\nconst totalScore = Object.values(scores).reduce((a, b) => a + b, 0);\nconst maxScore = 21;\nconst stressPct = parseFloat((totalScore / maxScore * 100).toFixed(1));\n\nlet compositeSignal = 'NORMAL';\nlet compositeNote = null;\n\nif (totalScore >= 14) {\n  compositeSignal = 'CRISIS — housing cycle in severe contraction';\n  compositeNote = 'Most indicators in high stress territory simultaneously.';\n} else if (totalScore >= 10) {\n  compositeSignal = 'HIGH STRESS — housing cycle contracting';\n  compositeNote = 'Majority of indicators showing stress. Recession lead signal active.';\n} else if (totalScore >= 6) {\n  compositeSignal = 'ELEVATED — housing cycle weakening';\n  compositeNote = 'Multiple indicators soft. Monitor for acceleration.';\n} else if (totalScore >= 3) {\n  compositeSignal = 'WATCH — early signs of weakness';\n  compositeNote = 'Some indicators below trend. Not yet broad-based.';\n}\n\nconst stressedIndicators = Object.entries(scores)\n  .filter(([k, v]) => v >= 2)\n  .map(([k, v]) => `${k}(${v})`);\n\nconst watchIndicators = Object.entries(scores)\n  .filter(([k, v]) => v === 1)\n  .map(([k, v]) => k);\n\nlet leadLagNote = null;\nif (permits.current && starts.current) {\n  const permitsAvg = parseFloat(permits.avg5y);\n  const startsAvg = parseFloat(starts.avg5y);\n  const permitsRatio = permits.current / permitsAvg;\n  const startsRatio = starts.current / startsAvg;\n  if (permitsRatio < startsRatio - 0.05) {\n    leadLagNote = 'PERMITS LEADING DOWN — starts will weaken in 1-2 months';\n  } else if (permitsRatio > startsRatio + 0.05) {\n    leadLagNote = 'PERMITS LEADING UP — starts recovery likely in 1-2 months';\n  }\n}\n\nlet pendingLeadNote = null;\nif (pending.monthAgo) {\n  const pendingMoM = (pending.current - pending.monthAgo) / pending.monthAgo * 100;\n  if (pendingMoM < -5) {\n    pendingLeadNote = `Pending listings -${Math.abs(pendingMoM.toFixed(1))}% MoM — demand weakening`;\n  } else if (pendingMoM > 5) {\n    pendingLeadNote = `Pending listings +${pendingMoM.toFixed(1)}% MoM — demand strengthening`;\n  }\n}\n\nlet lockInNote = null;\nif (existing.current && newSales.current) {\n  const existingAvg = parseFloat(existing.avg5y);\n  const newAvg = parseFloat(newSales.avg5y);\n  const existingDev = (existing.current - existingAvg) / existingAvg;\n  const newDev = (newSales.current - newAvg) / newAvg;\n  if (newDev > existingDev + 0.08) {\n    lockInNote = 'Lock-in effect confirmed — new sales outperforming existing sales. Buyers shifting to new construction.';\n  }\n}\n\nlet fhfaNote = null;\nif (fhfa.yearAgo) {\n  const yoy = ((fhfa.current - fhfa.yearAgo) / fhfa.yearAgo * 100).toFixed(1);\n  fhfaNote = `FHFA prices +${yoy}% YoY`;\n}\n\nconst dataAsOf = {\n  supply: supply.date,\n  starts: starts.date,\n  permits: permits.date,\n  pending: pending.date,\n  existing: existing.date,\n  newSales: newSales.date,\n  fhfa: fhfa.date\n};\n\nreturn [{\n  json: {\n    label: 'Housing Stress Composite',\n    date: new Date().toISOString().split('T')[0],\n    total_score: totalScore,\n    max_score: maxScore,\n    stress_pct: stressPct,\n    composite_signal: compositeSignal,\n    composite_note: compositeNote,\n    scores,\n    stressed_indicators: stressedIndicators.length > 0 ? stressedIndicators : ['none'],\n    watch_indicators: watchIndicators.length > 0 ? watchIndicators : ['none'],\n    lead_lag_note: leadLagNote || 'No lead-lag signal',\n    pending_lead_note: pendingLeadNote || 'No pending signal',\n    lock_in_note: lockInNote || 'No lock-in signal detected',\n    fhfa_note: fhfaNote,\n    data_as_of: dataAsOf,\n    current_values: {\n      months_supply: supply.current,\n      housing_starts_k: starts.current,\n      permits_k: permits.current,\n      pending_listings: pending.current,\n      existing_sales: existing.current,\n      new_sales_k: newSales.current,\n      fhfa_index: fhfa.current\n    }\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        624,
        11632
      ],
      "id": "de2256ea-230a-47f5-9314-586fe04967ba",
      "name": "overall housing stress"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=PSAVERT&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        12368
      ],
      "id": "0097f753-eebd-4c15-a8ec-70b0d911702a",
      "name": "Personal savings rate",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] || null;\n  var yearAgo = vals[12] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('perssaverate', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        12368
      ],
      "id": "ae36a766-ced2-42b6-b191-bf423f90b802",
      "name": "Personal savings rate1"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=UMCSENT&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=260&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        12224
      ],
      "id": "6723e995-c903-453e-bc64-dc4b3a9f9b99",
      "name": "Consumer expectations2",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] || null;\n  var yearAgo = vals[12] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('consumerExpectations', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        12224
      ],
      "id": "ddc9d29f-4d0b-4cee-ae3b-3b7bc563175f",
      "name": "Consumer expectations1"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=REVOLNS&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        12512
      ],
      "id": "b7de4189-bf91-4730-93ea-c33f5d162156",
      "name": "Revolving credit",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] || null;\n  var yearAgo = vals[12] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('revolvcredit', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        12512
      ],
      "id": "45faa777-ff8c-413c-896b-58381e0b2fb0",
      "name": "Revolving credit1"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=LNS11300060&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        12656
      ],
      "id": "eeaf9d4e-19c3-41a3-9aae-c68fc995c017",
      "name": "Prime-age participation rate",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] || null;\n  var yearAgo = vals[12] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('primeagepart', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        12656
      ],
      "id": "8653d775-a95d-4e0d-a15d-0b2a5afb307f",
      "name": "Prime-age participation rate1"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=LNS12300060&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        12816
      ],
      "id": "4ba882dc-e9a7-4b48-944e-f8920af76287",
      "name": "Prime-age employment ratio",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] || null;\n  var yearAgo = vals[12] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('primeageemployment', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        12816
      ],
      "id": "abca505e-95ff-43de-b1fa-98ecf2230299",
      "name": "Prime-age employment ratio1"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=DSPIC96&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        12976
      ],
      "id": "4d8ec90c-b14b-45ec-b946-b5492deddcca",
      "name": "Real disposable income",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] || null;\n  var yearAgo = vals[12] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('realdispincome', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        12976
      ],
      "id": "d4ee617c-55d9-4bef-ae2c-339b4424e626",
      "name": "Real disposable income1"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=FRBATLWGTUMHWGO&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        13120
      ],
      "id": "48b116ae-1680-4be6-a386-0037acc06d38",
      "name": "Atlanta Fed wages",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] || null;\n  var yearAgo = vals[12] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('atlfedwages', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        13120
      ],
      "id": "2790b7d8-68a2-4faf-ab70-16cec9051676",
      "name": "Atlanta Fed wages1"
    },
    {
      "parameters": {
        "url": "=https://api.stlouisfed.org/fred/series/observations?series_id=FRBKCLMCIM&api_key=YOUR_FRED_API_KEY&sort_order=desc&limit=80&file_type=json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        13280
      ],
      "id": "69fa7492-98a7-415f-8f01-2009286d5dab",
      "name": "KC Fed LMCI momentum",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "function calcStats(label, observations) {\n  var vals = observations\n    .filter(function(o) { return o.value !== '.' })\n    .map(function(o) { return parseFloat(o.value) })\n    .filter(function(v) { return !isNaN(v) });\n\n  if (vals.length === 0) return null;\n\n  var current = vals[0];\n  var monthAgo = vals[1] || null;\n  var yearAgo = vals[12] || null;\n\n  var avg5y = vals.reduce(function(a, b) {\n    return a + b;\n  }, 0) / vals.length;\n\n  var devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n\n  return {\n    label: label,\n    current: current,\n    monthAgo: monthAgo,\n    yearAgo: yearAgo,\n    avg5y: avg5y.toFixed(3),\n    devFromAvg: devFromAvg + '%'\n  };\n}\n\nconst data = $input.first().json;\nconst result = calcStats('lmsimomentum', data.observations);\nreturn [{ json: result }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        13280
      ],
      "id": "282a4d1b-b511-4fe3-b05b-207d138c6856",
      "name": "KC Fed LMCI momentum1"
    },
    {
      "parameters": {
        "numberInputs": 7
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        464,
        11552
      ],
      "id": "34bdbffe-a492-4ffb-8d81-0041211e7478",
      "name": "Merge26"
    },
    {
      "parameters": {
        "numberInputs": 8
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        496,
        12656
      ],
      "id": "6934ff3e-ec5a-47a5-907d-2b687fea3a8b",
      "name": "Merge27"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all().map(i => i.json);\n\nconst consExp = items.find(i => i.label === 'consumerExpectations');\nconst savRate = items.find(i => i.label === 'perssaverate');\nconst revCredit = items.find(i => i.label === 'revolvcredit');\nconst primepart = items.find(i => i.label === 'primeagepart');\nconst primeEmp = items.find(i => i.label === 'primeageemployment');\nconst realInc = items.find(i => i.label === 'realdispincome');\nconst wages = items.find(i => i.label === 'atlfedwages');\nconst lmci = items.find(i => i.label === 'lmsimomentum');\n\n// Score functions calibrated to your actual data\n\n// Consumer expectations\n// avg5y: 78.2, current: 51.7 = -33.9% — severe stress\nfunction scoreConsExp(val, avg) {\n  if (val < avg * 0.55) return 3;\n  if (val < avg * 0.70) return 2; // current fires here\n  if (val < avg * 0.85) return 1;\n  return 0;\n}\n\n// Personal savings rate\n// avg5y: 7.17%, current: 3.0% = -58.2% — severe stress\n// Below 4% = stress, below 3% = near crisis\nfunction scoreSavRate(val, avg) {\n  if (val < 2.0) return 3;   // near zero savings = crisis\n  if (val < 3.5) return 2;   // current 3.0% fires here\n  if (val < avg * 0.65) return 1; // >35% below avg\n  return 0;\n}\n\n// Revolving credit\n// avg5y: 1,140,381, current: 1,316,147 = +15.4% above avg\n// HIGH revolving credit = stress — households borrowing to survive\n// Inverted signal: above avg = stress, below avg = healthy\nfunction scoreRevCredit(val, avg) {\n  if (val > avg * 1.20) return 3; // >20% above avg — current fires here at 15.4%\n  if (val > avg * 1.12) return 2; // >12% above avg\n  if (val > avg * 1.06) return 1; // >6% above avg\n  return 0;\n}\n\n// Prime-age participation rate\n// avg5y: 82.737%, current: 83.4% = +0.8% above avg — no stress\nfunction scorePrimePart(val, avg) {\n  if (val < avg - 2.0) return 3;\n  if (val < avg - 1.0) return 2;\n  if (val < avg - 0.5) return 1;\n  return 0;\n}\n\n// Prime-age employment ratio\n// avg5y: 79.3%, current: 80.4% = +1.4% above avg — no stress\nfunction scorePrimeEmp(val, avg) {\n  if (val < avg - 2.0) return 3;\n  if (val < avg - 1.0) return 2;\n  if (val < avg - 0.5) return 1;\n  return 0;\n}\n\n// Real disposable income\n// avg5y: 17,244, current: 18,122 = +5.1% above avg — no stress\nfunction scoreRealInc(val, avg, yearAgo) {\n  if (val < avg * 0.92) return 3;\n  if (val < avg * 0.96) return 2;\n  if (val < avg * 0.99) return 1;\n  if (yearAgo && val < yearAgo) return 2;\n  return 0;\n}\n\n// Atlanta Fed wages\n// avg5y: 4.6%, current: 4.1% — mild softness\nfunction scoreWages(val, avg) {\n  if (val < 2.5) return 3;\n  if (val < 3.0) return 2;\n  if (val < avg * 0.80) return 1;\n  if (val > avg * 1.30) return 1;\n  return 0;\n}\n\n// LMCI momentum\n// Positive = improving, negative = deteriorating\n// Current: +0.25 = no stress\nfunction scoreLMCI(val) {\n  if (val < -1.0) return 3;\n  if (val < -0.3) return 2;\n  if (val < 0.0) return 1;\n  return 0;\n}\n\nconst scores = {\n  consumerExpectations: scoreConsExp(consExp.current, parseFloat(consExp.avg5y)),\n  personalSavingsRate: scoreSavRate(savRate.current, parseFloat(savRate.avg5y)),\n  revolvingCredit: scoreRevCredit(revCredit.current, parseFloat(revCredit.avg5y)),\n  primeAgeParticipation: scorePrimePart(primepart.current, parseFloat(primepart.avg5y)),\n  primeAgeEmployment: scorePrimeEmp(primeEmp.current, parseFloat(primeEmp.avg5y)),\n  realDisposableIncome: scoreRealInc(realInc.current, parseFloat(realInc.avg5y), realInc.yearAgo),\n  atlantaFedWages: scoreWages(wages.current, parseFloat(wages.avg5y)),\n  lmciMomentum: scoreLMCI(lmci.current)\n};\n\nconst totalScore = Object.values(scores).reduce((a, b) => a + b, 0);\nconst maxScore = 24;\nconst stressPct = parseFloat((totalScore / maxScore * 100).toFixed(1));\n\nlet compositeSignal = 'NORMAL';\nlet compositeNote = null;\n\nif (totalScore >= 16) {\n  compositeSignal = 'CRISIS — consumer and labour deeply stressed';\n  compositeNote = 'Most indicators in high stress territory. Recession likely confirmed.';\n} else if (totalScore >= 11) {\n  compositeSignal = 'HIGH STRESS — consumer/labour deteriorating broadly';\n  compositeNote = 'Majority of indicators showing stress. Demand contraction likely.';\n} else if (totalScore >= 7) {\n  compositeSignal = 'ELEVATED — weakness building';\n  compositeNote = 'Multiple indicators soft. Monitor for acceleration.';\n} else if (totalScore >= 3) {\n  compositeSignal = 'WATCH — early signals of softness';\n  compositeNote = 'Some indicators below trend. Not yet broad-based.';\n}\n\nconst stressedIndicators = Object.entries(scores)\n  .filter(([k, v]) => v >= 2)\n  .map(([k, v]) => `${k}(${v})`);\n\nconst watchIndicators = Object.entries(scores)\n  .filter(([k, v]) => v === 1)\n  .map(([k, v]) => k);\n\n// Bifurcation signal — sentiment + balance sheet vs hard labour data\nconst balanceSheetStressed = scores.personalSavingsRate >= 2 ||\n  scores.revolvingCredit >= 2 ||\n  scores.consumerExpectations >= 2;\n\nconst labourHealthy = scores.primeAgeEmployment === 0 &&\n  scores.primeAgeParticipation === 0 &&\n  scores.lmciMomentum === 0;\n\nlet divergenceNote = null;\nif (balanceSheetStressed && labourHealthy) {\n  divergenceNote = 'BIFURCATION: Consumer balance sheet and sentiment severely stressed (savings depleted, credit elevated, expectations collapsed) but labour market remains healthy. Classic late-cycle divergence — labour typically lags by 6-12 months.';\n} else if (!balanceSheetStressed && !labourHealthy) {\n  divergenceNote = 'LABOUR LEADING: Labour market weakening before consumer balance sheet stress appears. Early cycle deterioration.';\n} else if (balanceSheetStressed && !labourHealthy) {\n  divergenceNote = 'CONFIRMED BROAD STRESS: Both consumer balance sheet and labour market stressed simultaneously.';\n}\n\n// Savings + credit combined signal\nlet balanceSheetNote = null;\nconst savStressed = savRate.current < 4;\nconst creditElevated = revCredit.current > parseFloat(revCredit.avg5y) * 1.10;\nif (savStressed && creditElevated) {\n  balanceSheetNote = `HOUSEHOLD SQUEEZE: Savings rate at ${savRate.current}% (near depleted) while revolving credit ${revCredit.devFromAvg} above average. Households borrowing to sustain consumption. Unsustainable without income acceleration.`;\n}\n\n// LMCI trend\nlet lmciNote = null;\nif (lmci.monthAgo !== null) {\n  const lmciChange = parseFloat((lmci.current - lmci.monthAgo).toFixed(3));\n  if (lmciChange < -0.2) {\n    lmciNote = `LMCI falling ${lmciChange} MoM — labour momentum deteriorating`;\n  } else if (lmciChange > 0.2) {\n    lmciNote = `LMCI rising +${lmciChange} MoM — labour momentum improving`;\n  }\n}\n\nconst dataAsOf = {\n  consumerExpectations: consExp.date,\n  personalSavingsRate: savRate.date,\n  revolvingCredit: revCredit.date,\n  primeAgeParticipation: primepart.date,\n  primeAgeEmployment: primeEmp.date,\n  realDisposableIncome: realInc.date,\n  atlantaFedWages: wages.date,\n  lmciMomentum: lmci.date\n};\n\nreturn [{\n  json: {\n    label: 'Consumer & Labour Stress Composite',\n    date: new Date().toISOString().split('T')[0],\n    total_score: totalScore,\n    max_score: maxScore,\n    stress_pct: stressPct,\n    composite_signal: compositeSignal,\n    composite_note: compositeNote,\n    scores,\n    stressed_indicators: stressedIndicators.length > 0 ? stressedIndicators : ['none'],\n    watch_indicators: watchIndicators.length > 0 ? watchIndicators : ['none'],\n    divergence_note: divergenceNote || 'No divergence detected',\n    balance_sheet_note: balanceSheetNote || 'Consumer balance sheet normal',\n    lmci_note: lmciNote || 'LMCI momentum stable',\n    data_as_of: dataAsOf,\n    current_values: {\n      consumer_expectations: consExp.current,\n      savings_rate_pct: savRate.current,\n      revolving_credit: revCredit.current,\n      prime_age_participation_pct: primepart.current,\n      prime_age_employment_pct: primeEmp.current,\n      real_disp_income: realInc.current,\n      atlanta_wages_pct: wages.current,\n      lmci_momentum: lmci.current\n    }\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        672,
        12736
      ],
      "id": "39a73523-af9d-4aaa-8629-485693da69bf",
      "name": "Code in JavaScript38"
    },
    {
      "parameters": {
        "numberInputs": 10
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        1280,
        7248
      ],
      "id": "666b1a46-4fce-4b39-ba8b-d398c7db3ca4",
      "name": "Merge28"
    },
    {
      "parameters": {
        "numberInputs": 10
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        1344,
        9376
      ],
      "id": "30bd6b16-e7fa-4cf4-90a9-b4d66640265f",
      "name": "Merge29"
    },
    {
      "parameters": {
        "numberInputs": 6
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        1008,
        12704
      ],
      "id": "b8feb659-b58f-472b-8556-6a99dd94c348",
      "name": "Merge25"
    },
    {
      "parameters": {
        "documentId": {
          "__rl": true,
          "value": "1mzpUiYrrqfZ5SHvrqTkbXPZBXibLHHkT0q7fOtHeAQ8",
          "mode": "list",
          "cachedResultName": "saturday synthesis",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1mzpUiYrrqfZ5SHvrqTkbXPZBXibLHHkT0q7fOtHeAQ8/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 1785276044,
          "mode": "list",
          "cachedResultName": "saturday synthesis",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1mzpUiYrrqfZ5SHvrqTkbXPZBXibLHHkT0q7fOtHeAQ8/edit#gid=1785276044"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        656,
        20416
      ],
      "id": "c1a65be5-14cb-4293-8932-295366d0577a",
      "name": "Saturday synthesis2",
      "credentials": {
        "googleSheetsOAuth2Api": {
          "id": "tTGsYvbF44xP87tF",
          "name": "Google Sheets account"
        }
      }
    },
    {
      "parameters": {
        "jsCode": "const raw = $json.content[0].text\n  .replace(/```json\\n?/g, '')\n  .replace(/```\\n?/g, '')\n  .trim();\n\nreturn [{ json: { weekSynthesis: raw } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        2048,
        20480
      ],
      "id": "cd82c4d0-5d84-4bff-8661-6170a4087d91",
      "name": "Code in JavaScript36"
    },
    {
      "parameters": {
        "operation": "append",
        "documentId": {
          "__rl": true,
          "value": "1dMlGqjmCmHoe_VQYRLdNPPOq2uzHa9-DO4e-xkCuTuM",
          "mode": "list",
          "cachedResultName": "monthly briefings",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1dMlGqjmCmHoe_VQYRLdNPPOq2uzHa9-DO4e-xkCuTuM/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 1023462055,
          "mode": "list",
          "cachedResultName": "briefings",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1dMlGqjmCmHoe_VQYRLdNPPOq2uzHa9-DO4e-xkCuTuM/edit#gid=1023462055"
        },
        "columns": {
          "mappingMode": "defineBelow",
          "value": {
            "Date": "={{ $now.format('YYYY-MM-DD') }}",
            "briefings": "={{ $json.content[0].text }}"
          },
          "matchingColumns": [],
          "schema": [
            {
              "id": "Date",
              "displayName": "Date",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            },
            {
              "id": "briefings",
              "displayName": "briefings",
              "required": false,
              "defaultMatch": false,
              "display": true,
              "type": "string",
              "canBeUsedToMatch": true,
              "removed": false
            }
          ],
          "attemptToConvertTypes": false,
          "convertFieldsToString": false
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        2384,
        20480
      ],
      "id": "d7e4f26c-87c4-4389-96bb-5e70aeeb9ca5",
      "name": "monthly briefing",
      "credentials": {
        "googleSheetsOAuth2Api": {
          "id": "tTGsYvbF44xP87tF",
          "name": "Google Sheets account"
        }
      }
    },
    {
      "parameters": {
        "jsCode": "const claudeResponse = $input.first().json;\n\nconst claudeOutput = \n  (claudeResponse.content && Array.isArray(claudeResponse.content) && \n   claudeResponse.content.find(b => b.type === \"text\")?.text) ||\n  claudeResponse.text ||\n  claudeResponse.output ||\n  claudeResponse.message ||\n  \"\";\n\nconst today = new Date(new Date().toLocaleString('en-US', \n  { timeZone: 'Europe/Zurich' }));\nconst dateStr = today.toISOString().split('T')[0];\n\nreturn [{\n  json: {\n    date: dateStr,\n    briefing: claudeOutput\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        2208,
        20480
      ],
      "id": "75b41782-2936-4a35-8d8a-b7f895515f02",
      "name": "Code in JavaScript39"
    },
    {
      "parameters": {
        "documentId": {
          "__rl": true,
          "value": "1dMlGqjmCmHoe_VQYRLdNPPOq2uzHa9-DO4e-xkCuTuM",
          "mode": "list",
          "cachedResultName": "monthly briefings",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1dMlGqjmCmHoe_VQYRLdNPPOq2uzHa9-DO4e-xkCuTuM/edit?usp=drivesdk"
        },
        "sheetName": {
          "__rl": true,
          "value": 1023462055,
          "mode": "list",
          "cachedResultName": "briefings",
          "cachedResultUrl": "https://docs.google.com/spreadsheets/d/1dMlGqjmCmHoe_VQYRLdNPPOq2uzHa9-DO4e-xkCuTuM/edit#gid=1023462055"
        },
        "options": {}
      },
      "type": "n8n-nodes-base.googleSheets",
      "typeVersion": 4.7,
      "position": [
        512,
        20576
      ],
      "id": "3245deea-65bb-4caf-bbcd-398ccf6d35ce",
      "name": "monthly briefing1",
      "credentials": {
        "googleSheetsOAuth2Api": {
          "id": "tTGsYvbF44xP87tF",
          "name": "Google Sheets account"
        }
      }
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\nreturn items.map(function(item) {\n  return { json: item.json };\n});"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        656,
        20576
      ],
      "id": "1891efeb-19cd-4b96-8687-ab91420cd5cf",
      "name": "Code in JavaScript40"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\nconst sorted = items\n  .filter(function(item) {\n    return item.json.briefing && item.json.date;\n  })\n  .sort(function(a, b) {\n    return new Date(b.json.date) - new Date(a.json.date);\n  });\n\nif (sorted.length === 0) {\n  return [{ json: { lastMonthSummary: 'not available' } }];\n}\n\nreturn [{ json: { lastMonthSummary: sorted[0].json.briefing } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        800,
        20576
      ],
      "id": "7cf8d254-1d10-4215-90f8-8217d43a8799",
      "name": "Code in JavaScript41"
    },
    {
      "parameters": {
        "jsCode": "const raw = $json.content[0].text\n  .replace(/```json\\n?/g, '')\n  .replace(/```\\n?/g, '')\n  .trim();\n\nreturn [{ json: { lastMonthSummary: raw } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1120,
        20576
      ],
      "id": "dfefed72-d56e-4ec3-8081-a5f9b4c2cd34",
      "name": "Code in JavaScript42"
    },
    {
      "parameters": {
        "method": "POST",
        "url": "https://api.anthropic.com/v1/messages",
        "authentication": "genericCredentialType",
        "genericAuthType": "httpHeaderAuth",
        "sendHeaders": true,
        "headerParameters": {
          "parameters": [
            {
              "name": "anthropic-version",
              "value": "2023-06-01"
            },
            {
              "name": "content-type",
              "value": "application/json"
            }
          ]
        },
        "sendBody": true,
        "specifyBody": "json",
        "jsonBody": "={\n  \"model\": \"claude-sonnet-4-6\",\n  \"max_tokens\": 1500,\n  \"messages\": [\n    {\n      \"role\": \"user\",\n      \"content\": \"Summarize this monthly macro briefing in 300 words maximum. Include: macro regime and confidence level, the 3-4 dominant themes that defined the month, key indicator directions (yield curve, credit, labour, sentiment, VIX), notable COT positioning extremes or divergences, the 3 most important forward predictions made, and the single biggest unresolved tension entering the next month. Plain text only, no headers, no markdown.\\n\\n{{ $json.lastMonthSummary || 'not available' }}\"\n    }\n  ]\n}",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        944,
        20576
      ],
      "id": "f0109cc8-aee7-44fd-ada2-832b42255764",
      "name": "Saturday Claude analyst4",
      "credentials": {
        "httpHeaderAuth": {
          "id": "Zk68PWIuzvLxCQoA",
          "name": "Header Auth account"
        }
      },
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "method": "POST",
        "url": "https://api.anthropic.com/v1/messages",
        "authentication": "genericCredentialType",
        "genericAuthType": "httpHeaderAuth",
        "sendHeaders": true,
        "headerParameters": {
          "parameters": [
            {
              "name": "anthropic-version",
              "value": "2023-06-01"
            },
            {
              "name": "content-type",
              "value": "application/json"
            }
          ]
        },
        "sendBody": true,
        "specifyBody": "json",
        "jsonBody": "={{ $json }}",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        1872,
        20480
      ],
      "id": "0270c4e3-c2d8-4dd4-9c20-636dd4724a03",
      "name": "monthl analyst",
      "credentials": {
        "httpHeaderAuth": {
          "id": "Zk68PWIuzvLxCQoA",
          "name": "Header Auth account"
        }
      },
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\nreturn items.map(function(item) {\n  return { json: item.json };\n});"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        800,
        20416
      ],
      "id": "3dec6bd6-a80c-4742-9540-ba14dfd8da30",
      "name": "Code in JavaScript37"
    },
    {
      "parameters": {
        "jsCode": "const items = $input.all();\n\nconst saturdays = items\n  .filter(function(item) {\n    return item.json.dayType === 'saturday';\n  })\n  .sort(function(a, b) {\n    return new Date(b.json.date) - new Date(a.json.date);\n  })\n  .slice(0, 4);\n\nconst combined = saturdays.map(function(item, index) {\n  return 'SATURDAY ' + (index + 1) + ' (' + item.json.date + '):\\n' + item.json.briefing;\n}).join('\\n\\n---\\n\\n');\n\nreturn [{ json: { weekSynthesis: combined } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        944,
        20416
      ],
      "id": "b58ac1e4-3839-4f88-a8b6-99af8bd15c92",
      "name": "Code in JavaScript43"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        1296,
        20464
      ],
      "id": "d8980474-32bd-4d01-8911-76cfd1850c25",
      "name": "Merge30"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\n\nconst safeWeekSynthesis = (data.weekSynthesis || 'not available')\n  .replace(/\\\\/g, '\\\\\\\\')\n  .replace(/\"/g, '\\\\\"')\n  .replace(/\\n/g, '\\\\n')\n  .replace(/\\r/g, '\\\\r')\n  .replace(/\\t/g, '\\\\t');\n\nconst safeLastMonth = (data.lastMonthSummary || 'not available')\n  .replace(/\\\\/g, '\\\\\\\\')\n  .replace(/\"/g, '\\\\\"')\n  .replace(/\\n/g, '\\\\n')\n  .replace(/\\r/g, '\\\\r')\n  .replace(/\\t/g, '\\\\t');\n\nreturn [{\n  json: {\n    weekSynthesis: safeWeekSynthesis,\n    lastMonthSummary: safeLastMonth\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1472,
        20480
      ],
      "id": "5399184a-5cc9-4aed-b1f7-36681f7ca8b3",
      "name": "Code in JavaScript6"
    },
    {
      "parameters": {
        "jsCode": "const data = $input.first().json;\n\nconst weekSynthesis = data.weekSynthesis || 'not available';\nconst lastMonthSummary = data.lastMonthSummary || 'not available';\n\nconst prompt = `You are a macro analyst creating a monthly summary for MacroBrain.\\n\\nHere are the four Saturday syntheses for this month:\\n\\n${weekSynthesis}\\n\\nHere is the previous month summary:\\n\\n${lastMonthSummary}`;\n\nreturn [{\n  json: {\n    model: 'claude-opus-4-8',\n    max_tokens: 8500,\n    messages: [\n      {\n        role: 'user',\n        content: prompt\n      }\n    ]\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        1680,
        20480
      ],
      "id": "234a43ba-a163-4f2c-8f08-89529573d5d4",
      "name": "Code in JavaScript7"
    },
    {
      "parameters": {
        "rule": {
          "interval": [
            {
              "field": "cronExpression",
              "expression": "0 14 28-31 * 0"
            }
          ]
        }
      },
      "type": "n8n-nodes-base.scheduleTrigger",
      "typeVersion": 1.3,
      "position": [
        144,
        20512
      ],
      "id": "d6a3ed8c-a9d5-4f49-bc3d-328e121b0b10",
      "name": "Schedule Trigger1"
    },
    {
      "parameters": {
        "jsCode": "const today = new Date(new Date().toLocaleString('en-US', { timeZone: 'Europe/Zurich' }));\nconst dateStr = today.toISOString().split('T')[0];\n\nreturn [{ json: { date: dateStr } }];\n\n"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        20512
      ],
      "id": "6aa775be-b8c0-4acc-b1fe-9530d5dd7706",
      "name": "Starting code1"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=WLCFLPCL&api_key=YOUR_FRED_API_KEY&file_type=json&sort_order=desc&limit=5",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        32,
        18720
      ],
      "id": "023ff0ce-e48d-4dc7-bc2a-2c2984e0590c",
      "name": "discount window",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "url": "https://api.statistiken.bundesbank.de/rest/data/BBSSY/D.REN.EUR.A630.000000WT1010.A?startPeriod=2026-10-01",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        32,
        18880
      ],
      "id": "e0219b6b-ab74-40c1-8907-af2fdff62b5f",
      "name": "10Y"
    },
    {
      "parameters": {
        "jsCode": "// 1. FIND THE DATA IN THE SDMX-JSON MESSAGE\nconst msg = $input.first().json;\nconst data = msg.data;\nif (!data || !data.dataSets || !data.dataSets[0]) {\n  throw new Error('No dataSets in the Bundesbank reply. Check the URL.');\n}\n\n// 2. THE LIST OF DATES (observation position -> date)\nconst obsDims = data.structure?.dimensions?.observation || [];\nconst timeDim = obsDims.find(d => d.id === 'TIME_PERIOD') || obsDims[0];\nif (!timeDim || !timeDim.values) throw new Error('No date dimension found in the reply.');\nconst dates = timeDim.values.map(v => v.id || v.name || (v.start || '').slice(0, 10));\n\n// 3. THE SERIES (must be exactly one) AND ITS OBSERVATIONS\nconst seriesMap = data.dataSets[0].series || {};\nconst keys = Object.keys(seriesMap);\nif (keys.length !== 1) throw new Error('Expected 1 series, got ' + keys.length + '.');\nconst observations = seriesMap[keys[0]].observations || {};\n\n// 4. PAIR EACH DATE WITH ITS VALUE, DROP EMPTY ONES, SORT OLD -> NEW\nconst rows = Object.keys(observations)\n  .map(k => ({\n    date: dates[Number(k)],\n    v: parseFloat(Array.isArray(observations[k]) ? observations[k][0] : observations[k])\n  }))\n  .filter(r => r.date && !isNaN(r.v))\n  .sort((a, b) => (a.date < b.date ? -1 : 1));\n\nif (rows.length < 7) throw new Error('Only ' + rows.length + ' daily values. Widen the startPeriod in the URL.');\n\n// 5. REFERENCE POINTS AND CHANGES (in percentage points)\nconst at = (n) => rows[Math.max(0, rows.length - 1 - n)];\nconst latest = at(0), weekAgo = at(5);\nconst monthAgo = rows.length > 21 ? at(21) : null;\n\nif (latest.v < -1 || latest.v > 10) throw new Error('Yield ' + latest.v + ' looks wrong. Check the series.');\n\nconst weekChange = latest.v - weekAgo.v;\nconst monthChange = monthAgo ? latest.v - monthAgo.v : null;\n\n// 6. SIGNAL (same thresholds as your Bund rule)\nconst w = Math.abs(weekChange);\nconst signal = w > 0.20 ? 'SIGNIFICANT' : w >= 0.10 ? 'NOTABLE' : 'NOISE';\n\nconst stale = (Date.now() - new Date(latest.date).getTime()) / 86400000 > 5;\n\n// 7. RETURN\nreturn [{ json: {\n  label: 'German 10Y Bund yield',\n  as_of: latest.date,\n  stale,\n  current_pct: +latest.v.toFixed(3),\n  weekAgo_date: weekAgo.date,\n  weekAgo_pct: +weekAgo.v.toFixed(3),\n  weekChange_pp: +weekChange.toFixed(3),\n  monthChange_pp: monthChange === null ? null : +monthChange.toFixed(3),\n  signal,\n  data_points: rows.length\n} }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        176,
        18880
      ],
      "id": "bfd914e6-2e6b-40ba-9dc1-d2f14386e5cb",
      "name": "10Y calculator"
    },
    {
      "parameters": {
        "url": "https://markets.newyorkfed.org/api/rp/all/all/results/lastTwoWeeks.json",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        32,
        19040
      ],
      "id": "0383ca37-a1ac-460f-8efd-a049095cb669",
      "name": "SRF usage"
    },
    {
      "parameters": {
        "jsCode": "// 1. SETTINGS (dollar amounts in billions)\nconst NOISE_FLOOR_B = 0.1;                            // below $100M a day counts as \"no real usage\"\nconst LEVEL_NOTABLE = 5, LEVEL_SIGNIFICANT = 20;      // weekly cumulative total\nconst CHANGE_NOTABLE = 5, CHANGE_SIGNIFICANT = 15;    // week-on-week increase\n\n// 2. READ THE OPERATIONS AND KEEP ONLY COMPLETED REPO ROWS (NOT REVERSE REPO)\nconst root = $input.first().json;\nconst all = root.repo?.operations;\nif (!Array.isArray(all) || all.length === 0) throw new Error('No repo operations in the reply. Check the URL.');\n\nconst toB = (op) => {\n  let dollars = Number(op.totalAmtAccepted);\n  if (isNaN(dollars)) {\n    dollars = (op.details || []).reduce((s, d) => s + (Number(d.amtAccepted) || 0), 0);\n  }\n  return dollars / 1e9;\n};\n\nconst repo = all\n  .filter(op => op.operationType === 'Repo' && op.auctionStatus === 'Results')\n  .map(op => ({ date: op.operationDate, b: toB(op) }));\nif (repo.length === 0) throw new Error('No completed Repo operations found.');\n\n// 3. WORK OUT THIS WEEK AND LAST WEEK (MONDAY TO SUNDAY, FROM THE LATEST OPERATION DAY)\nconst DAY = 86400000;\nconst parse = (d) => new Date(d + 'T00:00:00Z').getTime();\nconst iso = (ms) => new Date(ms).toISOString().slice(0, 10);\nconst mondayOf = (ms) => ms - ((new Date(ms).getUTCDay() + 6) % 7) * DAY;\n\nconst dates = repo.map(r => r.date).sort();\nconst anchor = parse(dates[dates.length - 1]);\nconst anchorDate = iso(anchor);\nconst thisMon = mondayOf(anchor);\nconst lastMon = thisMon - 7 * DAY;\nconst lastWeekComplete = parse(dates[0]) <= lastMon;\n\n// 4. TOTAL PER DAY, THEN PER WEEK\nconst perDay = {};\nrepo.forEach(r => { perDay[r.date] = (perDay[r.date] || 0) + r.b; });\n\nconst sumRange = (from, to) => Object.entries(perDay)\n  .filter(([d]) => parse(d) >= from && parse(d) <= to)\n  .reduce((s, [, v]) => s + v, 0);\n\nconst thisWeek = sumRange(thisMon, thisMon + 6 * DAY);\nconst lastWeek = sumRange(lastMon, lastMon + 6 * DAY);\nconst change = lastWeekComplete ? thisWeek - lastWeek : null;\n\n// 5. PEAK DAY AND THE \"RESOLVED BY FRIDAY\" CHECK\nconst weekDays = Object.entries(perDay)\n  .filter(([d]) => parse(d) >= thisMon && parse(d) <= thisMon + 6 * DAY)\n  .sort();\nconst peak = weekDays.reduce((m, [d, v]) => (v > m.v ? { d, v } : m), { d: null, v: 0 });\n\nconst friday = iso(thisMon + 4 * DAY);\nconst fridayTotal = perDay[friday];\nconst midweekPeak = Math.max(0, ...weekDays.filter(([d]) => d < friday).map(([, v]) => v));\n\nconst opsLatestDay = repo.filter(r => r.date === anchorDate).length;\nconst latestDayComplete = opsLatestDay >= 2;       // two operations per business day\n\nlet resolvedFriday = null;                          // null = nothing to resolve, or not known yet\nif (midweekPeak >= NOISE_FLOOR_B && fridayTotal !== undefined) {\n  resolvedFriday = fridayTotal < NOISE_FLOOR_B;\n}\nif (anchorDate === friday && !latestDayComplete) resolvedFriday = null;\n\n// 6. SIGNAL (YOUR THRESHOLDS)\nconst levelRank = (x) => (x > LEVEL_SIGNIFICANT ? 2 : x >= LEVEL_NOTABLE ? 1 : 0);\nconst changeRank = (x) => (x > CHANGE_SIGNIFICANT ? 2 : x >= CHANGE_NOTABLE ? 1 : 0);\nconst rank = Math.max(levelRank(thisWeek), change === null ? 0 : changeRank(change));\nconst signal = resolvedFriday === true ? 'NOISE' : ['NOISE', 'NOTABLE', 'SIGNIFICANT'][rank];\n\n// 7. WARNINGS\nconst warnings = [];\nif (!latestDayComplete) warnings.push('Latest day ' + anchorDate + ' has only ' + opsLatestDay + ' repo operation(s); the afternoon one may be missing.');\nif (!lastWeekComplete) warnings.push(\"The window does not reach last week's Monday, so the change was not computed.\");\nconst stale = (Date.now() - anchor) / DAY > 5;\n\n// 8. RETURN\nconst r3 = (x) => (x === null || x === undefined ? null : +x.toFixed(3));\nreturn [{ json: {\n  label: 'Standing repo (SRF) usage',\n  as_of: anchorDate,\n  week_start: iso(thisMon),\n  SRF_usage: r3(thisWeek),\n  SRF_change: r3(change),\n  last_week_total: r3(lastWeek),\n  peak_day: peak.d,\n  peak_day_usage: r3(peak.v),\n  friday_usage: r3(fridayTotal),\n  resolved_friday: resolvedFriday,\n  repo_ops_this_week: repo.filter(r => parse(r.date) >= thisMon).length,\n  signal,\n  stale,\n  warnings: warnings.join(' | ')\n} }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        176,
        19040
      ],
      "id": "c90ff9a0-3728-4bc1-b3d3-2661a44e38e5",
      "name": "SRF"
    },
    {
      "parameters": {
        "url": "https://laborcurrent.com/api/stats",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        32,
        19200
      ],
      "id": "6782d1a1-51f6-49b3-8215-4b73c1d24b90",
      "name": "WARN"
    },
    {
      "parameters": {
        "jsCode": "// 1. SETTINGS (weekly-equivalent thresholds, the same numbers as in your prompt)\nconst NOTICE_NOTABLE = 70, NOTICE_SIGNIFICANT = 80;\nconst WORKER_NOTABLE = 8000, WORKER_SIGNIFICANT = 10000;\nconst MAX_SITE_AGE_HOURS = 72;\nconst MAX_LATEST_NOTICE_AGE_DAYS = 10;\n\n// 2. READ THE REPLY AND CHECK THE FIELDS EXIST\nconst s = $input.first().json;\nconst n30 = Number(s.last_30d_notices);\nconst w30 = Number(s.last_30d_employees);\nif (!isFinite(n30) || !isFinite(w30)) {\n  throw new Error('last_30d_notices / last_30d_employees missing from the reply. Check the URL or the field names.');\n}\nif (n30 < 0 || w30 < 0) throw new Error('Negative 30-day figures: ' + n30 + ' / ' + w30);\n\n// 3. CONVERT THE 30-DAY COUNTS TO A WEEKLY PACE\nconst noticesWeek = n30 * 7 / 30;\nconst workersWeek = w30 * 7 / 30;\n\n// 4. RATE EACH WITH YOUR THRESHOLDS, THEN TAKE THE WORSE ONE\nconst rank = (x, notable, significant) => (x > significant ? 2 : x >= notable ? 1 : 0);\nconst names = ['NOISE', 'NOTABLE', 'SIGNIFICANT'];\nconst nRank = rank(noticesWeek, NOTICE_NOTABLE, NOTICE_SIGNIFICANT);\nconst wRank = rank(workersWeek, WORKER_NOTABLE, WORKER_SIGNIFICANT);\nconst signal = names[Math.max(nRank, wRank)];\n\n// 5. FRESHNESS WARNINGS\nconst warnings = [];\nconst hoursOld = (Date.now() - Date.parse(s.last_updated)) / 3600000;\nif (!isFinite(hoursOld)) warnings.push('No last_updated value in the reply.');\nelse if (hoursOld > MAX_SITE_AGE_HOURS) warnings.push('Site data is ' + Math.round(hoursOld) + ' hours old.');\n\nconst latestAgeDays = (Date.now() - Date.parse(s.latest_notice)) / 86400000;\nif (isFinite(latestAgeDays) && latestAgeDays > MAX_LATEST_NOTICE_AGE_DAYS) {\n  warnings.push('Newest notice is ' + Math.round(latestAgeDays) + ' days old: the site scraper may have stalled.');\n}\n\n// 6. RETURN\nreturn [{ json: {\n  label: 'WARN notices (rolling 30-day pace)',\n  as_of: s.latest_notice,\n  site_updated: s.last_updated,\n  last30d_notices: n30,\n  last30d_workers: w30,\n  weekly_notices_pace: +noticesWeek.toFixed(1),\n  weekly_workers_pace: Math.round(workersWeek),\n  notices_signal: names[nRank],\n  workers_signal: names[wRank],\n  signal,\n  running_total_notices: Number(s.total_records),\n  running_total_workers: Number(s.total_employees),\n  window: 'rolling 30 days, not a calendar week',\n  warnings: warnings.join(' | ')\n} }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        176,
        19200
      ],
      "id": "b90c8dca-aa57-4ee4-9aa7-053e4d93cf2b",
      "name": "warn"
    },
    {
      "parameters": {
        "jsCode": "// 1. SETTINGS (your thresholds, in barrels and barrels per day)\nconst SERIES = {\n  crude:      { id: 'WCESTUS1', label: 'Crude stocks (ex-SPR)', notable: 2000000, significant: 5000000 },\n  gasoline:   { id: 'WGTSTUS1', label: 'Gasoline stocks',       notable: 1000000, significant: 3000000 },\n  distillate: { id: 'WDISTUS1', label: 'Distillate stocks',     notable: 1000000, significant: 3000000 },\n  production: { id: 'WCRFPUS2', label: 'Crude production',      notable: 20000,   significant: 50000 }\n};\nconst REBENCHMARK_STEP = 200000;   // b/d: bigger weekly production moves are not rated\nconst MAX_AGE_DAYS = 11;\nconst DAY = 86400000;\n\n// 2. COLLECT EVERY ROW FROM EVERY INPUT ITEM\nconst rows = $input.all().flatMap(i => (i.json.response && i.json.response.data) || []);\nif (rows.length === 0) throw new Error('No EIA rows found. Check the URLs and the API key.');\n\nconst bySeries = {};\nrows.forEach(r => {\n  const v = parseFloat(r.value);\n  if (!r.series || !r.period || isNaN(v)) return;\n  (bySeries[r.series] = bySeries[r.series] || []).push({ period: r.period, v: v * 1000 });  // thousands -> units\n});\n\n// 3. LATEST TWO WEEKS OF ONE SERIES\nconst pick = (id) => {\n  const list = bySeries[id];\n  if (!list) throw new Error('Series ' + id + ' is missing from the replies.');\n  const uniq = [...new Map(list.map(x => [x.period, x])).values()]\n    .sort((a, b) => (a.period < b.period ? 1 : -1));\n  if (uniq.length < 2) throw new Error('Series ' + id + ' has fewer than 2 weeks. Raise length in the URL.');\n  return { latest: uniq[0], prev: uniq[1] };\n};\n\nconst rate = (change, cfg) => {\n  const a = Math.abs(change);\n  return a > cfg.significant ? 'SIGNIFICANT' : a >= cfg.notable ? 'NOTABLE' : 'NOISE';\n};\n\n// 4. LEVELS, CHANGES, RATINGS\nconst out = {};\nconst warnings = [];\nconst periods = new Set();\n\nfor (const [key, cfg] of Object.entries(SERIES)) {\n  const { latest, prev } = pick(cfg.id);\n  const change = latest.v - prev.v;\n  const gap = Math.round((Date.parse(latest.period) - Date.parse(prev.period)) / DAY);\n  if (gap !== 7) warnings.push(cfg.label + ': previous reading is ' + gap + ' days earlier, not 7.');\n  periods.add(latest.period);\n\n  let signal = rate(change, cfg);\n  if (key === 'production' && Math.abs(change) > REBENCHMARK_STEP) {\n    signal = 'UNRATED';\n    warnings.push('Production moved ' + Math.round(change) + ' b/d in one week: probably an EIA monthly re-benchmark, not real output. Not rated.');\n  }\n  out[key] = { level: Math.round(latest.v), change: Math.round(change), signal };\n}\n\n// 5. FRESHNESS AND CONSISTENCY\nif (periods.size > 1) warnings.push('Series have different latest weeks: ' + [...periods].sort().join(', '));\nconst weekEnding = [...periods].sort().pop();\nconst stale = (Date.now() - Date.parse(weekEnding)) / DAY > MAX_AGE_DAYS;\nif (stale) warnings.push('Latest week ending ' + weekEnding + ' is more than ' + MAX_AGE_DAYS + ' days old.');\n\n// 6. RETURN\nreturn [{ json: {\n  label: 'EIA weekly petroleum status',\n  week_ending: weekEnding,\n  stale,\n  crude_oil_inventory: out.crude.level,\n  crude_oil_inventory_change: out.crude.change,\n  crude_signal: out.crude.signal,\n  gasoline_inventory: out.gasoline.level,\n  gasoline_inventory_change: out.gasoline.change,\n  gasoline_signal: out.gasoline.signal,\n  distillate_inventory: out.distillate.level,\n  distillate_inventory_change: out.distillate.change,\n  distillate_signal: out.distillate.signal,\n  us_oil_production_bpd: out.production.level,\n  us_oil_production_change_bpd: out.production.change,\n  production_signal: out.production.signal,\n  warnings: warnings.join(' | ')\n} }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        320,
        19456
      ],
      "id": "00cfd714-6599-4ee4-86c4-7a1403eb3b1d",
      "name": "oil calculator"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        176,
        19456
      ],
      "id": "99401719-46ef-4f11-837b-a621194834c7",
      "name": "Merge2"
    },
    {
      "parameters": {
        "url": "https://api.eia.gov/v2/petroleum/stoc/wstk/data/?frequency=weekly&data[0]=value&facets[series][]=WCESTUS1&facets[series][]=WGTSTUS1&facets[series][]=WDISTUS1&sort[0][column]=period&sort[0][direction]=desc&length=12&api_key=YOUR_EIA_API_KEY",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        32,
        19360
      ],
      "id": "abd5abe7-bba4-43a4-b75d-47f6e0606c83",
      "name": "oil, gasoline, distillate stocks"
    },
    {
      "parameters": {
        "url": "https://api.eia.gov/v2/petroleum/sum/sndw/data/",
        "sendQuery": true,
        "queryParameters": {
          "parameters": [
            {
              "name": "api_key",
              "value": "i4TSlxsBitoNAp2jkQAbGOHcHz9XEgFlYXTxpeBf"
            },
            {
              "name": "frequency",
              "value": "weekly"
            },
            {
              "name": "data[0]",
              "value": "value"
            },
            {
              "name": "facets[series][]",
              "value": "WCRFPUS2"
            },
            {
              "name": "sort[0][column]",
              "value": "period"
            },
            {
              "name": "sort[0][direction]",
              "value": "desc"
            },
            {
              "name": "length",
              "value": "6"
            }
          ]
        },
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        32,
        19520
      ],
      "id": "626536b5-e75e-4b65-a3ad-947aa332eb4e",
      "name": "oil production"
    },
    {
      "parameters": {
        "url": "https://publicreporting.cftc.gov/resource/6dca-aqww.json",
        "sendQuery": true,
        "queryParameters": {
          "parameters": [
            {
              "name": "$select",
              "value": "report_date_as_yyyy_mm_dd,cftc_contract_market_code,market_and_exchange_names,noncomm_positions_long_all,noncomm_positions_short_all,comm_positions_long_all,comm_positions_short_all,change_in_noncomm_long_all,change_in_noncomm_short_all,change_in_comm_long_all,change_in_comm_short_all"
            },
            {
              "name": "$where",
              "value": "=cftc_contract_market_code in('13874A','099741','043602','088691','067651','1170E1','090741','085692','001602','002602','005602','023651','092741','096742','097741') AND report_date_as_yyyy_mm_dd >= '{{ $now.minus({ days: 14 }).toFormat('yyyy-MM-dd') }}T00:00:00.000'"
            },
            {
              "name": "$order",
              "value": "report_date_as_yyyy_mm_dd DESC"
            },
            {
              "name": "$limit",
              "value": "60"
            }
          ]
        },
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        32,
        19696
      ],
      "id": "8998ddc9-4a42-44d5-810d-75aa4cf02213",
      "name": "COT (15)"
    },
    {
      "parameters": {
        "jsCode": "// 1. SETTINGS: CFTC contract code -> short name used in the output\nconst CONTRACTS = {\n  '13874A': 'SP500',\n  '099741': 'EURUSD',\n  '043602': 'US10Y',\n  '088691': 'GOLD',\n  '067651': 'CRUDE',\n  '1170E1': 'VIX',\n  '090741': 'CADUSD',\n  '085692': 'COPPER',\n  '001602': 'WHEAT',\n  '002602': 'CORN',\n  '005602': 'SOYBEANS',\n  '023651': 'NATGAS',\n  '092741': 'CHF',\n  '096742': 'GBP',\n  '097741': 'JPY'\n};\n\n// 2. READ THE ROWS\nconst rows = $input.all().map(i => i.json).filter(r => r && r.cftc_contract_market_code);\nif (rows.length === 0) throw new Error('No COT rows returned. Check the URL, the $where filter and the date window.');\n\nconst num = (v) => { const n = Number(v); return v === null || v === undefined || v === '' || !Number.isFinite(n) ? null : n; };\nconst day = (r) => String(r.report_date_as_yyyy_mm_dd).slice(0, 10);\n\n// 3. GROUP BY CONTRACT, NEWEST REPORT FIRST\nconst byCode = {};\nrows.forEach(r => { (byCode[r.cftc_contract_market_code] = byCode[r.cftc_contract_market_code] || []).push(r); });\nObject.values(byCode).forEach(list => list.sort((a, b) => (day(a) < day(b) ? 1 : -1)));\nconst newest = rows.map(day).sort().pop();\n\n// 4. WHICH REPORT DATE SHOULD WE EXPECT? (THE LATEST TUESDAY IN ZURICH TIME)\nconst todayStr = new Date().toLocaleDateString('sv-SE', { timeZone: 'Europe/Zurich' });\nconst today = new Date(todayStr + 'T00:00:00Z');\nconst back = (today.getUTCDay() - 2 + 7) % 7;\nconst expected = new Date(today.getTime() - back * 86400000).toISOString().slice(0, 10);\n\n// 5. THE FOUR NUMBERS PER CONTRACT\nconst out = {};\nconst warnings = [];\n\nfor (const [code, key] of Object.entries(CONTRACTS)) {\n  const list = byCode[code];\n  const cur = list && list.find(r => day(r) === newest);\n  if (!cur) {\n    out[key] = null;\n    warnings.push(key + ' (' + code + '): no row for ' + newest + '.');\n    continue;\n  }\n\n  const cl = num(cur.comm_positions_long_all),     cs = num(cur.comm_positions_short_all);\n  const nl = num(cur.noncomm_positions_long_all),  ns = num(cur.noncomm_positions_short_all);\n  const dcl = num(cur.change_in_comm_long_all),    dcs = num(cur.change_in_comm_short_all);\n  const dnl = num(cur.change_in_noncomm_long_all), dns = num(cur.change_in_noncomm_short_all);\n\n  if ([cl, cs, nl, ns, dcl, dcs, dnl, dns].some(v => v === null)) {\n    out[key] = null;\n    warnings.push(key + ' (' + code + '): a position or change field is missing.');\n    continue;\n  }\n\n  out[key] = {\n    commercial_net: cl - cs,\n    noncommercial_net: nl - ns,\n    commercial_net_change: dcl - dcs,\n    noncommercial_net_change: dnl - dns,\n    market: cur.market_and_exchange_names\n  };\n\n  // 6. CROSS-CHECK AGAINST THE REPORT ONE WEEK EARLIER (WHEN IT IS IN THE DATA)\n  const prev = list.find(r => day(r) < newest);\n  if (prev && (Date.parse(newest) - Date.parse(day(prev))) / 86400000 === 7) {\n    const pcl = num(prev.comm_positions_long_all), pcs = num(prev.comm_positions_short_all);\n    const pnl = num(prev.noncomm_positions_long_all), pns = num(prev.noncomm_positions_short_all);\n    if ([pcl, pcs, pnl, pns].every(v => v !== null)) {\n      if ((cl - cs) - (pcl - pcs) !== out[key].commercial_net_change) warnings.push(key + ': commercial change does not match the two reports.');\n      if ((nl - ns) - (pnl - pns) !== out[key].noncommercial_net_change) warnings.push(key + ': non-commercial change does not match the two reports.');\n    }\n  }\n}\n\n// 7. FRESHNESS WARNING\nconst newData = newest >= expected;\nif (!newData) warnings.push('No new report yet: newest is ' + newest + ', expected ' + expected + ' (release delay or run too early).');\n\n// 8. RETURN (nested under one key so it cannot overwrite other fields)\nreturn [{ json: { cot: {\n  report_date: newest,\n  expected_report_date: expected,\n  new_data: newData,\n  contracts: out,\n  warnings: warnings.join(' | ')\n} } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        176,
        19696
      ],
      "id": "78729ad2-0ba8-493c-88d7-80006582f67f",
      "name": "COT calculator"
    },
    {
      "parameters": {
        "numberInputs": 6
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        448,
        19152
      ],
      "id": "cb409a7f-b93f-4cd9-bc65-cc58167c6aa5",
      "name": "Merge13"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/EURCHF=X?range=1y&interval=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        1968
      ],
      "id": "9cd57b83-7b99-43d5-8ec2-91c4f225abee",
      "name": "EUR/CHF"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/AUDJPY=X?range=1y&interval=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        2096
      ],
      "id": "241d52ab-a2ae-48ba-b47e-9f90f3f47178",
      "name": "AUD/JPY"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/ALI=F?range=1y&interval=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        2240
      ],
      "id": "c3fbcaf7-f827-40ee-a41f-7c0864178524",
      "name": "aluminium"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/ZS=F?range=1y&interval=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        2384
      ],
      "id": "5e8da891-9da2-4acc-bc6f-b62445438665",
      "name": "soybeans"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/TTF=F?period1=1762473600&period2=1794009600&interval=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        64,
        1824
      ],
      "id": "057b241b-2dc1-444d-96c5-e6f2f8b5f6a6",
      "name": "natural Gas"
    },
    {
      "parameters": {
        "jsCode": "const res = $input.first().json;\nconst meta = res?.chart?.result?.[0]?.meta;\nif (!meta) throw new Error('TTF: no meta in Yahoo reply: ' + JSON.stringify(res).slice(0, 300));\n\nconst price = meta.regularMarketPrice;\nconst prev = meta.chartPreviousClose;\nconst hi = meta.fiftyTwoWeekHigh;\nconst lo = meta.fiftyTwoWeekLow;\nif ([price, prev, hi, lo].some(v => typeof v !== 'number')) {\n  throw new Error('TTF: missing field. price=' + price + ' prev=' + prev + ' hi=' + hi + ' lo=' + lo);\n}\nif (meta.currency !== 'EUR') throw new Error('TTF: unexpected currency ' + meta.currency);\n\nconst round = (v, d) => Math.round(v * 10 ** d) / 10 ** d;\nconst dayChangePct = (price / prev - 1) * 100;\nconst rangePosPct = hi > lo ? (price - lo) / (hi - lo) * 100 : null;\n\nlet daySignal = 'NOISE';\nconst a = Math.abs(dayChangePct);\nif (a >= 10) daySignal = 'SIGNIFICANT';\nelse if (a >= 5) daySignal = 'NOTABLE';\n\nlet rangeSignal = 'NOISE';\nif (rangePosPct >= 95) rangeSignal = 'SIGNIFICANT';\nelse if (rangePosPct >= 85) rangeSignal = 'NOTABLE';\nelse if (rangePosPct <= 15) rangeSignal = 'LOW (gas collapsing)';\n\nconst asOf = new Date(meta.regularMarketTime * 1000).toISOString().slice(0, 10);\n\nconst line = `TTF ${round(price, 2)} EUR/MWh | ${dayChangePct >= 0 ? '+' : ''}${round(dayChangePct, 1)}% d/d (${daySignal}) | ${round(rangePosPct, 0)}% of 52w range ${round(lo, 2)}-${round(hi, 2)} (${rangeSignal}) | as of ${asOf}`;\n\nreturn [{\n  json: {\n    ttf_gas: {\n      as_of: asOf,\n      price_eur_mwh: round(price, 2),\n      prev_close: round(prev, 2),\n      day_change_pct: round(dayChangePct, 1),\n      day_signal: daySignal,\n      range_52w_low: round(lo, 2),\n      range_52w_high: round(hi, 2),\n      range_position_pct: round(rangePosPct, 0),\n      range_signal: rangeSignal,\n      line\n    }\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        208,
        1824
      ],
      "id": "23803d44-d8a9-43b0-9f55-b21102536f7c",
      "name": "Gas calculator"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/EURCHF=X?range=1y&interval=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        96,
        3232
      ],
      "id": "f9d1d050-40df-40da-b399-b8bc097de2e9",
      "name": "EUR/CHF1"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/AUDJPY=X?range=1y&interval=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        96,
        3360
      ],
      "id": "b4a0bc85-3230-44d4-aaaf-c5da8a0ac60d",
      "name": "AUD/JPY1"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/ALI=F?range=1y&interval=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        96,
        3504
      ],
      "id": "b1787d7d-104c-44c8-89db-b8b2d2d96264",
      "name": "aluminium1"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/ZS=F?range=1y&interval=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        96,
        3648
      ],
      "id": "39c5872e-fc5f-4f55-91e4-e8a7a817b880",
      "name": "soybeans1"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/TTF=F?period1=1762473600&period2=1794009600&interval=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        96,
        3088
      ],
      "id": "0d87f62e-f44e-4614-8135-d0a12e8a27d6",
      "name": "natural Gas1"
    },
    {
      "parameters": {
        "jsCode": "const res = $input.first().json;\nconst meta = res?.chart?.result?.[0]?.meta;\nif (!meta) throw new Error('TTF: no meta in Yahoo reply: ' + JSON.stringify(res).slice(0, 300));\n\nconst price = meta.regularMarketPrice;\nconst prev = meta.chartPreviousClose;\nconst hi = meta.fiftyTwoWeekHigh;\nconst lo = meta.fiftyTwoWeekLow;\nif ([price, prev, hi, lo].some(v => typeof v !== 'number')) {\n  throw new Error('TTF: missing field. price=' + price + ' prev=' + prev + ' hi=' + hi + ' lo=' + lo);\n}\nif (meta.currency !== 'EUR') throw new Error('TTF: unexpected currency ' + meta.currency);\n\nconst round = (v, d) => Math.round(v * 10 ** d) / 10 ** d;\nconst dayChangePct = (price / prev - 1) * 100;\nconst rangePosPct = hi > lo ? (price - lo) / (hi - lo) * 100 : null;\n\nlet daySignal = 'NOISE';\nconst a = Math.abs(dayChangePct);\nif (a >= 10) daySignal = 'SIGNIFICANT';\nelse if (a >= 5) daySignal = 'NOTABLE';\n\nlet rangeSignal = 'NOISE';\nif (rangePosPct >= 95) rangeSignal = 'SIGNIFICANT';\nelse if (rangePosPct >= 85) rangeSignal = 'NOTABLE';\nelse if (rangePosPct <= 15) rangeSignal = 'LOW (gas collapsing)';\n\nconst asOf = new Date(meta.regularMarketTime * 1000).toISOString().slice(0, 10);\n\nconst line = `TTF ${round(price, 2)} EUR/MWh | ${dayChangePct >= 0 ? '+' : ''}${round(dayChangePct, 1)}% d/d (${daySignal}) | ${round(rangePosPct, 0)}% of 52w range ${round(lo, 2)}-${round(hi, 2)} (${rangeSignal}) | as of ${asOf}`;\n\nreturn [{\n  json: {\n    ttf_gas: {\n      as_of: asOf,\n      price_eur_mwh: round(price, 2),\n      prev_close: round(prev, 2),\n      day_change_pct: round(dayChangePct, 1),\n      day_signal: daySignal,\n      range_52w_low: round(lo, 2),\n      range_52w_high: round(hi, 2),\n      range_position_pct: round(rangePosPct, 0),\n      range_signal: rangeSignal,\n      line\n    }\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        240,
        3088
      ],
      "id": "39015229-eab1-45fd-be51-5be3a9be84ec",
      "name": "Gas calculator1"
    },
    {
      "parameters": {
        "jsCode": "const symbols = {\n  gold: 'GC=F',\n  crude_oil: 'CL=F',\n  copper: 'HG=F',\n  wheat: 'ZW=F',\n  corn: 'ZC=F'\n};\n\nconst results = {};\n\nawait Promise.all(\n  Object.entries(symbols).map(async function(entry) {\n    const name = entry[0];\n    const symbol = entry[1];\n    \n    const response = await this.helpers.httpRequest({\n      method: 'GET',\n      url: 'https://query1.finance.yahoo.com/v8/finance/chart/' + symbol + '?interval=1d&range=5y'\n    });\n    \n    const meta = response.chart.result[0].meta;\n    const closes = response.chart.result[0].indicators.quote[0].close\n      .filter(function(v) { return v !== null; });\n    \n    const current = meta.regularMarketPrice;\n    const weekAgo = closes[closes.length - 6] || null;\n    const monthAgo = closes[closes.length - 22] || null;\n    const yearAgo = closes[closes.length - 253] || null;\n    \n    const avg5y = closes.reduce(function(a, b) {\n      return a + b;\n    }, 0) / closes.length;\n    \n    const devFromAvg = ((current - avg5y) / avg5y * 100).toFixed(1);\n    \n    results[name] = {\n      current: current,\n      weekAgo: weekAgo ? weekAgo.toFixed(3) : null,\n      monthAgo: monthAgo ? monthAgo.toFixed(3) : null,\n      yearAgo: yearAgo ? yearAgo.toFixed(3) : null,\n      avg5y: avg5y.toFixed(3),\n      devFromAvg: devFromAvg + '%'\n    };\n  }.bind(this))\n);\n\nresults.oil_gold_ratio = (results.crude_oil.current / results.gold.current).toFixed(4);\nresults.copper_gold_ratio = (results.copper.current / results.gold.current).toFixed(4);\nresults.wheat_corn_spread = (results.wheat.current - results.corn.current).toFixed(2);\n\nreturn [{ json: results }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        64,
        2528
      ],
      "id": "d2900b4f-406d-4d37-8536-4d485cca749c",
      "name": "Code in JavaScript8",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "numberInputs": 6
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        400,
        2080
      ],
      "id": "83548183-a72e-4940-a238-da6fa3d9a21e",
      "name": "Merge31"
    },
    {
      "parameters": {
        "numberInputs": 5
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        384,
        3376
      ],
      "id": "a53f9e15-ac10-4fb5-a9a5-7b875dbf4776",
      "name": "Merge32"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/%5ESTOXX50E?range=1y&interval=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        14992
      ],
      "id": "a87f1c64-c82a-4511-baa3-62675eadfc6f",
      "name": "Euro stocks"
    },
    {
      "parameters": {
        "url": "https://query1.finance.yahoo.com/v8/finance/chart/BNKE.PA?range=1y&interval=1d",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        15168
      ],
      "id": "390ce4b8-7064-426f-a37b-b50266ab160c",
      "name": "Euro banks"
    },
    {
      "parameters": {
        "jsCode": "// 1. SETTINGS\nconst BANKS_NODE = 'Euro banks';\nconst INDEX_NODE = 'Euro stocks';\nconst WATCH_Z = -1, STRESS_Z = -1.5, EXTREME_Z = -2.5;\nconst WATCH_MONTH = -4, FAST_FALL_MONTH = -8;\nconst SPLIT_TRIGGER = 3;\nconst COMMON_SPLITS = [2, 3, 4, 5, 8, 10, 20, 25, 40, 50, 80, 100, 200, 250, 500, 1000];\nconst adjustments = [];\n\n// 2. SNAP A JUMP TO THE NEAREST STANDARD SPLIT RATIO\nconst snap = (x, label, date) => {\n  let best = COMMON_SPLITS[0];\n  COMMON_SPLITS.forEach(c => {\n    if (Math.abs(Math.log(x / c)) < Math.abs(Math.log(x / best))) best = c;\n  });\n  if (Math.abs(Math.log(x / best)) > 0.1) {\n    throw new Error(label + ': price changed ' + x.toFixed(2) + 'x on ' + date + ', which is not a standard split ratio. Check the ticker.');\n  }\n  return best;\n};\n\n// 3. LOAD ONE SERIES AND REMOVE SPLIT BREAKS\nconst load = (nodeName) => {\n  const result = $(nodeName).first().json.chart?.result?.[0];\n  if (!result) throw new Error(nodeName + ': no data returned. Check the ticker in the URL.');\n  const adj = result.indicators.adjclose?.[0]?.adjclose;\n  const prices = adj || result.indicators.quote[0].close;\n\n  const days = [];\n  result.timestamp.forEach((t, i) => {\n    if (prices[i] != null) days.push({ d: new Date(t * 1000).toISOString().slice(0, 10), p: prices[i] });\n  });\n  days.sort((a, b) => (a.d < b.d ? -1 : 1));\n\n  for (let i = 1; i < days.length; i++) {\n    const drop = days[i - 1].p / days[i].p;\n    if (drop >= SPLIT_TRIGGER || drop <= 1 / SPLIT_TRIGGER) {\n      const forward = drop > 1;\n      const factor = snap(forward ? drop : 1 / drop, nodeName, days[i].d);\n      for (let j = 0; j < i; j++) days[j].p = forward ? days[j].p / factor : days[j].p * factor;\n      adjustments.push(result.meta.symbol + ': ' + (forward ? '' : 'reverse ') + factor + ':1 split on ' + days[i].d + ', older prices rescaled');\n    }\n  }\n  return new Map(days.map(x => [x.d, x.p]));\n};\n\n// 4. KEEP ONLY DAYS BOTH MARKETS TRADED\nconst banks = load(BANKS_NODE);\nconst broad = load(INDEX_NODE);\nconst dates = [...banks.keys()].filter(d => broad.has(d)).sort();\nif (dates.length < 60) throw new Error('Too few overlapping days: ' + dates.length);\n\n// 5. RATIO + SAFETY CHECK\nconst ratio = dates.map(d => banks.get(d) / broad.get(d));\nfor (let i = 1; i < ratio.length; i++) {\n  const jump = Math.abs(ratio[i] / ratio[i - 1] - 1);\n  if (jump > 0.15) throw new Error('Ratio moved ' + (jump * 100).toFixed(0) + '% in one day on ' + dates[i] + '. Check both tickers.');\n}\nconst back = (n) => ratio[Math.max(0, ratio.length - 1 - n)];\nconst current = back(0), weekAgo = back(5), monthAgo = back(21);\n\n// 6. LONG-RUN AVERAGE AND SPREAD\nconst recent = ratio.slice(-252);\nconst avg = recent.reduce((a, b) => a + b, 0) / recent.length;\nconst sd = Math.sqrt(recent.reduce((a, b) => a + (b - avg) ** 2, 0) / recent.length);\n\n// 7. CHANGES, SIGNAL, NOTE\nconst weekChange = (current / weekAgo - 1) * 100;\nconst monthChange = (current / monthAgo - 1) * 100;\nconst devFromAvg = (current / avg - 1) * 100;\nconst z = sd ? (current - avg) / sd : 0;\n\nlet signal = 'NORMAL';\nif ((z <= STRESS_Z && monthChange <= WATCH_MONTH) || z <= EXTREME_Z) signal = 'STRESS';\nelse if (z <= WATCH_Z || monthChange <= FAST_FALL_MONTH) signal = 'WATCH';\n\nconst direction = monthChange > 1 ? 'banks outperforming'\n  : monthChange < -1 ? 'banks underperforming' : 'flat';\n\nconst asOf = dates[dates.length - 1];\nconst stale = (Date.now() - new Date(asOf).getTime()) / 86400000 > 5;\nconst stressNote = signal === 'NORMAL' ? '' :\n  'Ratio ' + (monthChange < 0 ? 'down ' : 'up ') + Math.abs(monthChange).toFixed(1) + '% over 1 month, '\n  + (z >= -1 ? 'but still near its 1-year average' : 'now below its 1-year average')\n  + ' (z-score ' + z.toFixed(2) + '). Cross-check against the BTP-Bund spread before calling it bank stress.';\n\n// 8. RETURN (nested under one key)\nreturn [{ json: { eu_bank_stress: {\n  label: 'Euro Stoxx Banks / Euro Stoxx 50',\n  as_of: asOf, stale,\n  current: +current.toFixed(6), weekAgo: +weekAgo.toFixed(6), monthAgo: +monthAgo.toFixed(6), avg_1y: +avg.toFixed(6),\n  devFromAvg_pct: +devFromAvg.toFixed(1), weekChange_pct: +weekChange.toFixed(1), monthChange_pct: +monthChange.toFixed(1),\n  zScore: +z.toFixed(2), direction, signal, stressNote,\n  data_warning: adjustments.join('; '), data_points: dates.length\n} } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        416,
        15072
      ],
      "id": "b1ddd571-1ece-4a91-81fa-80074e0492cc",
      "name": "Euro stock stress searcher"
    },
    {
      "parameters": {
        "url": "https://www.mof.go.jp/jgbs/reference/interest_rate/data/jgbcm_all.csv",
        "options": {
          "response": {
            "response": {
              "responseFormat": "text"
            }
          }
        }
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        15344
      ],
      "id": "e5eba8b8-8091-498b-94db-aa375e0bdfe2",
      "name": "history 10Y Japan"
    },
    {
      "parameters": {
        "url": "https://www.mof.go.jp/english/policy/jgbs/reference/interest_rate/jgbcme.csv",
        "options": {
          "response": {
            "response": {
              "responseFormat": "text"
            }
          }
        }
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        15552
      ],
      "id": "e186d016-d3d1-4986-a630-b6d7d9796e80",
      "name": "current 10Y Japan"
    },
    {
      "parameters": {
        "jsCode": "// 1. SETTINGS: your two HTTP node names, exactly as on the canvas\nconst HISTORY_NODE = 'history 10Y Japan';\nconst CURRENT_NODE = 'current 10Y Japan';\nconst TENOR_COLUMN = 10;          // after the date: 1Y,2Y ... 10Y\nconst MAX_GAP_DAYS = 10;          // longest normal break (holidays)\n\n// 2. DATE PARSER: handles 2026/10/29 and era dates like R8.9.30, H30.1.4, S49.9.24\nconst ERA_OFFSET = { S: 1925, H: 1988, R: 2018 };\n\nconst parseDate = (text) => {\n  const t = (text || '').trim();\n  let m = t.match(/^(\\d{4})\\/(\\d{1,2})\\/(\\d{1,2})$/);\n  if (m) return Date.UTC(+m[1], +m[2] - 1, +m[3]);\n  m = t.match(/^([SHR])(\\d+)\\.(\\d{1,2})\\.(\\d{1,2})$/);\n  if (m) return Date.UTC(ERA_OFFSET[m[1]] + +m[2], +m[3] - 1, +m[4]);\n  return null;\n};\n\n// 3. READ BOTH FILES INTO ONE DATE-KEYED MAP (current file wins on overlap)\nconst byDate = new Map();\nconst counts = {};\n\nfor (const name of [HISTORY_NODE, CURRENT_NODE]) {\n  const csv = $(name).first().json.data;\n  if (!csv) throw new Error(name + ': no text in field \"data\". Set Response Format to Text.');\n  counts[name] = 0;\n  for (const line of csv.split(/\\r?\\n|\\\\n/)) {\n    const p = line.split(',');\n    const ts = parseDate(p[0]);\n    if (ts === null) continue;\n    const v = parseFloat(p[TENOR_COLUMN]);\n    if (isNaN(v)) continue;\n    byDate.set(new Date(ts).toISOString().slice(0, 10), v);\n    counts[name]++;\n  }\n}\n\nconst rows = [...byDate.entries()]\n  .map(([date, v]) => ({ date, v }))\n  .sort((a, b) => (a.date < b.date ? -1 : 1));\n\nif (counts[HISTORY_NODE] < 1000) throw new Error('History file gave only ' + counts[HISTORY_NODE] + ' rows.');\nif (counts[CURRENT_NODE] < 5) throw new Error('Current file gave only ' + counts[CURRENT_NODE] + ' rows.');\n\n// 4. GAP CHECK ON THE MOST RECENT TRADING DAYS\nconst recent = rows.slice(-60);\nfor (let i = 1; i < recent.length; i++) {\n  const gap = (new Date(recent[i].date) - new Date(recent[i - 1].date)) / 86400000;\n  if (gap > MAX_GAP_DAYS) {\n    throw new Error('Data gap of ' + gap + ' days between ' + recent[i - 1].date + ' and ' + recent[i].date\n      + '. A month is probably missing from both files.');\n  }\n}\n\n// 5. REFERENCE POINTS AND CHANGES\nconst at = (n) => rows[Math.max(0, rows.length - 1 - n)].v;\nconst current = at(0), weekAgo = at(5), monthAgo = at(21);\nif (current <= 0 || current > 10) throw new Error('10Y value ' + current + ' looks wrong. Check the column.');\n\nconst weekChange = current - weekAgo;\nconst monthChange = current - monthAgo;\n\n// 6. SIGNAL (same thresholds as the Bund rule)\nconst w = Math.abs(weekChange);\nconst signal = w > 0.20 ? 'SIGNIFICANT' : w >= 0.10 ? 'NOTABLE' : 'NOISE';\nconst direction = weekChange > 0.02 ? 'rising' : weekChange < -0.02 ? 'falling' : 'flat';\n\nconst asOf = rows[rows.length - 1].date;\nconst stale = (Date.now() - new Date(asOf).getTime()) / 86400000 > 7;\n\n// 7. RETURN (nested under one key so the merge step cannot overwrite other composites)\nreturn [{ json: { jgb_10y: {\n  label: 'Japan 10Y JGB yield',\n  as_of: asOf,\n  stale,\n  current_pct: +current.toFixed(3),\n  weekAgo_pct: +weekAgo.toFixed(3),\n  monthAgo_pct: +monthAgo.toFixed(3),\n  weekChange_pp: +weekChange.toFixed(3),\n  monthChange_pp: +monthChange.toFixed(3),\n  yearAgo_pct: rows.length > 252 ? +at(252).toFixed(3) : null,\n  direction,\n  signal,\n  data_points: rows.length\n} } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        416,
        15456
      ],
      "id": "49a2b8d3-6c3d-4a86-af76-524e55ae8f02",
      "name": "10Y Japan calculation"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=BAMLHE00EHYIOAS&api_key=YOUR_FRED_API_KEY&file_type=json&sort_order=desc&limit=1300",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        14848
      ],
      "id": "a7bc691b-8878-43b9-9e1c-96e8b2f0f93d",
      "name": "iTraxx Euro HY credit",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "// Euro HY OAS (proxy for iTraxx Crossover), FRED BAMLHE00EHYIOAS\nconst items = $input.all().map(i => i.json);\nlet obs = [];\nfor (const j of items) {\n  if (Array.isArray(j.observations)) obs.push(...j.observations);\n  else if (j.date !== undefined && j.value !== undefined) obs.push(j);\n}\nobs = obs\n  .filter(o => o.value !== '.' && o.value !== null && o.value !== '' && !isNaN(parseFloat(o.value)))\n  .map(o => ({ t: new Date(o.date + 'T00:00:00Z').getTime(), date: o.date, v: parseFloat(o.value) * 100 })) // percent -> bps\n  .sort((a, b) => a.t - b.t);\n\nif (obs.length < 300) throw new Error('OAS: too few observations: ' + obs.length);\n\nconst DAY = 86400000;\nconst last = obs[obs.length - 1];\nconst ageDays = Math.round((Date.now() - last.t) / DAY);\n\n// last observation on or before (latest date - n days)\nconst at = n => {\n  const target = last.t - n * DAY;\n  for (let i = obs.length - 1; i >= 0; i--) if (obs[i].t <= target) return obs[i];\n  return null;\n};\nconst r = (x, d = 0) => x === null ? null : Math.round(x * 10 ** d) / 10 ** d;\n\nconst lags = { week: 7, month: 30, three_months: 91, six_months: 182, year: 365 };\nconst ago = {};\nfor (const [k, n] of Object.entries(lags)) {\n  const o = at(n);\n  ago[k] = o ? { date: o.date, bps: r(o.v), change_bps: r(last.v - o.v) } : null;\n}\n\n// statistics\nconst stats = arr => {\n  const m = arr.reduce((a, b) => a + b, 0) / arr.length;\n  const sd = Math.sqrt(arr.reduce((a, b) => a + (b - m) ** 2, 0) / arr.length);\n  return { m, sd };\n};\nconst y1 = obs.filter(o => o.t >= last.t - 365 * DAY).map(o => o.v);\nconst s1 = stats(y1);\nconst all = obs.map(o => o.v);\nconst s5 = stats(all);\nconst z1 = s1.sd > 0 ? (last.v - s1.m) / s1.sd : 0;\nconst z5 = s5.sd > 0 ? (last.v - s5.m) / s5.sd : 0;\nconst pct5 = all.filter(v => v <= last.v).length / all.length * 100;\n\n// self-calibrated weekly-change thresholds from the full history\nconst weekly = [];\nfor (const o of obs) {\n  const p = (() => {\n    const target = o.t - 7 * DAY;\n    let lo = 0, hi = obs.length - 1, res = null;\n    while (lo <= hi) { const mid = (lo + hi) >> 1; if (obs[mid].t <= target) { res = obs[mid]; lo = mid + 1; } else hi = mid - 1; }\n    return res;\n  })();\n  if (p) weekly.push(Math.abs(o.v - p.v));\n}\nweekly.sort((a, b) => a - b);\nconst q = p => weekly[Math.min(weekly.length - 1, Math.floor(p * weekly.length))];\nconst notable = q(0.75), significant = q(0.90);\n\nconst wk = ago.week ? ago.week.change_bps : 0;\nlet weekSignal = 'NOISE';\nif (Math.abs(wk) >= significant) weekSignal = 'SIGNIFICANT';\nelse if (Math.abs(wk) >= notable) weekSignal = 'NOTABLE';\n\nlet levelSignal = 'NORMAL';\nif (z1 >= 2 && pct5 >= 90) levelSignal = 'SIGNIFICANT (wide)';\nelse if (z1 >= 1.5 && pct5 >= 75) levelSignal = 'NOTABLE (wide)';\nelse if (z1 >= 2) levelSignal = 'ELEVATED vs 1y only';\nelse if (z1 <= -1.5) levelSignal = 'TIGHT';\n\nconst dir = wk > 0 ? 'wider (stress up)' : wk < 0 ? 'tighter (stress down)' : 'unchanged';\n\nreturn [{\n  json: {\n    euro_hy_oas: {\n      note: 'ICE BofA Euro High Yield OAS, proxy for iTraxx Crossover (levels differ from the index)',\n      as_of: last.date,\n      stale_days: ageDays,\n      stale_warning: ageDays > 5,\n      current_bps: r(last.v),\n      ago,\n      week_signal: weekSignal,\n      week_direction: dir,\n      week_thresholds_bps: { notable: r(notable), significant: r(significant) },\n      z_1y: r(z1, 2),\n      z_5y: r(z5, 2),\n      percentile_5y: r(pct5),\n      range_1y_bps: { low: r(Math.min(...y1)), high: r(Math.max(...y1)) },\n      level_signal: levelSignal\n    }\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        14848
      ],
      "id": "80592606-b48e-4c83-b05c-1f06cf8f3767",
      "name": "Euro HY credit"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=DTWEXEMEGS&api_key=YOUR_FRED_API_KEY&file_type=json&sort_order=desc&limit=1500",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        14720
      ],
      "id": "e82e9676-efb1-4fc0-9c66-69320924b9eb",
      "name": "EM broad dollar index",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "// EM broad dollar index, FRED DTWEXEMEGS (higher = stronger USD vs EM currencies)\nconst items = $input.all().map(i => i.json);\nlet obs = [];\nfor (const j of items) {\n  if (Array.isArray(j.observations)) obs.push(...j.observations);\n  else if (j.date !== undefined && j.value !== undefined) obs.push(j);\n}\nobs = obs\n  .filter(o => o.value !== '.' && o.value !== null && o.value !== '' && !isNaN(parseFloat(o.value)))\n  .map(o => ({ t: new Date(o.date + 'T00:00:00Z').getTime(), date: o.date, v: parseFloat(o.value) }))\n  .sort((a, b) => a.t - b.t);\n\nif (obs.length < 300) throw new Error('EM USD: too few observations: ' + obs.length);\n\nconst DAY = 86400000;\nconst last = obs[obs.length - 1];\nconst ageDays = Math.round((Date.now() - last.t) / DAY);\n\nconst findAtOrBefore = target => {\n  let lo = 0, hi = obs.length - 1, res = null;\n  while (lo <= hi) {\n    const mid = (lo + hi) >> 1;\n    if (obs[mid].t <= target) { res = obs[mid]; lo = mid + 1; } else hi = mid - 1;\n  }\n  return res;\n};\nconst r = (x, d = 2) => x === null ? null : Math.round(x * 10 ** d) / 10 ** d;\n\nconst lags = { week: 7, month: 30, three_months: 91, six_months: 182, year: 365 };\nconst ago = {};\nfor (const [k, n] of Object.entries(lags)) {\n  const o = findAtOrBefore(last.t - n * DAY);\n  ago[k] = o ? { date: o.date, value: r(o.v), change_pct: r((last.v / o.v - 1) * 100) } : null;\n}\n\nconst stats = arr => {\n  const m = arr.reduce((a, b) => a + b, 0) / arr.length;\n  const sd = Math.sqrt(arr.reduce((a, b) => a + (b - m) ** 2, 0) / arr.length);\n  return { m, sd };\n};\nconst y1 = obs.filter(o => o.t >= last.t - 365 * DAY).map(o => o.v);\nconst all = obs.map(o => o.v);\nconst s1 = stats(y1), s5 = stats(all);\nconst z1 = s1.sd > 0 ? (last.v - s1.m) / s1.sd : 0;\nconst z5 = s5.sd > 0 ? (last.v - s5.m) / s5.sd : 0;\nconst pct5 = all.filter(v => v <= last.v).length / all.length * 100;\n\n// self-calibrated weekly % change thresholds (absolute) from the full history\nconst weekly = [];\nfor (const o of obs) {\n  const p = findAtOrBefore(o.t - 7 * DAY);\n  if (p) weekly.push(Math.abs((o.v / p.v - 1) * 100));\n}\nweekly.sort((a, b) => a - b);\nconst q = p => weekly[Math.min(weekly.length - 1, Math.floor(p * weekly.length))];\nconst notable = q(0.75), significant = q(0.90);\n\nconst wk = ago.week ? ago.week.change_pct : 0;\nlet weekSignal = 'NOISE';\nif (Math.abs(wk) >= significant) weekSignal = 'SIGNIFICANT';\nelse if (Math.abs(wk) >= notable) weekSignal = 'NOTABLE';\nconst dir = wk > 0 ? 'USD stronger vs EM (stress up)' : wk < 0 ? 'USD weaker vs EM (stress down)' : 'unchanged';\n\nlet levelSignal = 'NORMAL';\nif (z1 >= 2 && pct5 >= 90) levelSignal = 'SIGNIFICANT (strong USD)';\nelse if (z1 >= 1.5 && pct5 >= 75) levelSignal = 'NOTABLE (strong USD)';\nelse if (z1 >= 2) levelSignal = 'ELEVATED vs 1y only';\nelse if (z1 <= -1.5) levelSignal = 'WEAK USD (EM relief)';\n\nreturn [{\n  json: {\n    em_dollar_index: {\n      as_of: last.date,\n      stale_days: ageDays,\n      stale_warning: ageDays > 5,\n      current: r(last.v),\n      ago,\n      week_signal: weekSignal,\n      week_direction: dir,\n      week_thresholds_pct: { notable: r(notable), significant: r(significant) },\n      z_1y: r(z1),\n      z_5y: r(z5),\n      percentile_5y: r(pct5, 0),\n      range_1y: { low: r(Math.min(...y1)), high: r(Math.max(...y1)) },\n      level_signal: levelSignal\n    }\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        14720
      ],
      "id": "9ef52486-3c69-4c96-b05f-1e3866b13d26",
      "name": "dollar calc"
    },
    {
      "parameters": {
        "url": "https://api.stlouisfed.org/fred/series/observations?series_id=SWPT&api_key=YOUR_FRED_API_KEY&file_type=json&sort_order=desc&limit=260",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        128,
        14576
      ],
      "id": "de064c63-4cdf-424a-8890-873cf6443b22",
      "name": "Fed central bank liquidity swaps",
      "retryOnFail": true,
      "waitBetweenTries": 2000,
      "onError": "continueRegularOutput"
    },
    {
      "parameters": {
        "jsCode": "// Fed central bank liquidity swaps, FRED SWPT (Wednesday level, millions USD)\nconst items = $input.all().map(i => i.json);\nlet obs = [];\nfor (const j of items) {\n  if (Array.isArray(j.observations)) obs.push(...j.observations);\n  else if (j.date !== undefined && j.value !== undefined) obs.push(j);\n}\nobs = obs\n  .filter(o => o.value !== '.' && o.value !== null && o.value !== '' && !isNaN(parseFloat(o.value)))\n  .map(o => ({ t: new Date(o.date + 'T00:00:00Z').getTime(), date: o.date, v: parseFloat(o.value) / 1000 })) // millions -> billions\n  .sort((a, b) => a.t - b.t);\n\nif (obs.length < 50) throw new Error('SWPT: too few observations: ' + obs.length);\n\nconst DAY = 86400000;\nconst last = obs[obs.length - 1];\nconst ageDays = Math.round((Date.now() - last.t) / DAY);\nconst r = (x, d = 2) => x === null ? null : Math.round(x * 10 ** d) / 10 ** d;\n\n// weekly data: step back by number of observations\nconst back = n => (obs.length - 1 - n >= 0 ? obs[obs.length - 1 - n] : null);\nconst ago = {};\nfor (const [k, n] of Object.entries({ week: 1, four_weeks: 4, thirteen_weeks: 13, year: 52 })) {\n  const o = back(n);\n  ago[k] = o ? { date: o.date, billions: r(o.v), change_billions: r(last.v - o.v) } : null;\n}\n\nconst all = obs.map(o => o.v);\nconst max5 = Math.max(...all);\nconst maxObs = obs.find(o => o.v === max5);\nconst y1 = obs.slice(-52).map(o => o.v);\nconst max1 = Math.max(...y1);\nconst weeksAboveFloor = y1.filter(v => v >= 0.1).length;\n\nconst wkChange = ago.week ? ago.week.change_billions : 0;\nconst NOISE_FLOOR = 0.3;\n\n// level signal (USD billions outstanding)\nlet levelSignal = 'NOISE';\nif (last.v >= 5) levelSignal = 'SIGNIFICANT';\nelse if (last.v >= 1) levelSignal = 'NOTABLE';\nelse if (last.v >= NOISE_FLOOR) levelSignal = 'MINOR (above floor)';\n\n// weekly change signal\nlet weekSignal = 'NOISE';\nif (wkChange >= 2) weekSignal = 'SIGNIFICANT';\nelse if (wkChange >= 0.5) weekSignal = 'NOTABLE';\nelse if (wkChange <= -2) weekSignal = 'SIGNIFICANT (unwind)';\nelse if (wkChange <= -0.5) weekSignal = 'NOTABLE (unwind)';\n\nconst dir = wkChange > NOISE_FLOOR ? 'drawing more dollars (stress up)'\n  : wkChange < -NOISE_FLOOR ? 'repaying (stress down)' : 'unchanged';\n\nreturn [{\n  json: {\n    fed_swaps: {\n      as_of: last.date,\n      stale_days: ageDays,\n      stale_warning: ageDays > 10,\n      current_billions: r(last.v),\n      ago,\n      week_signal: weekSignal,\n      week_direction: dir,\n      level_signal: levelSignal,\n      max_1y_billions: r(max1),\n      weeks_above_floor_1y: weeksAboveFloor,\n      max_5y_billions: r(max5),\n      max_5y_date: maxObs ? maxObs.date : null,\n      thresholds: {\n        noise_floor_billions: NOISE_FLOOR,\n        level_notable: 1, level_significant: 5,\n        week_notable: 0.5, week_significant: 2\n      }\n    }\n  }\n}];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        288,
        14576
      ],
      "id": "cdb798a5-cfe9-44c6-bb2f-9854df63ed30",
      "name": "Fed central bank liquidity swap"
    },
    {
      "parameters": {
        "url": "https://data-api.ecb.europa.eu/service/data/CISS/D.U2.Z0Z.4F.EC.SS_CIN.IDX?lastNObservations=1300&format=jsondata",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        15696
      ],
      "id": "a7bd0b72-3ef0-4814-8f04-9f511fe2f981",
      "name": "Euro composite index"
    },
    {
      "parameters": {
        "jsCode": "// ===== CONFIG: change only this block per node =====\nconst CONFIG = {\n  key: 'ecb_ciss',            // name of the output object\n  label: 'ECB CISS (systemic stress index, 0-1, higher = more stress)',\n  mode: 'abs',                // 'abs' = change in points, 'pct' = percent change\n  divisor: 1,                 // 1 for CISS and yield; 1000000 for balance sheet (millions EUR -> trillions)\n  unit: 'index',              // label only\n  digits: 3,                  // rounding of levels\n  staleLimitDays: 7,          // CISS: 7, yield: 7, balance sheet: 12\n  highIsStress: true          // CISS: true; yield and balance sheet: false\n};\n// ===== end CONFIG =====\n\nlet j = $input.first().json;\nif (typeof j.data === 'string') j = JSON.parse(j.data);\nconst root = j.data && j.data.dataSets ? j.data : j;\nconst ds = root.dataSets && root.dataSets[0];\nconst timeVals = root.structure && root.structure.dimensions && root.structure.dimensions.observation\n  && root.structure.dimensions.observation[0] && root.structure.dimensions.observation[0].values;\nif (!ds || !timeVals) throw new Error('ECB: unexpected shape: ' + JSON.stringify(j).slice(0, 300));\n\nconst seriesKeys = Object.keys(ds.series || {});\nif (seriesKeys.length === 0) throw new Error('ECB: no series in reply');\nconst series = ds.series[seriesKeys[0]];\n\nconst toTime = id => {\n  const s = String(id);\n  if (/^\\d{4}-\\d{2}-\\d{2}$/.test(s)) return new Date(s + 'T00:00:00Z').getTime();\n  if (/^\\d{4}-\\d{2}$/.test(s)) return new Date(s + '-01T00:00:00Z').getTime();\n  throw new Error('ECB: unsupported time format: ' + s);\n};\n\nlet obs = [];\nfor (const [idx, arr] of Object.entries(series.observations)) {\n  const tv = timeVals[parseInt(idx, 10)];\n  const raw = Array.isArray(arr) ? arr[0] : arr;\n  if (!tv || raw === null || raw === undefined || isNaN(parseFloat(raw))) continue;\n  obs.push({ t: toTime(tv.id), date: String(tv.id), v: parseFloat(raw) / CONFIG.divisor });\n}\nobs.sort((a, b) => a.t - b.t);\nif (obs.length < 100) throw new Error('ECB: too few observations: ' + obs.length);\n\nconst DAY = 86400000;\nconst last = obs[obs.length - 1];\nconst ageDays = Math.round((Date.now() - last.t) / DAY);\nconst r = (x, d) => x === null ? null : Math.round(x * 10 ** d) / 10 ** d;\n\nconst findAtOrBefore = target => {\n  let lo = 0, hi = obs.length - 1, res = null;\n  while (lo <= hi) {\n    const mid = (lo + hi) >> 1;\n    if (obs[mid].t <= target) { res = obs[mid]; lo = mid + 1; } else hi = mid - 1;\n  }\n  return res;\n};\nconst chg = (cur, prev) => CONFIG.mode === 'pct' ? (cur / prev - 1) * 100 : cur - prev;\n\nconst lags = { week: 7, month: 30, three_months: 91, six_months: 182, year: 365 };\nconst ago = {};\nfor (const [k, n] of Object.entries(lags)) {\n  const o = findAtOrBefore(last.t - n * DAY);\n  ago[k] = o ? { date: o.date, value: r(o.v, CONFIG.digits), change: r(chg(last.v, o.v), 3) } : null;\n}\n\nconst stats = arr => {\n  const m = arr.reduce((a, b) => a + b, 0) / arr.length;\n  const sd = Math.sqrt(arr.reduce((a, b) => a + (b - m) ** 2, 0) / arr.length);\n  return { m, sd };\n};\nconst y1 = obs.filter(o => o.t >= last.t - 365 * DAY).map(o => o.v);\nconst all = obs.map(o => o.v);\nconst s1 = stats(y1), s5 = stats(all);\nconst z1 = s1.sd > 0 ? (last.v - s1.m) / s1.sd : 0;\nconst z5 = s5.sd > 0 ? (last.v - s5.m) / s5.sd : 0;\nconst pct5 = all.filter(v => v <= last.v).length / all.length * 100;\n\n// weekly-change thresholds learned from the full history (absolute change)\nconst weekly = [];\nfor (const o of obs) {\n  const p = findAtOrBefore(o.t - 7 * DAY);\n  if (p && p.t !== o.t) weekly.push(Math.abs(chg(o.v, p.v)));\n}\nweekly.sort((a, b) => a - b);\nconst q = p => weekly[Math.min(weekly.length - 1, Math.floor(p * weekly.length))];\nconst notable = q(0.75), significant = q(0.90);\n\nconst wk = ago.week ? ago.week.change : 0;\nlet weekSignal = 'NOISE';\nif (Math.abs(wk) >= significant) weekSignal = 'SIGNIFICANT';\nelse if (Math.abs(wk) >= notable) weekSignal = 'NOTABLE';\nconst dir = wk > 0 ? 'rising' : wk < 0 ? 'falling' : 'unchanged';\n\nlet levelSignal = 'NORMAL';\nif (z1 >= 2 && pct5 >= 90) levelSignal = 'EXTREME HIGH';\nelse if (z1 >= 1.5 && pct5 >= 75) levelSignal = 'HIGH';\nelse if (z1 <= -2 && pct5 <= 10) levelSignal = 'EXTREME LOW';\nelse if (z1 <= -1.5 && pct5 <= 25) levelSignal = 'LOW';\nelse if (z1 >= 2) levelSignal = 'ELEVATED vs 1y only';\n\nconst out = {\n  label: CONFIG.label,\n  unit: CONFIG.unit,\n  change_unit: CONFIG.mode === 'pct' ? 'percent' : 'points',\n  as_of: last.date,\n  stale_days: ageDays,\n  stale_warning: ageDays > CONFIG.staleLimitDays,\n  current: r(last.v, CONFIG.digits),\n  ago,\n  week_signal: weekSignal,\n  week_direction: dir,\n  week_thresholds: { notable: r(notable, 3), significant: r(significant, 3) },\n  z_1y: r(z1, 2),\n  z_5y: r(z5, 2),\n  percentile_5y: r(pct5, 0),\n  range_1y: { low: r(Math.min(...y1), CONFIG.digits), high: r(Math.max(...y1), CONFIG.digits) },\n  level_signal: levelSignal,\n  stress_reading: CONFIG.highIsStress ? 'high level = stress' : 'level is context only, not a stress gauge'\n};\nreturn [{ json: { [CONFIG.key]: out } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        15696
      ],
      "id": "5bdd667e-379d-4cf4-9bde-baa42ef8f4cb",
      "name": "Euro composite index calc"
    },
    {
      "parameters": {
        "url": "https://data-api.ecb.europa.eu/service/data/YC/B.U2.EUR.4F.G_N_A.SV_C_YM.SR_10Y?lastNObservations=1300&format=jsondata",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        160,
        16048
      ],
      "id": "a1f85d3b-b0f6-488c-a279-099fdd7dfbc2",
      "name": "Euro composite index2"
    },
    {
      "parameters": {
        "jsCode": "// ===== CONFIG: change only this block per node =====\nconst CONFIG = {\n  key: 'ecb_10y_aaa',\n  label: 'Euro area 10Y AAA government yield (%)',\n  mode: 'abs',                // change in percentage points\n  divisor: 1,\n  unit: 'percent',\n  digits: 3,\n  staleLimitDays: 7,\n  highIsStress: false\n};\n// ===== end CONFIG =====\n\nlet j = $input.first().json;\nif (typeof j.data === 'string') j = JSON.parse(j.data);\nconst root = j.data && j.data.dataSets ? j.data : j;\nconst ds = root.dataSets && root.dataSets[0];\nconst timeVals = root.structure && root.structure.dimensions && root.structure.dimensions.observation\n  && root.structure.dimensions.observation[0] && root.structure.dimensions.observation[0].values;\nif (!ds || !timeVals) throw new Error('ECB: unexpected shape: ' + JSON.stringify(j).slice(0, 300));\n\nconst seriesKeys = Object.keys(ds.series || {});\nif (seriesKeys.length === 0) throw new Error('ECB: no series in reply');\nconst series = ds.series[seriesKeys[0]];\n\nconst toTime = id => {\n  const s = String(id);\n  if (/^\\d{4}-\\d{2}-\\d{2}$/.test(s)) return new Date(s + 'T00:00:00Z').getTime();\n  if (/^\\d{4}-\\d{2}$/.test(s)) return new Date(s + '-01T00:00:00Z').getTime();\n  throw new Error('ECB: unsupported time format: ' + s);\n};\n\nlet obs = [];\nfor (const [idx, arr] of Object.entries(series.observations)) {\n  const tv = timeVals[parseInt(idx, 10)];\n  const raw = Array.isArray(arr) ? arr[0] : arr;\n  if (!tv || raw === null || raw === undefined || isNaN(parseFloat(raw))) continue;\n  obs.push({ t: toTime(tv.id), date: String(tv.id), v: parseFloat(raw) / CONFIG.divisor });\n}\nobs.sort((a, b) => a.t - b.t);\nif (obs.length < 100) throw new Error('ECB: too few observations: ' + obs.length);\n\nconst DAY = 86400000;\nconst last = obs[obs.length - 1];\nconst ageDays = Math.round((Date.now() - last.t) / DAY);\nconst r = (x, d) => x === null ? null : Math.round(x * 10 ** d) / 10 ** d;\n\nconst findAtOrBefore = target => {\n  let lo = 0, hi = obs.length - 1, res = null;\n  while (lo <= hi) {\n    const mid = (lo + hi) >> 1;\n    if (obs[mid].t <= target) { res = obs[mid]; lo = mid + 1; } else hi = mid - 1;\n  }\n  return res;\n};\nconst chg = (cur, prev) => CONFIG.mode === 'pct' ? (cur / prev - 1) * 100 : cur - prev;\n\nconst lags = { week: 7, month: 30, three_months: 91, six_months: 182, year: 365 };\nconst ago = {};\nfor (const [k, n] of Object.entries(lags)) {\n  const o = findAtOrBefore(last.t - n * DAY);\n  ago[k] = o ? { date: o.date, value: r(o.v, CONFIG.digits), change: r(chg(last.v, o.v), 3) } : null;\n}\n\nconst stats = arr => {\n  const m = arr.reduce((a, b) => a + b, 0) / arr.length;\n  const sd = Math.sqrt(arr.reduce((a, b) => a + (b - m) ** 2, 0) / arr.length);\n  return { m, sd };\n};\nconst y1 = obs.filter(o => o.t >= last.t - 365 * DAY).map(o => o.v);\nconst all = obs.map(o => o.v);\nconst s1 = stats(y1), s5 = stats(all);\nconst z1 = s1.sd > 0 ? (last.v - s1.m) / s1.sd : 0;\nconst z5 = s5.sd > 0 ? (last.v - s5.m) / s5.sd : 0;\nconst pct5 = all.filter(v => v <= last.v).length / all.length * 100;\n\n// weekly-change thresholds learned from the full history (absolute change)\nconst weekly = [];\nfor (const o of obs) {\n  const p = findAtOrBefore(o.t - 7 * DAY);\n  if (p && p.t !== o.t) weekly.push(Math.abs(chg(o.v, p.v)));\n}\nweekly.sort((a, b) => a - b);\nconst q = p => weekly[Math.min(weekly.length - 1, Math.floor(p * weekly.length))];\nconst notable = q(0.75), significant = q(0.90);\n\nconst wk = ago.week ? ago.week.change : 0;\nlet weekSignal = 'NOISE';\nif (Math.abs(wk) >= significant) weekSignal = 'SIGNIFICANT';\nelse if (Math.abs(wk) >= notable) weekSignal = 'NOTABLE';\nconst dir = wk > 0 ? 'rising' : wk < 0 ? 'falling' : 'unchanged';\n\nlet levelSignal = 'NORMAL';\nif (z1 >= 2 && pct5 >= 90) levelSignal = 'EXTREME HIGH';\nelse if (z1 >= 1.5 && pct5 >= 75) levelSignal = 'HIGH';\nelse if (z1 <= -2 && pct5 <= 10) levelSignal = 'EXTREME LOW';\nelse if (z1 <= -1.5 && pct5 <= 25) levelSignal = 'LOW';\nelse if (z1 >= 2) levelSignal = 'ELEVATED vs 1y only';\n\nconst out = {\n  label: CONFIG.label,\n  unit: CONFIG.unit,\n  change_unit: CONFIG.mode === 'pct' ? 'percent' : 'points',\n  as_of: last.date,\n  stale_days: ageDays,\n  stale_warning: ageDays > CONFIG.staleLimitDays,\n  current: r(last.v, CONFIG.digits),\n  ago,\n  week_signal: weekSignal,\n  week_direction: dir,\n  week_thresholds: { notable: r(notable, 3), significant: r(significant, 3) },\n  z_1y: r(z1, 2),\n  z_5y: r(z5, 2),\n  percentile_5y: r(pct5, 0),\n  range_1y: { low: r(Math.min(...y1), CONFIG.digits), high: r(Math.max(...y1), CONFIG.digits) },\n  level_signal: levelSignal,\n  stress_reading: CONFIG.highIsStress ? 'high level = stress' : 'level is context only, not a stress gauge'\n};\nreturn [{ json: { [CONFIG.key]: out } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        320,
        16048
      ],
      "id": "c850979b-2141-4360-87e5-510ba5b80dd8",
      "name": "Euro composite index calc2"
    },
    {
      "parameters": {
        "url": "https://data-api.ecb.europa.eu/service/data/ILM/W.U2.C.T000000.Z5.Z01?lastNObservations=260&format=jsondata",
        "options": {}
      },
      "type": "n8n-nodes-base.httpRequest",
      "typeVersion": 4.4,
      "position": [
        144,
        15872
      ],
      "id": "7d5aafbb-767f-40cf-ab64-d56bd2a1b834",
      "name": "Eurosystem balance sheet"
    },
    {
      "parameters": {
        "jsCode": "// ===== CONFIG: change only this block per node =====\nconst CONFIG = {\n  key: 'ecb_balance_sheet',\n  label: 'Eurosystem total assets (EUR trillions)',\n  mode: 'pct',                // percent change\n  divisor: 1000000,           // millions EUR -> trillions\n  unit: 'EUR trillion',\n  digits: 3,\n  staleLimitDays: 12,\n  highIsStress: false\n};\n// ===== end CONFIG =====\n\nlet j = $input.first().json;\nif (typeof j.data === 'string') j = JSON.parse(j.data);\nconst root = j.data && j.data.dataSets ? j.data : j;\nconst ds = root.dataSets && root.dataSets[0];\nconst timeVals = root.structure && root.structure.dimensions && root.structure.dimensions.observation\n  && root.structure.dimensions.observation[0] && root.structure.dimensions.observation[0].values;\nif (!ds || !timeVals) throw new Error('ECB: unexpected shape: ' + JSON.stringify(j).slice(0, 300));\n\nconst seriesKeys = Object.keys(ds.series || {});\nif (seriesKeys.length === 0) throw new Error('ECB: no series in reply');\nconst series = ds.series[seriesKeys[0]];\n\nconst toTime = id => {\n  const s = String(id);\n  if (/^\\d{4}-\\d{2}-\\d{2}$/.test(s)) return new Date(s + 'T00:00:00Z').getTime();\n  if (/^\\d{4}-\\d{2}$/.test(s)) return new Date(s + '-01T00:00:00Z').getTime();\n  const m = s.match(/^(\\d{4})-W(\\d{2})$/);\n  if (m) {\n    // ISO week -> Friday of that week (the Eurosystem statement date)\n    const y = parseInt(m[1], 10), w = parseInt(m[2], 10);\n    const jan4 = new Date(Date.UTC(y, 0, 4));\n    const dow = (jan4.getUTCDay() + 6) % 7;\n    const monday = jan4.getTime() - dow * 86400000 + (w - 1) * 7 * 86400000;\n    return monday + 4 * 86400000;\n  }\n  throw new Error('ECB: unsupported time format: ' + s);\n};\n\nlet obs = [];\nfor (const [idx, arr] of Object.entries(series.observations)) {\n  const tv = timeVals[parseInt(idx, 10)];\n  const raw = Array.isArray(arr) ? arr[0] : arr;\n  if (!tv || raw === null || raw === undefined || isNaN(parseFloat(raw))) continue;\n  obs.push({ t: toTime(tv.id), date: String(tv.id), v: parseFloat(raw) / CONFIG.divisor });\n}\nobs.sort((a, b) => a.t - b.t);\nif (obs.length < 100) throw new Error('ECB: too few observations: ' + obs.length);\n\nconst DAY = 86400000;\nconst last = obs[obs.length - 1];\nconst ageDays = Math.round((Date.now() - last.t) / DAY);\nconst r = (x, d) => x === null ? null : Math.round(x * 10 ** d) / 10 ** d;\n\nconst findAtOrBefore = target => {\n  let lo = 0, hi = obs.length - 1, res = null;\n  while (lo <= hi) {\n    const mid = (lo + hi) >> 1;\n    if (obs[mid].t <= target) { res = obs[mid]; lo = mid + 1; } else hi = mid - 1;\n  }\n  return res;\n};\nconst chg = (cur, prev) => CONFIG.mode === 'pct' ? (cur / prev - 1) * 100 : cur - prev;\n\nconst lags = { week: 7, month: 30, three_months: 91, six_months: 182, year: 365 };\nconst ago = {};\nfor (const [k, n] of Object.entries(lags)) {\n  const o = findAtOrBefore(last.t - n * DAY);\n  ago[k] = o ? { date: o.date, value: r(o.v, CONFIG.digits), change: r(chg(last.v, o.v), 3) } : null;\n}\n\nconst stats = arr => {\n  const m = arr.reduce((a, b) => a + b, 0) / arr.length;\n  const sd = Math.sqrt(arr.reduce((a, b) => a + (b - m) ** 2, 0) / arr.length);\n  return { m, sd };\n};\nconst y1 = obs.filter(o => o.t >= last.t - 365 * DAY).map(o => o.v);\nconst all = obs.map(o => o.v);\nconst s1 = stats(y1), s5 = stats(all);\nconst z1 = s1.sd > 0 ? (last.v - s1.m) / s1.sd : 0;\nconst z5 = s5.sd > 0 ? (last.v - s5.m) / s5.sd : 0;\nconst pct5 = all.filter(v => v <= last.v).length / all.length * 100;\n\n// weekly-change thresholds learned from the full history (absolute change)\nconst weekly = [];\nfor (const o of obs) {\n  const p = findAtOrBefore(o.t - 7 * DAY);\n  if (p && p.t !== o.t) weekly.push(Math.abs(chg(o.v, p.v)));\n}\nweekly.sort((a, b) => a - b);\nconst q = p => weekly[Math.min(weekly.length - 1, Math.floor(p * weekly.length))];\nconst notable = q(0.75), significant = q(0.90);\n\nconst wk = ago.week ? ago.week.change : 0;\nlet weekSignal = 'NOISE';\nif (Math.abs(wk) >= significant) weekSignal = 'SIGNIFICANT';\nelse if (Math.abs(wk) >= notable) weekSignal = 'NOTABLE';\nconst dir = wk > 0 ? 'rising' : wk < 0 ? 'falling' : 'unchanged';\n\nlet levelSignal = 'NORMAL';\nif (z1 >= 2 && pct5 >= 90) levelSignal = 'EXTREME HIGH';\nelse if (z1 >= 1.5 && pct5 >= 75) levelSignal = 'HIGH';\nelse if (z1 <= -2 && pct5 <= 10) levelSignal = 'EXTREME LOW';\nelse if (z1 <= -1.5 && pct5 <= 25) levelSignal = 'LOW';\nelse if (z1 >= 2) levelSignal = 'ELEVATED vs 1y only';\n\nconst out = {\n  label: CONFIG.label,\n  unit: CONFIG.unit,\n  change_unit: CONFIG.mode === 'pct' ? 'percent' : 'points',\n  as_of: last.date,\n  stale_days: ageDays,\n  stale_warning: ageDays > CONFIG.staleLimitDays,\n  current: r(last.v, CONFIG.digits),\n  ago,\n  week_signal: weekSignal,\n  week_direction: dir,\n  week_thresholds: { notable: r(notable, 3), significant: r(significant, 3) },\n  z_1y: r(z1, 2),\n  z_5y: r(z5, 2),\n  percentile_5y: r(pct5, 0),\n  range_1y: { low: r(Math.min(...y1), CONFIG.digits), high: r(Math.max(...y1), CONFIG.digits) },\n  level_signal: levelSignal,\n  stress_reading: CONFIG.highIsStress ? 'high level = stress' : 'level is context only, not a stress gauge'\n};\nreturn [{ json: { [CONFIG.key]: out } }];"
      },
      "type": "n8n-nodes-base.code",
      "typeVersion": 2,
      "position": [
        304,
        15872
      ],
      "id": "10a46844-b516-4e23-ad9a-f02cace2c93d",
      "name": "Euro balance sheet"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        272,
        15072
      ],
      "id": "9f9a62fb-da71-4fcf-b449-5e512d3de295",
      "name": "Merge33"
    },
    {
      "parameters": {},
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        272,
        15456
      ],
      "id": "2e28e2e2-1d09-41ac-98d5-07439f429999",
      "name": "Merge34"
    },
    {
      "parameters": {
        "numberInputs": 8
      },
      "type": "n8n-nodes-base.merge",
      "typeVersion": 3.2,
      "position": [
        592,
        15328
      ],
      "id": "656c9fe9-42e4-4475-a4da-b241b633d815",
      "name": "Merge35"
    }
  ],
  "pinData": {},
  "connections": {
    "Schedule Trigger": {
      "main": [
        [
          {
            "node": "Starting code",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge": {
      "main": [
        [
          {
            "node": "Code #2",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code #2": {
      "main": [
        [
          {
            "node": "Merge1",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "S&P500": {
      "main": [
        [
          {
            "node": "Merge #3",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "NASDAQ": {
      "main": [
        [
          {
            "node": "Merge #3",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "DAX": {
      "main": [
        [
          {
            "node": "Merge #3",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "VIX": {
      "main": [
        [
          {
            "node": "Merge #3",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "DXY": {
      "main": [
        [
          {
            "node": "Merge #2",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "USD/CAD": {
      "main": [
        [
          {
            "node": "Merge #2",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "GBR/USD": {
      "main": [
        [
          {
            "node": "Merge #2",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "EUR/USD": {
      "main": [
        [
          {
            "node": "Merge #2",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "USD/JPY": {
      "main": [
        [
          {
            "node": "Merge #2",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "USD/CNH": {
      "main": [
        [
          {
            "node": "Merge #2",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "Merge #2": {
      "main": [
        [
          {
            "node": "Code #4",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge #3": {
      "main": [
        [
          {
            "node": "Code #6",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code #6": {
      "main": [
        [
          {
            "node": "Merge1",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "10Y Treasury": {
      "main": [
        [
          {
            "node": "Merge #3",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "2Y Treasury": {
      "main": [
        [
          {
            "node": "Merge #3",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "Weekly jobless claims": {
      "main": [
        [
          {
            "node": "Code for units",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "FED balance sheet": {
      "main": [
        [
          {
            "node": "Code for units1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Chicago Fed NFCI": {
      "main": [
        [
          {
            "node": "Code for units5",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Average Weekly Hours": {
      "main": [
        [
          {
            "node": "Code for units8",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Bank Lending Data": {
      "main": [
        [
          {
            "node": "Code for units10",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "EMBI Spread": {
      "main": [
        [
          {
            "node": "Code for units11",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "SOFR": {
      "main": [
        [
          {
            "node": "Code for units30",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Fed Funds rate": {
      "main": [
        [
          {
            "node": "Code for units31",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "ECB Balance sheet": {
      "main": [
        [
          {
            "node": "Code for units16",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "ECB  deposit facility rate": {
      "main": [
        [
          {
            "node": "Code for units18",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code #4": {
      "main": [
        [
          {
            "node": "Merge1",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "dollar funding stress": {
      "main": [
        [
          {
            "node": "Code for units14",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge EU": {
      "main": [
        [
          {
            "node": "Merge25",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "Code Weekly news": {
      "main": [
        [
          {
            "node": "Merge8",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Starting code": {
      "main": [
        [
          {
            "node": "Switch",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "manual data": {
      "main": [
        [
          {
            "node": "Code in JavaScript3",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge1": {
      "main": [
        [
          {
            "node": "Code daily news",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "monthly news": {
      "main": [
        [
          {
            "node": "monthly news filter",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "monthly news filter": {
      "main": [
        [
          {
            "node": "Merge1",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Switch": {
      "main": [
        [
          {
            "node": "monthly news",
            "type": "main",
            "index": 0
          },
          {
            "node": "DXY",
            "type": "main",
            "index": 0
          },
          {
            "node": "USD/CAD",
            "type": "main",
            "index": 0
          },
          {
            "node": "GBR/USD",
            "type": "main",
            "index": 0
          },
          {
            "node": "EUR/USD",
            "type": "main",
            "index": 0
          },
          {
            "node": "USD/JPY",
            "type": "main",
            "index": 0
          },
          {
            "node": "USD/CNH",
            "type": "main",
            "index": 0
          },
          {
            "node": "S&P500",
            "type": "main",
            "index": 0
          },
          {
            "node": "NASDAQ",
            "type": "main",
            "index": 0
          },
          {
            "node": "DAX",
            "type": "main",
            "index": 0
          },
          {
            "node": "VIX",
            "type": "main",
            "index": 0
          },
          {
            "node": "10Y Treasury",
            "type": "main",
            "index": 0
          },
          {
            "node": "2Y Treasury",
            "type": "main",
            "index": 0
          },
          {
            "node": "agriculture news",
            "type": "main",
            "index": 0
          },
          {
            "node": "metals news",
            "type": "main",
            "index": 0
          },
          {
            "node": "gas news",
            "type": "main",
            "index": 0
          },
          {
            "node": "oil news",
            "type": "main",
            "index": 0
          },
          {
            "node": "naked capitalism",
            "type": "main",
            "index": 0
          },
          {
            "node": "USA monetary policy",
            "type": "main",
            "index": 0
          },
          {
            "node": "breaking market news + central banks",
            "type": "main",
            "index": 0
          },
          {
            "node": "natural Gas",
            "type": "main",
            "index": 0
          },
          {
            "node": "EUR/CHF",
            "type": "main",
            "index": 0
          },
          {
            "node": "AUD/JPY",
            "type": "main",
            "index": 0
          },
          {
            "node": "aluminium",
            "type": "main",
            "index": 0
          },
          {
            "node": "soybeans",
            "type": "main",
            "index": 0
          },
          {
            "node": "Code in JavaScript8",
            "type": "main",
            "index": 0
          }
        ],
        [
          {
            "node": "Weekly jobless claims",
            "type": "main",
            "index": 0
          },
          {
            "node": "FED balance sheet",
            "type": "main",
            "index": 0
          },
          {
            "node": "Chicago Fed NFCI",
            "type": "main",
            "index": 0
          },
          {
            "node": "Average Weekly Hours",
            "type": "main",
            "index": 0
          },
          {
            "node": "Bank Lending Data",
            "type": "main",
            "index": 0
          },
          {
            "node": "EMBI Spread",
            "type": "main",
            "index": 0
          },
          {
            "node": "SOFR",
            "type": "main",
            "index": 0
          },
          {
            "node": "Fed Funds rate",
            "type": "main",
            "index": 0
          },
          {
            "node": "ECB Balance sheet",
            "type": "main",
            "index": 0
          },
          {
            "node": "ECB  deposit facility rate",
            "type": "main",
            "index": 0
          },
          {
            "node": "monthly news1",
            "type": "main",
            "index": 0
          },
          {
            "node": "DXY1",
            "type": "main",
            "index": 0
          },
          {
            "node": "USD/CAD1",
            "type": "main",
            "index": 0
          },
          {
            "node": "GBR/USD1",
            "type": "main",
            "index": 0
          },
          {
            "node": "EUR/USD1",
            "type": "main",
            "index": 0
          },
          {
            "node": "USD/JPY1",
            "type": "main",
            "index": 0
          },
          {
            "node": "USD/CNH1",
            "type": "main",
            "index": 0
          },
          {
            "node": "S&P",
            "type": "main",
            "index": 0
          },
          {
            "node": "NASDAQ1",
            "type": "main",
            "index": 0
          },
          {
            "node": "DAX1",
            "type": "main",
            "index": 0
          },
          {
            "node": "VIX1",
            "type": "main",
            "index": 0
          },
          {
            "node": "10Y Treasury1",
            "type": "main",
            "index": 0
          },
          {
            "node": "2Y Treasury1",
            "type": "main",
            "index": 0
          },
          {
            "node": "agriculture news1",
            "type": "main",
            "index": 0
          },
          {
            "node": "metals news1",
            "type": "main",
            "index": 0
          },
          {
            "node": "gas news1",
            "type": "main",
            "index": 0
          },
          {
            "node": "oil news1",
            "type": "main",
            "index": 0
          },
          {
            "node": "naked capitalism1",
            "type": "main",
            "index": 0
          },
          {
            "node": "USA monetary policy1",
            "type": "main",
            "index": 0
          },
          {
            "node": "breaking market news + central banks1",
            "type": "main",
            "index": 0
          },
          {
            "node": "30Y Treasury",
            "type": "main",
            "index": 0
          },
          {
            "node": "Money market flows",
            "type": "main",
            "index": 0
          },
          {
            "node": "Code in JavaScript4",
            "type": "main",
            "index": 0
          },
          {
            "node": "VIX2",
            "type": "main",
            "index": 0
          },
          {
            "node": "VIX3M",
            "type": "main",
            "index": 0
          },
          {
            "node": "BAA",
            "type": "main",
            "index": 0
          },
          {
            "node": "AAA",
            "type": "main",
            "index": 0
          },
          {
            "node": "BB",
            "type": "main",
            "index": 0
          },
          {
            "node": "CCC",
            "type": "main",
            "index": 0
          },
          {
            "node": "HY Credit Spread1",
            "type": "main",
            "index": 0
          },
          {
            "node": "IG Credit Spread1",
            "type": "main",
            "index": 0
          },
          {
            "node": "IORB",
            "type": "main",
            "index": 0
          },
          {
            "node": "Total CP outstanding",
            "type": "main",
            "index": 0
          },
          {
            "node": "Tier-2 CP outstanding",
            "type": "main",
            "index": 0
          },
          {
            "node": "Financial CP outstanding",
            "type": "main",
            "index": 0
          },
          {
            "node": "3-month T-bill",
            "type": "main",
            "index": 0
          },
          {
            "node": "3-month financial CP rate",
            "type": "main",
            "index": 0
          },
          {
            "node": "3-month non financial CP rate",
            "type": "main",
            "index": 0
          },
          {
            "node": "TGA",
            "type": "main",
            "index": 0
          },
          {
            "node": "bank reserves2",
            "type": "main",
            "index": 0
          },
          {
            "node": "reverse repo",
            "type": "main",
            "index": 0
          },
          {
            "node": "repo",
            "type": "main",
            "index": 0
          },
          {
            "node": "WEI",
            "type": "main",
            "index": 0
          },
          {
            "node": "Months of supply",
            "type": "main",
            "index": 0
          },
          {
            "node": "Housing starts",
            "type": "main",
            "index": 0
          },
          {
            "node": "Building permits",
            "type": "main",
            "index": 0
          },
          {
            "node": "Pending home sales",
            "type": "main",
            "index": 0
          },
          {
            "node": "Existing home sales",
            "type": "main",
            "index": 0
          },
          {
            "node": "New home sales",
            "type": "main",
            "index": 0
          },
          {
            "node": "FHFA House Price Index",
            "type": "main",
            "index": 0
          },
          {
            "node": "Consumer expectations2",
            "type": "main",
            "index": 0
          },
          {
            "node": "Personal savings rate",
            "type": "main",
            "index": 0
          },
          {
            "node": "Revolving credit",
            "type": "main",
            "index": 0
          },
          {
            "node": "Prime-age participation rate",
            "type": "main",
            "index": 0
          },
          {
            "node": "Prime-age employment ratio",
            "type": "main",
            "index": 0
          },
          {
            "node": "Real disposable income",
            "type": "main",
            "index": 0
          },
          {
            "node": "Atlanta Fed wages",
            "type": "main",
            "index": 0
          },
          {
            "node": "KC Fed LMCI momentum",
            "type": "main",
            "index": 0
          },
          {
            "node": "Italy 10Y",
            "type": "main",
            "index": 0
          },
          {
            "node": "Germany 10Y",
            "type": "main",
            "index": 0
          },
          {
            "node": "natural Gas1",
            "type": "main",
            "index": 0
          },
          {
            "node": "EUR/CHF1",
            "type": "main",
            "index": 0
          },
          {
            "node": "AUD/JPY1",
            "type": "main",
            "index": 0
          },
          {
            "node": "aluminium1",
            "type": "main",
            "index": 0
          },
          {
            "node": "soybeans1",
            "type": "main",
            "index": 0
          },
          {
            "node": "Fed central bank liquidity swaps",
            "type": "main",
            "index": 0
          },
          {
            "node": "EM broad dollar index",
            "type": "main",
            "index": 0
          },
          {
            "node": "iTraxx Euro HY credit",
            "type": "main",
            "index": 0
          },
          {
            "node": "Euro stocks",
            "type": "main",
            "index": 0
          },
          {
            "node": "Euro banks",
            "type": "main",
            "index": 0
          },
          {
            "node": "history 10Y Japan",
            "type": "main",
            "index": 0
          },
          {
            "node": "current 10Y Japan",
            "type": "main",
            "index": 0
          },
          {
            "node": "Euro composite index",
            "type": "main",
            "index": 0
          },
          {
            "node": "Eurosystem balance sheet",
            "type": "main",
            "index": 0
          },
          {
            "node": "Euro composite index2",
            "type": "main",
            "index": 0
          }
        ],
        [
          {
            "node": "manual data",
            "type": "main",
            "index": 0
          },
          {
            "node": "macro journal for saturday",
            "type": "main",
            "index": 0
          },
          {
            "node": "macro journal2",
            "type": "main",
            "index": 0
          },
          {
            "node": "XLY",
            "type": "main",
            "index": 0
          },
          {
            "node": "XLP",
            "type": "main",
            "index": 0
          },
          {
            "node": "XLF",
            "type": "main",
            "index": 0
          },
          {
            "node": "XLU",
            "type": "main",
            "index": 0
          },
          {
            "node": "XLE",
            "type": "main",
            "index": 0
          },
          {
            "node": "XLK",
            "type": "main",
            "index": 0
          },
          {
            "node": "XLV",
            "type": "main",
            "index": 0
          },
          {
            "node": "SPY",
            "type": "main",
            "index": 0
          },
          {
            "node": "IWM",
            "type": "main",
            "index": 0
          },
          {
            "node": "IVW",
            "type": "main",
            "index": 0
          },
          {
            "node": "IVE",
            "type": "main",
            "index": 0
          },
          {
            "node": "discount window",
            "type": "main",
            "index": 0
          },
          {
            "node": "10Y",
            "type": "main",
            "index": 0
          },
          {
            "node": "SRF usage",
            "type": "main",
            "index": 0
          },
          {
            "node": "WARN",
            "type": "main",
            "index": 0
          },
          {
            "node": "oil, gasoline, distillate stocks",
            "type": "main",
            "index": 0
          },
          {
            "node": "oil production",
            "type": "main",
            "index": 0
          },
          {
            "node": "COT (15)",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge comodity news": {
      "main": [
        [
          {
            "node": "Code in JavaScript1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code daily news": {
      "main": [
        [
          {
            "node": "Code daily rules",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code google sheet": {
      "main": [
        [
          {
            "node": "Code for telegram",
            "type": "main",
            "index": 0
          },
          {
            "node": "macro journal1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Daily Claude analyst": {
      "main": [
        [
          {
            "node": "Code google sheet",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "macro journal for saturday": {
      "main": [
        [
          {
            "node": "Code in JavaScript5",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge saturday": {
      "main": [
        [
          {
            "node": "Code saturday rules",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code daily rules": {
      "main": [
        [
          {
            "node": "Daily Claude analyst",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code weekly rules": {
      "main": [
        [
          {
            "node": "Weekly Claude analyst",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code google sheet1": {
      "main": [
        [
          {
            "node": "macro journal",
            "type": "main",
            "index": 0
          },
          {
            "node": "Code for telegram1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Weekly Claude analyst": {
      "main": [
        [
          {
            "node": "Code google sheet1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code saturday rules": {
      "main": [
        [
          {
            "node": "Saturday Claude analyst",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Saturday Claude analyst": {
      "main": [
        [
          {
            "node": "text redactor",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code google sheet2": {
      "main": [
        [
          {
            "node": "Saturday synthesis",
            "type": "main",
            "index": 0
          },
          {
            "node": "Code for telegram2",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge3": {
      "main": [
        [
          {
            "node": "Code #",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code #": {
      "main": [
        [
          {
            "node": "Merge4",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "GBR/USD1": {
      "main": [
        [
          {
            "node": "Merge #",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "EUR/USD1": {
      "main": [
        [
          {
            "node": "Merge #",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "USD/CAD1": {
      "main": [
        [
          {
            "node": "Merge #",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "DXY1": {
      "main": [
        [
          {
            "node": "Merge #",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "USD/JPY1": {
      "main": [
        [
          {
            "node": "Merge #",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "USD/CNH1": {
      "main": [
        [
          {
            "node": "Merge #",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "S&P": {
      "main": [
        [
          {
            "node": "Merge #4",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "NASDAQ1": {
      "main": [
        [
          {
            "node": "Merge #4",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "DAX1": {
      "main": [
        [
          {
            "node": "Merge #4",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "VIX1": {
      "main": [
        [
          {
            "node": "Merge #4",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "Merge #": {
      "main": [
        [
          {
            "node": "Code #5",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code #5": {
      "main": [
        [
          {
            "node": "Merge4",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "Merge #4": {
      "main": [
        [
          {
            "node": "Code #7",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code #7": {
      "main": [
        [
          {
            "node": "Merge4",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "10Y Treasury1": {
      "main": [
        [
          {
            "node": "Merge #4",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "2Y Treasury1": {
      "main": [
        [
          {
            "node": "Merge #4",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "Merge4": {
      "main": [
        [
          {
            "node": "Code daily news1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "monthly news1": {
      "main": [
        [
          {
            "node": "monthly news filter1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "monthly news filter1": {
      "main": [
        [
          {
            "node": "Merge4",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Merge comodity news1": {
      "main": [
        [
          {
            "node": "Code in JavaScript2",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code daily news1": {
      "main": [
        [
          {
            "node": "Merge8",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code for telegram": {
      "main": [
        [
          {
            "node": "Send a text message",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code for telegram1": {
      "main": [
        [
          {
            "node": "Send a text message1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code for telegram2": {
      "main": [
        [
          {
            "node": "Send a text message2",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "oil news": {
      "main": [
        [
          {
            "node": "Merge comodity news",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "gas news": {
      "main": [
        [
          {
            "node": "Merge comodity news",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "metals news": {
      "main": [
        [
          {
            "node": "Merge comodity news",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "agriculture news": {
      "main": [
        [
          {
            "node": "Merge comodity news",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "agriculture news1": {
      "main": [
        [
          {
            "node": "Merge comodity news1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "metals news1": {
      "main": [
        [
          {
            "node": "Merge comodity news1",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "gas news1": {
      "main": [
        [
          {
            "node": "Merge comodity news1",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "oil news1": {
      "main": [
        [
          {
            "node": "Merge comodity news1",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "naked capitalism": {
      "main": [
        [
          {
            "node": "Merge",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "USA monetary policy": {
      "main": [
        [
          {
            "node": "Merge",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "breaking market news + central banks": {
      "main": [
        [
          {
            "node": "Merge",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "naked capitalism1": {
      "main": [
        [
          {
            "node": "Merge3",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "USA monetary policy1": {
      "main": [
        [
          {
            "node": "Merge3",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "breaking market news + central banks1": {
      "main": [
        [
          {
            "node": "Merge3",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "Merge8": {
      "main": [
        [
          {
            "node": "Code in JavaScript",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript": {
      "main": [
        [
          {
            "node": "Code end friday",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code end friday": {
      "main": [
        [
          {
            "node": "Code weekly rules",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge9": {
      "main": [
        [
          {
            "node": "Code Weekly news",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code for units": {
      "main": [
        [
          {
            "node": "Merge28",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code for units1": {
      "main": [
        [
          {
            "node": "Merge28",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Code for units5": {
      "main": [
        [
          {
            "node": "Merge28",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "Code for units7": {
      "main": [
        [
          {
            "node": "Merge28",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "Code for units8": {
      "main": [
        [
          {
            "node": "Merge28",
            "type": "main",
            "index": 6
          }
        ]
      ]
    },
    "Code for units10": {
      "main": [
        [
          {
            "node": "Merge28",
            "type": "main",
            "index": 7
          }
        ]
      ]
    },
    "Code for units11": {
      "main": [
        [
          {
            "node": "Merge28",
            "type": "main",
            "index": 8
          }
        ]
      ]
    },
    "Code for units14": {
      "main": [
        [
          {
            "node": "Merge29",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "Code for units16": {
      "main": [
        [
          {
            "node": "Merge EU",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Code for units18": {
      "main": [
        [
          {
            "node": "Merge EU",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code for units30": {
      "main": [
        [
          {
            "node": "Merge10",
            "type": "main",
            "index": 0
          },
          {
            "node": "Merge14",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Code for units31": {
      "main": [
        [
          {
            "node": "Merge10",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Merge10": {
      "main": [
        [
          {
            "node": "dollar funding stress",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "30Y Treasury": {
      "main": [
        [
          {
            "node": "Code for units4",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code for units4": {
      "main": [
        [
          {
            "node": "Merge28",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "Money market flows": {
      "main": [
        [
          {
            "node": "Code for units7",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript1": {
      "main": [
        [
          {
            "node": "Merge1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript2": {
      "main": [
        [
          {
            "node": "Merge4",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Saturday synthesis": {
      "main": [
        [
          {
            "node": "Saturday synthesis1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Saturday synthesis1": {
      "main": [
        []
      ]
    },
    "Code in JavaScript3": {
      "main": [
        [
          {
            "node": "Merge saturday",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "text redactor": {
      "main": [
        [
          {
            "node": "Code google sheet2",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript4": {
      "main": [
        [
          {
            "node": "Merge25",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "Code in JavaScript5": {
      "main": [
        [
          {
            "node": "Code in JavaScript17",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript17": {
      "main": [
        [
          {
            "node": "Code in JavaScript19",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Saturday Claude analyst1": {
      "main": [
        [
          {
            "node": "Code in JavaScript18",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript18": {
      "main": [
        [
          {
            "node": "Merge saturday",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "Code in JavaScript19": {
      "main": [
        [
          {
            "node": "Saturday Claude analyst1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Send a text message": {
      "main": [
        []
      ]
    },
    "Code in JavaScript15": {
      "main": [
        [
          {
            "node": "Code in JavaScript20",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript20": {
      "main": [
        [
          {
            "node": "Code in JavaScript29",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Saturday Claude analyst2": {
      "main": [
        [
          {
            "node": "Code in JavaScript25",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript29": {
      "main": [
        [
          {
            "node": "Saturday Claude analyst2",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "macro journal2": {
      "main": [
        [
          {
            "node": "Code in JavaScript15",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript25": {
      "main": [
        [
          {
            "node": "Merge saturday",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "BAA": {
      "main": [
        [
          {
            "node": "BAA1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "AAA": {
      "main": [
        [
          {
            "node": "AAA1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "IORB": {
      "main": [
        [
          {
            "node": "IORB1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "BB": {
      "main": [
        [
          {
            "node": "BB1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "CCC": {
      "main": [
        [
          {
            "node": "CCC1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "AAA-BAA spread sress": {
      "main": [
        [
          {
            "node": "Merge16",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "BB spread stress": {
      "main": [
        [
          {
            "node": "Merge16",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "CCC spread stress": {
      "main": [
        [
          {
            "node": "Merge16",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "HY IG Spread": {
      "main": [
        [
          {
            "node": "Merge16",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "Total CP outstanding": {
      "main": [
        [
          {
            "node": "Total CP outstanding1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Financial CP outstanding": {
      "main": [
        [
          {
            "node": "financial CP outstanding",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Tier-2 CP outstanding": {
      "main": [
        [
          {
            "node": "Tier-2 CP outstanding1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "3-month financial CP rate": {
      "main": [
        [
          {
            "node": "3 month financial CP",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "3-month non financial CP rate": {
      "main": [
        [
          {
            "node": "3 month non-financial CP",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "3-month T-bill": {
      "main": [
        [
          {
            "node": "3 month T bills",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "financial CP stress": {
      "main": [
        [
          {
            "node": "Merge19",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "financial CP outstanding": {
      "main": [
        [
          {
            "node": "financial CP stress",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Total CP outstanding1": {
      "main": [
        [
          {
            "node": "Merge17",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Tier-2 CP outstanding1": {
      "main": [
        [
          {
            "node": "Merge17",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "BAA1": {
      "main": [
        [
          {
            "node": "Merge11",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "AAA1": {
      "main": [
        [
          {
            "node": "Merge11",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "BB1": {
      "main": [
        [
          {
            "node": "BB spread stress",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "CCC1": {
      "main": [
        [
          {
            "node": "CCC spread stress",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "HY credit": {
      "main": [
        [
          {
            "node": "Merge15",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "IG Spread": {
      "main": [
        [
          {
            "node": "Merge15",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "IORB1": {
      "main": [
        [
          {
            "node": "Merge14",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge5": {
      "main": [
        [
          {
            "node": "financil vs non-financial",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "3 month financial CP": {
      "main": [
        [
          {
            "node": "Merge5",
            "type": "main",
            "index": 0
          },
          {
            "node": "Merge18",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "3 month non-financial CP": {
      "main": [
        [
          {
            "node": "Merge5",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "3 month CP Tbills": {
      "main": [
        [
          {
            "node": "Merge19",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "3 month T bills": {
      "main": [
        [
          {
            "node": "Merge18",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "TGA": {
      "main": [
        [
          {
            "node": "TGA1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "TGA1": {
      "main": [
        [
          {
            "node": "Merge20",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "reverse repo": {
      "main": [
        [
          {
            "node": "reverse repo1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "reverse repo1": {
      "main": [
        [
          {
            "node": "Merge20",
            "type": "main",
            "index": 2
          },
          {
            "node": "reverse repo stress",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "repo": {
      "main": [
        [
          {
            "node": "repo1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "repo1": {
      "main": [
        [
          {
            "node": "repo stress",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "bank reserves1": {
      "main": [
        [
          {
            "node": "Merge20",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "liquidity quantifier": {
      "main": [
        [
          {
            "node": "liquidity stress",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "WEI": {
      "main": [
        [
          {
            "node": "wei1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "wei1": {
      "main": [
        [
          {
            "node": "WEI stress",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "VIX3M": {
      "main": [
        [
          {
            "node": "VIX3M1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "VIX3M1": {
      "main": [
        [
          {
            "node": "Merge21",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Merge11": {
      "main": [
        [
          {
            "node": "AAA-BAA spread sress",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "HY Credit Spread1": {
      "main": [
        [
          {
            "node": "HY credit",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "IG Credit Spread1": {
      "main": [
        [
          {
            "node": "IG Spread",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge14": {
      "main": [
        [
          {
            "node": "Code in JavaScript34",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge15": {
      "main": [
        [
          {
            "node": "HY IG Spread",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge16": {
      "main": [
        [
          {
            "node": "Code in JavaScript35",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge17": {
      "main": [
        [
          {
            "node": "Tier 2/Total stress",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge18": {
      "main": [
        [
          {
            "node": "3 month CP Tbills",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge19": {
      "main": [
        [
          {
            "node": "CP outstanding vs CP spread",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "bank reserves2": {
      "main": [
        [
          {
            "node": "bank reserves1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge20": {
      "main": [
        [
          {
            "node": "liquidity quantifier",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge21": {
      "main": [
        [
          {
            "node": "VIX term structure stress",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "VIX2": {
      "main": [
        [
          {
            "node": "VIX3",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "VIX3": {
      "main": [
        [
          {
            "node": "Merge21",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Italy 10Y": {
      "main": [
        [
          {
            "node": "Italy 10Y1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Italy 10Y1": {
      "main": [
        [
          {
            "node": "Merge22",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Germany 10Y": {
      "main": [
        [
          {
            "node": "Germany 10Y1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Germany 10Y1": {
      "main": [
        [
          {
            "node": "Merge22",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "XLY": {
      "main": [
        [
          {
            "node": "XLY1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "XLY1": {
      "main": [
        [
          {
            "node": "Merge23",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "XLP": {
      "main": [
        [
          {
            "node": "XLP1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "XLF": {
      "main": [
        [
          {
            "node": "XLF1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "XLU": {
      "main": [
        [
          {
            "node": "XLU1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "XLE": {
      "main": [
        [
          {
            "node": "XLE1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "XLK": {
      "main": [
        [
          {
            "node": "XLK1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "XLV": {
      "main": [
        [
          {
            "node": "XLV1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "SPY": {
      "main": [
        [
          {
            "node": "SPY1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "IWM": {
      "main": [
        [
          {
            "node": "IWM1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "IVW": {
      "main": [
        [
          {
            "node": "IVW1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "IVE": {
      "main": [
        [
          {
            "node": "IVE1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "XLP1": {
      "main": [
        [
          {
            "node": "Merge23",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "XLF1": {
      "main": [
        [
          {
            "node": "Merge23",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "XLU1": {
      "main": [
        [
          {
            "node": "Merge23",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "XLE1": {
      "main": [
        [
          {
            "node": "Merge23",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "XLK1": {
      "main": [
        [
          {
            "node": "Merge23",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "XLV1": {
      "main": [
        [
          {
            "node": "Merge23",
            "type": "main",
            "index": 6
          }
        ]
      ]
    },
    "SPY1": {
      "main": [
        [
          {
            "node": "Merge23",
            "type": "main",
            "index": 7
          }
        ]
      ]
    },
    "IWM1": {
      "main": [
        [
          {
            "node": "Merge23",
            "type": "main",
            "index": 8
          }
        ]
      ]
    },
    "IVW1": {
      "main": [
        [
          {
            "node": "Merge23",
            "type": "main",
            "index": 9
          }
        ]
      ]
    },
    "IVE1": {
      "main": [
        [
          {
            "node": "Merge24",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Merge22": {
      "main": [
        [
          {
            "node": "BDP-Bund spread",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge23": {
      "main": [
        [
          {
            "node": "Merge24",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge24": {
      "main": [
        [
          {
            "node": "sector rotation",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Months of supply": {
      "main": [
        [
          {
            "node": "Months of supply1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Months of supply1": {
      "main": [
        [
          {
            "node": "Merge26",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Housing starts": {
      "main": [
        [
          {
            "node": "Housing starts1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Housing starts1": {
      "main": [
        [
          {
            "node": "Merge26",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "Building permits": {
      "main": [
        [
          {
            "node": "Building permits1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Building permits1": {
      "main": [
        [
          {
            "node": "Merge26",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "Pending home sales": {
      "main": [
        [
          {
            "node": "Pending home sales1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Pending home sales1": {
      "main": [
        [
          {
            "node": "Merge26",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "Existing home sales": {
      "main": [
        [
          {
            "node": "Existing home sales1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Existing home sales1": {
      "main": [
        [
          {
            "node": "Merge26",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "New home sales": {
      "main": [
        [
          {
            "node": "New home sales1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "New home sales1": {
      "main": [
        [
          {
            "node": "Merge26",
            "type": "main",
            "index": 6
          }
        ]
      ]
    },
    "FHFA House Price Index": {
      "main": [
        [
          {
            "node": "FHFA House Price Index1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "FHFA House Price Index1": {
      "main": [
        [
          {
            "node": "Merge26",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Personal savings rate": {
      "main": [
        [
          {
            "node": "Personal savings rate1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Personal savings rate1": {
      "main": [
        [
          {
            "node": "Merge27",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Consumer expectations2": {
      "main": [
        [
          {
            "node": "Consumer expectations1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Consumer expectations1": {
      "main": [
        [
          {
            "node": "Merge27",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Revolving credit": {
      "main": [
        [
          {
            "node": "Revolving credit1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Revolving credit1": {
      "main": [
        [
          {
            "node": "Merge27",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "Prime-age participation rate": {
      "main": [
        [
          {
            "node": "Prime-age participation rate1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Prime-age participation rate1": {
      "main": [
        [
          {
            "node": "Merge27",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "Prime-age employment ratio": {
      "main": [
        [
          {
            "node": "Prime-age employment ratio1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Prime-age employment ratio1": {
      "main": [
        [
          {
            "node": "Merge27",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "Real disposable income": {
      "main": [
        [
          {
            "node": "Real disposable income1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Real disposable income1": {
      "main": [
        [
          {
            "node": "Merge27",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "Atlanta Fed wages": {
      "main": [
        [
          {
            "node": "Atlanta Fed wages1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Atlanta Fed wages1": {
      "main": [
        [
          {
            "node": "Merge27",
            "type": "main",
            "index": 6
          }
        ]
      ]
    },
    "KC Fed LMCI momentum": {
      "main": [
        [
          {
            "node": "KC Fed LMCI momentum1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "KC Fed LMCI momentum1": {
      "main": [
        [
          {
            "node": "Merge27",
            "type": "main",
            "index": 7
          }
        ]
      ]
    },
    "Merge26": {
      "main": [
        [
          {
            "node": "overall housing stress",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge27": {
      "main": [
        [
          {
            "node": "Code in JavaScript38",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "VIX term structure stress": {
      "main": [
        [
          {
            "node": "Merge28",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "Code in JavaScript35": {
      "main": [
        [
          {
            "node": "Merge29",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript34": {
      "main": [
        [
          {
            "node": "Merge29",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Tier 2/Total stress": {
      "main": [
        [
          {
            "node": "Merge29",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "CP outstanding vs CP spread": {
      "main": [
        [
          {
            "node": "Merge29",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "financil vs non-financial": {
      "main": [
        [
          {
            "node": "Merge29",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "liquidity stress": {
      "main": [
        [
          {
            "node": "Merge29",
            "type": "main",
            "index": 6
          }
        ]
      ]
    },
    "reverse repo stress": {
      "main": [
        [
          {
            "node": "Merge29",
            "type": "main",
            "index": 7
          }
        ]
      ]
    },
    "repo stress": {
      "main": [
        [
          {
            "node": "Merge29",
            "type": "main",
            "index": 8
          }
        ]
      ]
    },
    "WEI stress": {
      "main": [
        [
          {
            "node": "Merge29",
            "type": "main",
            "index": 9
          }
        ]
      ]
    },
    "overall housing stress": {
      "main": [
        [
          {
            "node": "Merge25",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript38": {
      "main": [
        [
          {
            "node": "Merge25",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "BDP-Bund spread": {
      "main": [
        [
          {
            "node": "Merge25",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "Merge28": {
      "main": [
        [
          {
            "node": "Merge9",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge29": {
      "main": [
        [
          {
            "node": "Merge9",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Merge25": {
      "main": [
        [
          {
            "node": "Merge9",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "sector rotation": {
      "main": [
        [
          {
            "node": "Merge saturday",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Saturday synthesis2": {
      "main": [
        [
          {
            "node": "Code in JavaScript37",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript36": {
      "main": [
        [
          {
            "node": "Code in JavaScript39",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript39": {
      "main": [
        [
          {
            "node": "monthly briefing",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "monthly briefing1": {
      "main": [
        [
          {
            "node": "Code in JavaScript40",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript40": {
      "main": [
        [
          {
            "node": "Code in JavaScript41",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript41": {
      "main": [
        [
          {
            "node": "Saturday Claude analyst4",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript42": {
      "main": [
        [
          {
            "node": "Merge30",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Saturday Claude analyst4": {
      "main": [
        [
          {
            "node": "Code in JavaScript42",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "monthl analyst": {
      "main": [
        [
          {
            "node": "Code in JavaScript36",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript37": {
      "main": [
        [
          {
            "node": "Code in JavaScript43",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript43": {
      "main": [
        [
          {
            "node": "Merge30",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge30": {
      "main": [
        [
          {
            "node": "Code in JavaScript6",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript6": {
      "main": [
        [
          {
            "node": "Code in JavaScript7",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Code in JavaScript7": {
      "main": [
        [
          {
            "node": "monthl analyst",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Schedule Trigger1": {
      "main": [
        [
          {
            "node": "Starting code1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Starting code1": {
      "main": [
        [
          {
            "node": "Saturday synthesis2",
            "type": "main",
            "index": 0
          },
          {
            "node": "monthly briefing1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "10Y": {
      "main": [
        [
          {
            "node": "10Y calculator",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "SRF usage": {
      "main": [
        [
          {
            "node": "SRF",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "WARN": {
      "main": [
        [
          {
            "node": "warn",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge2": {
      "main": [
        [
          {
            "node": "oil calculator",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "oil, gasoline, distillate stocks": {
      "main": [
        [
          {
            "node": "Merge2",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "oil production": {
      "main": [
        [
          {
            "node": "Merge2",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "COT (15)": {
      "main": [
        [
          {
            "node": "COT calculator",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "discount window": {
      "main": [
        [
          {
            "node": "Merge13",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "10Y calculator": {
      "main": [
        [
          {
            "node": "Merge13",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "SRF": {
      "main": [
        [
          {
            "node": "Merge13",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "warn": {
      "main": [
        [
          {
            "node": "Merge13",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "oil calculator": {
      "main": [
        [
          {
            "node": "Merge13",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "COT calculator": {
      "main": [
        [
          {
            "node": "Merge13",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "Merge13": {
      "main": [
        [
          {
            "node": "Merge saturday",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "natural Gas": {
      "main": [
        [
          {
            "node": "Gas calculator",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "natural Gas1": {
      "main": [
        [
          {
            "node": "Gas calculator1",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Gas calculator": {
      "main": [
        [
          {
            "node": "Merge31",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "EUR/CHF": {
      "main": [
        [
          {
            "node": "Merge31",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "AUD/JPY": {
      "main": [
        [
          {
            "node": "Merge31",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "aluminium": {
      "main": [
        [
          {
            "node": "Merge31",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "soybeans": {
      "main": [
        [
          {
            "node": "Merge31",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "Code in JavaScript8": {
      "main": [
        [
          {
            "node": "Merge31",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "Merge31": {
      "main": [
        [
          {
            "node": "Merge1",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "soybeans1": {
      "main": [
        [
          {
            "node": "Merge32",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "aluminium1": {
      "main": [
        [
          {
            "node": "Merge32",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "AUD/JPY1": {
      "main": [
        [
          {
            "node": "Merge32",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "EUR/CHF1": {
      "main": [
        [
          {
            "node": "Merge32",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Gas calculator1": {
      "main": [
        [
          {
            "node": "Merge32",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge32": {
      "main": [
        [
          {
            "node": "Merge4",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "Euro stocks": {
      "main": [
        [
          {
            "node": "Merge33",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Euro banks": {
      "main": [
        [
          {
            "node": "Merge33",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "history 10Y Japan": {
      "main": [
        [
          {
            "node": "Merge34",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "current 10Y Japan": {
      "main": [
        [
          {
            "node": "Merge34",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "iTraxx Euro HY credit": {
      "main": [
        [
          {
            "node": "Euro HY credit",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "EM broad dollar index": {
      "main": [
        [
          {
            "node": "dollar calc",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Fed central bank liquidity swaps": {
      "main": [
        [
          {
            "node": "Fed central bank liquidity swap",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Euro composite index": {
      "main": [
        [
          {
            "node": "Euro composite index calc",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Euro composite index2": {
      "main": [
        [
          {
            "node": "Euro composite index calc2",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Eurosystem balance sheet": {
      "main": [
        [
          {
            "node": "Euro balance sheet",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge33": {
      "main": [
        [
          {
            "node": "Euro stock stress searcher",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Merge34": {
      "main": [
        [
          {
            "node": "10Y Japan calculation",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "Fed central bank liquidity swap": {
      "main": [
        [
          {
            "node": "Merge35",
            "type": "main",
            "index": 0
          }
        ]
      ]
    },
    "dollar calc": {
      "main": [
        [
          {
            "node": "Merge35",
            "type": "main",
            "index": 1
          }
        ]
      ]
    },
    "Euro HY credit": {
      "main": [
        [
          {
            "node": "Merge35",
            "type": "main",
            "index": 2
          }
        ]
      ]
    },
    "Euro stock stress searcher": {
      "main": [
        [
          {
            "node": "Merge35",
            "type": "main",
            "index": 3
          }
        ]
      ]
    },
    "10Y Japan calculation": {
      "main": [
        [
          {
            "node": "Merge35",
            "type": "main",
            "index": 4
          }
        ]
      ]
    },
    "Euro composite index calc": {
      "main": [
        [
          {
            "node": "Merge35",
            "type": "main",
            "index": 5
          }
        ]
      ]
    },
    "Euro balance sheet": {
      "main": [
        [
          {
            "node": "Merge35",
            "type": "main",
            "index": 6
          }
        ]
      ]
    },
    "Euro composite index calc2": {
      "main": [
        [
          {
            "node": "Merge35",
            "type": "main",
            "index": 7
          }
        ]
      ]
    },
    "Merge35": {
      "main": [
        [
          {
            "node": "Merge25",
            "type": "main",
            "index": 5
          }
        ]
      ]
    }
  },
  "active": false,
  "settings": {
    "executionOrder": "v1",
    "binaryMode": "separate",
    "availableInMCP": false,
    "timeSavedMode": "fixed",
    "errorWorkflow": "ddIv6ZenRkFqIuyR",
    "callerPolicy": "workflowsFromSameOwner"
  },
  "versionId": "6f82f17a-9e1b-42e9-a3d9-044f677b26e1",
  "meta": {
    "templateCredsSetupCompleted": true,
    "instanceId": "e3aec291f34c4cf58f8e9bde0785ec77b327ec2414938eb4759fe6291954479c"
  },
  "nodeGroups": [],
  "id": "f8pfY3V2PzzV5Pkp",
  "tags": []
}
