# Planificador de Segunda Mano y Tesoros · ARA 4845

![demo](assets/demo.gif)

[English](README.md) · [Português](README.pt-BR.md) · [Español](README.es.md)

[![CI](https://github.com/allyxzs/ara4845/actions/workflows/ci.yml/badge.svg)](https://github.com/allyxzs/ara4845/actions/workflows/ci.yml)

<img src="assets/logo.svg" width="84" align="right" alt="Planificador de Segunda Mano y Tesoros logo">

**Planificador local de segunda mano y tesoros con metas, tareas, plazos y recordatorios en el dispositivo.** Crystal, local-first, trilingual (EN/PT/ES).

## Qué hace

Planificador local de segunda mano y tesoros con metas, tareas, plazos y recordatorios en el dispositivo. La demo es offline y determinista: misma entrada, misma salida, siempre.

- La fecha de prueba se vuelve un número semanal: piezas restantes divididas por las semanas de taller. Ajusta el ritmo, nunca el planchado o el descanso de manos y ojos.
- Busca con lista y cinta métrica: revisa costuras, cremalleras y olor a la luz del día, sabe tus medidas de memoria y deja la prenda casi perfecta para otra persona.
- El progreso es información, no presión: una semana de costura más lenta es un dato para el plan, y el descanso de manos y ojos va antes que la prisa por la prueba.
- Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; nada sobre tu armario, tus medidas corporales o ti se envía a ningún lugar.

![Screenshot](assets/print.png)

## Cómo ejecutarlo

Necesitas [Crystal](https://crystal-lang.org/install/) 1.10+ (sin shards, solo stdlib).

```sh
make demo     # deterministic demo
make serve    # web UI + API
make check    # format, specs, demo, chart diff, build
```

Luego abre <http://127.0.0.1:48450> — EN por defecto, PT/ES en el selector (preferencia guardada).

## Ejemplo real (demo determinista)

Entradas (ver `exemplo/entrada.json`):

- **Hallazgos de segunda mano planificadas** = `38.0`
- **Ya hecho** = `9.5`
- **Hecho por semana** = `1.0`
- **Semanas del plan** = `10.0`

Salidas:

- **Falta hacer**: `28.5`
- **Necesario por semana**: `2.85`
- **Proyección al plazo**: `19.5`
- **Progreso hasta aquí (%)**: `25.0`

```console
$ ./bin/ara4845 demo
Thrift & Vintage Hunting Planner
{"agent": "ara4845", "name": "Thrift & Vintage Hunting Planner", "inputs": [38.0, 9.5, 1.0, 10.0], "result": [28.5, 2.85, 19.5, 25.0]}
$ ./bin/ara4845 calculate 38.0 9.5 1.0 10.0 1
```

![Cifra principal por ritmo](assets/grafico.svg)

## API

| Route | Description |
|---|---|
| `GET /` | Interfaz web trilingüe |
| `GET /api/health` | `{"ok":true,"agent":"ara4845","port":48450}` |
| `GET /api/demo` | Demo determinista en JSON |
| `POST /api/calculate` | `{"a":..,"b":..,"c":..,"d":..,"variant":1}` → result JSON |

## Arquitectura

Programa Crystal único: núcleo de cálculo puro, CLI y `HTTP::Server` de la stdlib ligado solo a `127.0.0.1`. La página trilingüe (EN por defecto, PT, ES, preferencia guardada en `localStorage`) va incrustada en el binario; la misma fórmula corre en el navegador, la CLI y `POST /api/calculate`, y los specs fijan los tres a los mismos números.

## Privacidad

Local y privado: sin cuenta, sin nube, sin telemetría, sin peticiones externas. Tu armario y tus medidas corporales nunca salen de esta máquina; exportar e importar son archivos JSON locales bajo tu control.

## Límites honestos

Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo, y las medidas corporales quedan solo en este dispositivo. Respeta los derechos de patrones y diseños; usa patrones comerciales bajo su licencia. Busca con lista y cinta métrica: revisa costuras, cremalleras y olor a la luz del día, sabe tus medidas de memoria y deja la prenda casi perfecta para otra persona.

## Pruebas

`make check` ejecuta `crystal tool format --check`, `crystal spec` (matemática del núcleo con caso verificado a mano, factor de ritmo, validación, límites educativos en los tres idiomas, export/import local, página trilingüe, ejemplo de accesibilidad - enlace de salto, foco visible, aria-live, movimiento reducido, texto alternativo - READMEs enlazados, gráfico determinista), la demo, diff del gráfico y build limpio.

## Licencia

MIT © 2026 allyxzs. Parte de la familia ARA (48xx · Moda, Textil y Vestuario).
