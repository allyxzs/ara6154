# Slow Ride Curator · ARA 6154

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6154/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6154/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Slow Ride Curator logo">

**Plan gentle bike rides and track them without an account.** Crystal, local-first, trilingual (EN/PT/ES). Family 61xx — Vacation, Leisure & Free Time; theme: Cycling & Slow Rides; role: Curator. Unique `split-diag` interface in accent #22d3ee.

## What it does

Plan gentle bike rides and track them without an account. The demo is offline and deterministic: same input, same output, every time.

- A slow ride you repeat beats a heroic ride you dread.
- Check tires, brakes and lights before the view, not after.
- New street, same neighborhood: small detours keep the habit alive.
- Routes and notes stay local; nothing about your home is uploaded.

![Screenshot](assets/print.png)

## Run it

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make build    # build bin/ara6154
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:61540> — EN by default, PT/ES in the selector (preference saved). GitHub Pages serves `index.html` from `main`/root with the same trilingual page.

## Real example (deterministic demo)

Inputs (see `exemplo/entrada.json`):

- **Rides planned** = `36.0`
- **Rides already done** = `11.0`
- **Rides per week** = `2.0`
- **Weeks left** = `12.0`

Outputs:

- **Rides left**: `25.0`
- **Needed per week**: `2.08`
- **Projected rides**: `35.0`
- **Progress so far (%)**: `30.56`

```console
$ ./bin/ara6154 demo
Slow Ride Curator
{"agent":"ara6154","name":"Slow Ride Curator","inputs":[36.0, 11.0, 2.0, 12.0],"result":[25.0, 2.08, 35.0, 30.56]}
$ ./bin/ara6154 calculate 36.0 11.0 2.0 12.0 1
```

![Headline figure by pace](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Trilingual web UI |
| `GET /api/health` | `{"ok":true,"agent":"ara6154","port":61540}` |
| `GET /api/demo` | Deterministic demo as JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Architecture

Single Crystal program: pure calculation core, CLI, and a stdlib `HTTP::Server` bound to `127.0.0.1` only. The trilingual page (EN default, PT, ES, preference saved in `localStorage`) is embedded in the binary; the same formula runs in the browser, the CLI and `POST /api/calculate`, and specs pin all three to the same numbers. Export/import are local JSON files you control.

## Privacy

Local-first and private: no account, no cloud, no telemetry, no external requests. Your leisure notes never leave this machine.

## Honest limits

Educational, local-first tool: no accounts, no tracking, nothing leaves this device. It does not replace a qualified professional or emergency services and gives no personalized health or safety recommendation. In an emergency, call the emergency services.
