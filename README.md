# My First Minecraft Mod (Fabric 1.21.1)

## Prerequisites (already installed)
- **Java 21** — `/usr/local/opt/openjdk@21/` (via Homebrew)
- **VS Code** with Java Extension Pack + Gradle extension
- **Prism Launcher** — for testing built mods in a real Minecraft instance

## Quick Start

All commands use `./dev.sh` which sets `JAVA_HOME` to Java 21 automatically.

```bash
# Build the mod
./dev.sh build

# Launch Minecraft with your mod (first run downloads ~1GB of assets)
./dev.sh runClient

# Launch a dedicated server with your mod
./dev.sh runServer

# Regenerate decompiled Minecraft sources (for code navigation)
./dev.sh genSources
```

## Opening in VS Code

```bash
code /Users/natefinch/src/github.com/natefinch/minecraft-mods/my-first-mod
```

VS Code is preconfigured (`.vscode/settings.json`) to use Java 21 for this project.

## Project Structure

```
src/
├── main/java/com/example/       # Shared (client+server) mod code
│   ├── ExampleMod.java          # Entry point (ModInitializer)
│   └── mixin/ExampleMixin.java  # Example Mixin
├── main/resources/
│   ├── fabric.mod.json          # Mod manifest
│   └── modid.mixins.json        # Mixin config
└── client/java/.../             # Client-only code
    └── ExampleModClient.java    # ClientModInitializer
```

## Key Files to Edit

| File | Purpose |
|------|---------|
| `src/main/java/.../ExampleMod.java` | Main mod logic — register items, blocks, events |
| `src/main/resources/fabric.mod.json` | Mod metadata — name, ID, dependencies |
| `gradle.properties` | Version pins for MC, Fabric Loader, Fabric API |
| `src/main/resources/modid.mixins.json` | Mixin class declarations |

## Testing Your Built Mod in Prism Launcher

1. Open **Prism Launcher** → Create new instance → Select Minecraft 1.21.1
2. Edit instance → Install Fabric loader
3. Copy `build/libs/modid-1.0.0.jar` to the instance's `mods/` folder
4. Launch and verify

## Development Workflow

1. Edit code in VS Code
2. `./dev.sh runClient` launches MC with your mod loaded (hot-reload for resources)
3. For Java changes, restart `runClient` (or use debug mode for method-body hotswap)
4. `./dev.sh build` produces the distributable JAR in `build/libs/`

## Reference

See `../minecraft-modding-guide.md` for the comprehensive modding guide covering
Mixins, registration, events, publishing, and more.

## License

This template is available under the CC0 license. Feel free to learn from it and incorporate it in your own projects.
