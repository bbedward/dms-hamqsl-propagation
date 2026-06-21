# AGENTS.md - HamQSL Propagation

## Project Overview

A DankMaterialShell (DMS) DankBar widget for displaying ham radio propagation data from HamQSL.

**Language**: QML (Qt Modeling Language)  
**Type**: DankBar widget plugin for DankMaterialShell  
**Plugin ID**: `hamqslPropagation`  
**Data Source**: `https://www.hamqsl.com/solarxml.php`  
**Version**: 0.1.0

## Architecture Overview

```
HamQSL XML feed
      |
      v
XMLHttpRequest in HamQSLPropagationWidget.qml
      |
      v
Text-first XML parsing
      |
      +--> compact/vertical bar pill
      |
      +--> scrollable propagation popout
```

## Core Files

- `plugin.json` - DMS manifest, permissions, component paths, and metadata.
- `HamQSLPropagationWidget.qml` - Network polling, XML parsing, bar pills, color mapping, and popout UI.
- `HamQSLPropagationSettings.qml` - Display mode, band group, band time, refresh interval, and footer settings.
- `README.md` - Installation, usage, development, and troubleshooting documentation.

## Important Behavior

- HamQSL asks consumers to update XML/RSS data hourly. Keep the minimum refresh interval at 60 minutes unless their guidance changes.
- The widget parses `responseText` before using `responseXML`. Qt's XML DOM behavior can differ from browser JavaScript, and text parsing has been more reliable for this simple feed.
- The popout root must report a real implicit size. If the root item collapses, DMS may render an empty popup only a few pixels high.
- `Icon only` display mode is intentionally the smallest bar footprint for narrow laptop displays.
- Settings are read from `pluginData`; keep defaults resilient when keys are absent.

## Development Workflow

### Local install

```bash
mkdir -p ~/.config/DankMaterialShell/plugins/
ln -sfn /path/to/dms-hamqsl-propagation ~/.config/DankMaterialShell/plugins/hamqslPropagation
```

### Reload during development

```bash
dms ipc call plugins reload hamqslPropagation
```

### Static checks

```bash
jq . plugin.json
qmlformat HamQSLPropagationWidget.qml >/dev/null
qmlformat HamQSLPropagationSettings.qml >/dev/null
```

### Manual checks

- Widget loads without a parse error.
- `Icon only` is narrow enough for a small laptop DankBar.
- Compact and minimal display modes still show meaningful propagation status.
- Popout shows content, has usable height, and scrolls instead of clipping.
- Refresh button fetches data without clearing previously loaded data permanently on transient failures.

## Maintenance Notes

- Keep network access limited to HamQSL unless a future release intentionally supports multiple sources.
- Avoid adding generated assets or local DMS state files to the repo.
- Prefer concise bar labels; detailed data belongs in the popout.
- Use `Theme.success`, `Theme.primary`, and `Theme.error` for condition quality colors because those tokens are used elsewhere in the plugin ecosystem.

## Author

**Maintainer**: devnullvoid  
**AI-Friendly**: This document helps future agents avoid regressions in polling frequency, XML parsing, popout sizing, and small-screen bar width.
