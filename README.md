# Atomic Punk Theme

IDE themes with an underground retro punk look from the 80s and 90s.

The code always keeps the **Atom One Dark** base (One Dark Vivid syntax colors), the palette many developers
already know. What changes from one variant to another is the IDE itself: a light or dark base and a
**core color** that shows up in subtle touches, never in your face.

Available for **IntelliJ IDEA** and the other JetBrains IDEs. Support for VS Code and other editors is planned.

<!-- TODO: add screenshots (1280x800) -->

## Variants

| Variant         | Base | Core color |
|-----------------|------|------------|
| Retro Dark Pink | Dark | `#EA005E`  |

More variants are on the way.

## Design rules

- **Code colors never change:** every variant uses One Dark Vivid syntax highlighting.
- **Neutral greys:** no blue or green tint in the UI greys.
- **The core color stays subtle:** it marks focus and accents, with a darker shade for unfocused states.
- **Git colors keep their usual meaning:** green for added, blue for modified, red for conflicts and
  untracked, grey for ignored, with a soft neon touch.

## Installation

### From JetBrains Marketplace

Coming soon.

### From disk

1. Download `atomic-punk-theme.jar` from the [Releases](https://github.com/dlplaza/atomic-punk-theme/releases) page,
   or build it yourself (see below).
2. In the IDE, open **Settings | Plugins**, click the gear icon and choose **Install Plugin from Disk...**.
3. Select the `.jar` file and restart the IDE if asked.
4. Pick a variant in **Settings | Appearance & Behavior | Appearance | Theme**.

**Requirements:** a JetBrains IDE 2025.3 or newer.

## Building from source

The build script needs Windows PowerShell 5.1 (included in Windows). The plugin itself works on any operating system.

```powershell
powershell -ExecutionPolicy Bypass -File build.ps1
```

The script packages `src/` into `dist/atomic-punk-theme.jar`.

> **Read the script before running it.** `-ExecutionPolicy Bypass` lets PowerShell run a script that
> Windows would otherwise block. `build.ps1` is short and only reads `src/` and `LICENSE`, and writes `dist/`.

## Project structure

```text
atomic-punk-theme/
├── build.ps1                       # packages src/ into the plugin .jar
└── src/                            # everything here goes into the .jar
    ├── META-INF/
    │   ├── plugin.xml              # plugin id, name, description and themes
    │   └── pluginIcon.svg          # plugin icon (40x40)
    ├── retro-dark-pink.theme.json  # UI theme: panels, tabs, buttons...
    └── retro-dark-pink.xml         # editor color scheme: code, gutter, git colors...
```

## Credits

The editor color scheme is based on the [One Dark theme](https://github.com/one-dark/jetbrains-one-dark-theme)
by Mark Skelton, licensed under the ISC License.

## License

[MIT](LICENSE) © 2026 dlplaza. The One Dark notice is included in the [LICENSE](LICENSE) file.
