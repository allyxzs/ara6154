# Curador de Pedal Lento · ARA 6154

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6154/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6154/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Curador de Pedal Lento logo">

**Planeje pedais tranquilos e acompanhe sem conta.** Crystal, local-first, trilingual (EN/PT/ES). Family 61xx — Vacation, Leisure & Free Time; theme: Pedal & Passeios Lentos; role: Curador. Unique `split-diag` interface in accent #22d3ee.

## O que faz

Planeje pedais tranquilos e acompanhe sem conta. The demo is offline and deterministic: same input, same output, every time.

- Um pedal lento que você repete vence um pedal heroico que você teme.
- Confira pneus, freios e luzes antes da vista, não depois.
- Rua nova, mesmo bairro: pequenos desvios mantêm o hábito vivo.
- Rotas e notas ficam locais; nada sobre sua casa é enviado.

![Screenshot](assets/print.png)

## Como rodar

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make build    # build bin/ara6154
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:61540> — EN by default, PT/ES in the selector (preference saved). GitHub Pages serves `index.html` from `main`/root with the same trilingual page.

## Exemplo real (demo determinística)

Inputs (see `exemplo/entrada.json`):

- **Pedais planejados** = `36.0`
- **Pedais já feitos** = `11.0`
- **Pedais por semana** = `2.0`
- **Semanas restantes** = `12.0`

Outputs:

- **Pedais restantes**: `25.0`
- **Necessário por semana**: `2.08`
- **Pedais projetados**: `35.0`
- **Progresso até aqui (%)**: `30.56`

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

## Privacidade

Local-first and private: no account, no cloud, no telemetry, no external requests. Your leisure notes never leave this machine.

## Limites honestos

Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho. Não substitui profissional habilitado nem serviços de emergência e não dá recomendação personalizada de saúde ou segurança. Em emergência, ligue para os serviços de emergência.
