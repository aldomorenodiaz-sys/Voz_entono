<p align="center">
  <img src="assets/branding/logo_mark_1024.png" width="120" alt="Logo de Voz en Tono">
</p>

<h1 align="center">Voz en Tono</h1>
<p align="center"><b>Afina tu voz. Canta con confianza.</b></p>

App gratuita (con anuncios, nunca mientras cantas) para Android e iOS que ayuda a cantar afinado.

## Fase 1

| Función | Estado |
|---|---|
| Afinador de voz en vivo | Diseño listo, modo demostración |
| Modo escala (detectar tonalidad y cantar dentro de ella) | Diseño listo |
| Primera y segunda voz en vivo | Diseño listo, cálculo de armonía diatónica funcionando |
| Test de tipo de voz | Diseño listo |
| ¿Me queda esta canción? | Diseño listo |
| Calentamiento diario con racha | Diseño listo |

El motor de audio (micrófono, detección de tono YIN/MPM y detección de tonalidad) se conecta en la siguiente etapa.

## Cómo ejecutarla

Requiere [Flutter](https://docs.flutter.dev/get-started/install) 3.32 o superior (probado en 3.32 y 3.50).

```bash
flutter pub get
flutter run            # en un teléfono o emulador conectado
flutter run -d chrome  # vista rápida en el navegador
flutter test
```

## Estructura

```
lib/
  app.dart                 MaterialApp, tema y rutas
  core/
    theme/                 colores de marca y tema claro/oscuro
    layout/                tamaños de pantalla y widgets responsivos
    router/                rutas (go_router) y menú
    music/                 notas, escalas y armonía
    widgets/               logo, piano, tarjetas y componentes comunes
  features/
    splash/                pantalla de inicio con logo
    shell/                 menú: barra inferior / riel / barra lateral
    home/ tuner/ practice/ my_voice/ warmup/ settings/
assets/
  branding/                logo en SVG y PNG
  fonts/                   Outfit e Inter (licencia OFL)
```

## Diseño responsivo

| Ancho | Menú |
|---|---|
| Menos de 600 dp (teléfono) | Barra inferior con 5 secciones |
| 600 a 1023 dp (tablet, teléfono en horizontal) | Riel lateral con iconos |
| 1024 dp o más (tablet grande, escritorio) | Barra lateral con logo y racha |

## Capturas

<p>
  <img src="docs/capturas/movil-inicio.png" width="240">
  <img src="docs/capturas/movil-afinador.png" width="240">
</p>
<img src="docs/capturas/escritorio-inicio.png" width="720">
