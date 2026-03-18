# Noctalia Dynamic UI Plugin

Render ad-hoc panel interfaces by sending JSON payloads to a Noctalia plugin over IPC.

## What it does

- Exposes a small, reusable QML component library.
- Persists the latest interface payload in plugin settings.
- Opens a panel that renders that payload through a recursive schema renderer.

This first version is intentionally constrained: it accepts a safe JSON schema rather than raw QML strings.

The component direction is inspired by `codegod100/desktop-file-search`: a small design system of surfaces, search affordances, detail cards, and result tiles is a better fit for dynamic payload UIs than exposing only raw rows and columns.

## Files

```text
.
├── manifest.json
├── Main.qml
├── Panel.qml
├── DynamicNode.qml
└── README.md
```

## Install

```bash
ln -s /home/nandi/code/abstract ~/.config/noctalia/plugins/noctalia-dynamic-ui
```

Enable it in `~/.config/noctalia/plugins.json`:

```json
{
  "states": {
    "noctalia-dynamic-ui": {
      "enabled": true
    }
  }
}
```

## IPC

```bash
qs -c noctalia-shell ipc call plugin:noctalia-dynamic-ui toggle
qs -c noctalia-shell ipc call plugin:noctalia-dynamic-ui clearInterface
qs -c noctalia-shell ipc call plugin:noctalia-dynamic-ui setTitle "Incident HUD"
qs -c noctalia-shell ipc call plugin:noctalia-dynamic-ui setInterface '<JSON>'
qs -c noctalia-shell ipc call plugin:noctalia-dynamic-ui showInterface '<JSON>' "Incident HUD"
```

## Payload schema

Each node has this shape:

```json
{
  "type": "column",
  "props": {},
  "children": []
}
```

Supported component types:

- `column`
- `row`
- `surfaceCard`
- `detailCard`
- `detailRow`
- `headline`
- `text`
- `infoBadge`
- `actionButton`
- `searchField`
- `resultTile`
- `divider`
- `spacer`

## Example payload

```json
{
  "type": "column",
  "props": { "spacing": 16 },
  "children": [
    {
      "type": "detailCard",
      "props": { "title": "Ship Status" },
      "children": [
        { "type": "text", "props": { "text": "Docking queue is backed up by 4 jobs." } },
        { "type": "searchField", "props": { "placeholderText": "Filter incidents..." } },
        { "type": "divider" },
        {
          "type": "row",
          "props": { "spacing": 8 },
          "children": [
            { "type": "infoBadge", "props": { "text": "critical" } },
            { "type": "infoBadge", "props": { "text": "bay-12" } }
          ]
        },
        { "type": "detailRow", "props": { "label": "Owner", "value": "Dockmaster" } },
        { "type": "actionButton", "props": { "text": "Acknowledge", "actionId": "ack-alert", "payload": { "queue": 4 } } }
      ]
    },
    {
      "type": "resultTile",
      "props": {
        "title": "Overflow queue",
        "subtitle": "4 jobs waiting for clearance",
        "meta": "click emits actionId if present",
        "actionId": "open-queue"
      }
    }
  ]
}
```

Example call:

```bash
qs -c noctalia-shell ipc call plugin:noctalia-dynamic-ui showInterface '{"type":"column","props":{"spacing":16},"children":[{"type":"detailCard","props":{"title":"Ship Status"},"children":[{"type":"text","props":{"text":"Docking queue is backed up by 4 jobs."}},{"type":"searchField","props":{"placeholderText":"Filter incidents..."}},{"type":"divider"},{"type":"row","props":{"spacing":8},"children":[{"type":"infoBadge","props":{"text":"critical"}},{"type":"infoBadge","props":{"text":"bay-12"}}]},{"type":"detailRow","props":{"label":"Owner","value":"Dockmaster"}},{"type":"actionButton","props":{"text":"Acknowledge","actionId":"ack-alert","payload":{"queue":4}}}]},{"type":"resultTile","props":{"title":"Overflow queue","subtitle":"4 jobs waiting for clearance","meta":"click emits actionId if present","actionId":"open-queue"}}]}' "Incident HUD"
```

## Next steps

Useful follow-ons if you want to push this further:

- Add richer widgets like lists, tabs, progress bars, and icon-backed delegates.
- Replace the current settings-based action handoff with a real callback bridge.
- Split the renderer into a formal component registry module if the schema grows.
