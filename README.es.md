# Curador de Pedaleo Lento · ARA 6154

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara6154/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara6154/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Curador de Pedaleo Lento logo">

**Planifica paseos tranquilos en bici y síguelos sin cuenta.** Crystal, local-first, trilingual (EN/PT/ES). Family 61xx — Vacation, Leisure & Free Time; theme: Pedaleo y Paseos Lentos; role: Curador. Unique `split-diag` interface in accent #22d3ee.

## Qué hace

Planifica paseos tranquilos en bici y síguelos sin cuenta. The demo is offline and deterministic: same input, same output, every time.

- Un paseo lento que repites vence a un paseo heroico que temes.
- Revisa neumáticos, frenos y luces antes de la vista, no después.
- Calle nueva, mismo barrio: pequeños desvíos mantienen vivo el hábito.
- Rutas y notas quedan locales; nada sobre tu casa se sube.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

You need [Crystal](https://crystal-lang.org/install/) 1.10+ (no shards, stdlib only).

```sh
make build    # build bin/ara6154
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Then open <http://127.0.0.1:61540> — EN by default, PT/ES in the selector (preference saved). GitHub Pages serves `index.html` from `main`/root with the same trilingual page.

## Ejemplo real (demo determinista)

Inputs (see `exemplo/entrada.json`):

- **Paseos planificados** = `36.0`
- **Paseos ya hechos** = `11.0`
- **Paseos por semana** = `2.0`
- **Semanas restantes** = `12.0`

Outputs:

- **Paseos restantes**: `25.0`
- **Necesario por semana**: `2.08`
- **Paseos proyectados**: `35.0`
- **Progreso hasta aquí (%)**: `30.56`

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

## Privacidad

Local-first and private: no account, no cloud, no telemetry, no external requests. Your leisure notes never leave this machine.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo. No reemplaza a un profesional calificado ni a los servicios de emergencia y no da recomendación personalizada de salud o seguridad. En una emergencia, llama a los servicios de emergencia.
