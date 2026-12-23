# Wealth & Inheritance Guide · ARA 3994

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

<img src="assets/logo.svg" width="84" align="right" alt="Wealth & Inheritance Guide logo">

**Interactive guide to family wealth & inheritance with worked examples, common traps and frequently asked questions.** Crystal, local-first, trilingual (EN/PT/ES).

## What it does

Interactive guide to family wealth & inheritance with worked examples, common traps and frequently asked questions. The demo is offline and deterministic: same input, same output, every time.

- Worked examples show every step: change one number at a time and watch the result.
- Common trap: a low monthly fee can quietly eat the interest part of an example.
- Compound versus simple interest is the whole lesson: compare the two outputs.
- Frequently asked questions here are educational, never a recommendation for your case.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:39940> — EN by default, PT/ES in the selector (preference saved).

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Worked example amount** = `1000.0`
- **Monthly rate in the example (%)** = `0.75`
- **Months in the example** = `12.0`
- **Monthly fee in the example** = `10.0`

Outputs:

- **Example final amount (compound)**: `1093.81`
- **Interest part of the example**: `93.81`
- **Fees over the example**: `120.0`
- **Simple-interest comparison**: `1090.0`

```console
$ ./bin/ara3994 demo
Wealth & Inheritance Guide
{"agent": "ara3994", "name": "Wealth & Inheritance Guide", "inputs": [1000.0, 0.75, 12.0, 10.0], "result": [1093.81, 93.81, 120.0, 1090.0]}
$ ./bin/ara3994 calculate 1000.0 0.75 12.0 10.0 3
```

![Headline figure by variant](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara3994","port":39940}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your financial numbers never leave this machine; export and import are local JSON files you control.

## Honest limits

Educational organization tool only: no personalized financial advice, no bank connection, no promise of return, and no product, investment, loan, tax or insurance recommendation for your case. Every number is one you type, rates are assumptions you choose, and scenarios are arithmetic, not forecasts. Real decisions need your own research and, when it matters, a qualified professional and official sources (bank statements, contracts, tax authority, insurer).

## Tests

`make check` runs `crystal tool format --check`, `crystal spec` (core math with a hand-checked financial case, variant factor, validation, educational limits in the three languages, local export/import, trilingual page, accessibility example - skip link, visible focus, aria-live, reduced motion, alt text - linked READMEs, deterministic chart), the demo, a chart diff and a clean build.

## License

MIT © 2026 allyxzs. Part of the ARA family (39xx · Personal Finance & Everyday Economy).
