# Third-Party Notices

This project contains and derives from the following third-party components.

## Apache FreeMarker 2.3.35

- Files: `tools/lib/freemarker-2.3.35.jar`
- License: Apache License 2.0
- Copyright: The Apache Software Foundation
- Purpose: FreeMarker syntax validation in the bundled generator validator.

## SnakeYAML Engine 3.2

- Files: `tools/lib/snakeyaml-engine-3.2.jar`
- License: Apache License 2.0
- Copyright: SnakeYAML contributors
- Purpose: YAML validation in the bundled generator validator.

## MCreator Generator-Forge-1.12.2 (reference)

- Source: `https://github.com/MCreator/Generator-Forge-1.12.2`, tag
  `2021.1-v4.0.1`
- License: Apache License 2.0
- Copyright: Pylo and the MCreator contributors
- Purpose: 1.12.2 generator architecture, MCP name mappings and API templates
  used as the migration source.

The full Apache License 2.0 text is included in `LICENSE-APACHE-2.0.txt` and the
upstream NOTICE text is included in `NOTICE.txt`.

## RetroFuturaGradle 2.0.6

- Source: `https://github.com/GTNewHorizons/RetroFuturaGradle`, version `2.0.6`
- License: GNU Lesser General Public License 2.1
- Purpose: build-time Gradle plugin used by generated mods to compile and run
  Forge 1.12.2 projects on Gradle 9.9.3 with a Java 8 toolchain.
- Distribution: fetched at build time from the GT New Horizons Maven repository
  (`https://nexus.gtnewhorizons.com/repository/public/`). No
  RetroFuturaGradle code is bundled in this plugin archive.

## Gradle wrapper

The `gradlew`, `gradlew.bat` and `gradle/wrapper` files use the Gradle 9.9
wrapper series and are licensed under the Apache License 2.0. The plugin and
generated-workspace wrapper properties resolve the official Gradle 9.9.3
distribution.
