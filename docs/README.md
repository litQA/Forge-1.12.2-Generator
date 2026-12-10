<img width="1000" alt="forge generator banner 1 12 2" src="https://github.com/user-attachments/assets/147e8a32-d5cf-4a7d-88be-e4475f840045" />

# Forge 1.12.2 Generator for MCreator 2026.3

MCreator generator plugin for Minecraft Forge 1.12.2, targeting MCreator 2026.3
stable build `2026.3.48716`. The plugin declares support for the complete
`2026.3.x` line.

| Property | Value |
| --- | --- |
| Plugin id | `generator-forge-1.12.2` |
| Generator id | `forge-1.12.2` |
| Plugin version | `2026.3-1.0.53.123-beta` |
| Minecraft / Forge | `1.12.2` / `14.23.5.2864` (declared compatible `2847`–`2864`) |
| Gradle for generated mods | Gradle 9.9.3 + RetroFuturaGradle 2.0.6 |
| Java for generated Gradle / MCreator | 25 (bundled MCreator JDK) |
| Java for plugin source build | 25 (Gradle 9.9.3 toolchain) |
| Java toolchain for the mod | 8 |
| License | CC BY 4.0 (see `LICENSE`) |

The generator is published at `status: dev`. Supported element coverage:

- generator foundation, creative tabs, items, recipes, blocks and block
  entities, plants, fluids
- armor, tools, shields, enchantments, attribute modifiers, item extensions,
  native loot tables, potion effects and potion items
- procedures and the 1.12.2 procedure block baseline
- dimensions, biomes, custom trees, portals and igniters, skyboxes, sounds,
  custom dimension terrain with caves and aquifers, biome weight mapping
- per-mod-relocated Mixin 0.7.11 worldgen injection
- advancements, Java structure and feature worldgen, villager professions and
  trades, commands, functions, game rules, music discs, banner patterns,
  damage types
- global workspace variables with persistent `WorldSavedData` and
  player-capability scopes, portable workspace conversion, per-block luminance
  and collision boxes, block inventories with GUI binding

The complete five-tier support matrix is in
[SUPPORT-MATRIX.md](SUPPORT-MATRIX.md) and the trigger levels are in
[TRIGGER-CLASSIFICATION.md](TRIGGER-CLASSIFICATION.md).

## Why the build chain uses RetroFuturaGradle

MCreator 2026.3 is built with Java 25. Its Gradle synchronization action
(`net.mcreator.gradle.GradleSyncBuildAction`) is a Java 25 class file (major
version 69). Legacy Gradle versions used by ForgeGradle 2.3 (Gradle 4.10.3)
cannot parse or load this class: their ASM version cannot read major version 69,
and their daemon cannot run a Java 25 action class. This is the
`Unsupported class file major version 69` failure reported when a workspace was
built with the old ForgeGradle 2.3 / Gradle 4.10.3 wrapper.

The generated mod therefore uses **RetroFuturaGradle 2.0.6** on **Gradle 9.9.3**.
Gradle 9.9.3 runs on MCreator's Java 25 runtime and can host MCreator's
synchronization action. RetroFuturaGradle keeps the 1.12.2 build semantics
(MCP snapshot `20171003`) and compiles/runs the mod with a **Java 8 toolchain**,
so generated code remains Java 8 compatible. RetroFuturaGradle 2.0.6 pins the
1.12.2 Forge dependency to 2847 internally; the generated workspace base adds a
`resolutionStrategy` override that requests `1.12.2-14.23.5.2864`. If that
artifact is not available in the local cache, the development runtime can still
use 2847; generated `mcmod.info` declares compatibility with both versions.

No MCreator "Java home override" to a JDK 8 is required anymore. Leave the
Gradle JVM at MCreator's bundled JDK (Java 25) or any JDK supported by
Gradle 9.9.3.

Production packaging uses Shadow 9.2.2. The generated `build.gradle` keeps the
development `jar` unrelocated for `runClient`, then produces a `shadowJar` that
relocates `org.spongepowered` to `org.spongepowered.<modid>` (underscores
removed) and feeds that jar to `reobfJar`. The Shadow plugin is resolved from
the Gradle Plugin Portal on the first generated build, so that build needs
network access or a populated Gradle cache.

## Block support

The generator supports these block bases:

- **Basic cube**: per-face textures (top/bottom/front/back/left/right), cube,
  cross, crop and custom JSON models, custom boolean/integer/enum properties,
  state-specific models and block state JSON;
- **Stairs**: `BlockStairs` with the full facing/half/shape block state set;
- **Slab**: bottom/top/double slab block with full block state variants, top
  placement, double-slab merging and correct double drops;
- **Fence**: `BlockFence` with multipart post/side models and an inventory model;
- **Wall**: `BlockWall` with multipart post/side models and an inventory model.

All bases support hardness, resistance, step sound, creative tabs, stack size,
rarity, optional block items with multi-tab support, self/custom drops and XP
ranges. Transparent cubes can select Cutout or Translucent render layers.

Basic cubes support custom boolean, integer and enum properties. The block
editor's state entries can assign a texture set per property combination; the
generator emits one block model per state and maps each combination to it, so
changing a property can also change the block appearance (the 2026.1 block-state
texture feature).

Block bases that are not implemented yet (leaves, trapdoors, panes, doors,
fence gates, end rods, pressure plates, buttons, flower pots and signs) stop
generation with an explicit message instead of generating a wrong model.
Multipart state editing, tile entities, inventories, energy, fluids, world
generation and tool tiers remain unavailable.

## Procedures (preview)

A minimal procedure element is available. Supported procedure blocks are:

- world/entity chat messages;
- set block and remove block;
- get the current blockstate and get/set boolean or integer blockstate
  properties (for testing trigger contexts and block state changes);
- play sound;
- give an item to a player;
- call another procedure and return values.

Standard Blockly flow, math, logic, text and local-variable blocks are provided
by MCreator itself. Procedures with return values use
`executeProcedure(Map<String, Object>)`.

## Workspace variables

Global variables are generated into a
`<basepackage>.network.<JavaModName>Variables` class. Session variables are
static fields, world and map variables use `WorldSavedData`, and player
variables use a Forge capability with login/respawn/dimension synchronization.
Variable synchronization packets share a packet id and register on both sides.

The requested types `number`, `logic`, `string`, `map`, `world`, `entity`,
`itemstack`, `direction`, `blockstate` and `registryname` are available.
`registryname` is string-backed. `world` and `map` are limited to local and
global-session scopes because they are not safely serializable; `entity` is
session-scoped in the 1.12.2 reference implementation. World/map/player scopes
are unavailable for those types for the same reason.

The following block interaction triggers can call a procedure: right click,
block added, block destroyed by a player, entity walks on the block, scheduled
tick, random tick and neighbour block change. Trigger context values are passed
through a dependency map (`world`, `x`, `y`, `z`, `entity`, `blockstate`,
`direction`, `itemstack`). Global triggers are intentionally not implemented.
Right-click procedures on slabs are not generated because the slab uses its own
activation handler for double-slab merging.

## Plants and fluids

Plants support normal, sapling, growable and double-plant modes with cross,
crop and custom JSON models, independent item textures, tooltips, drops,
placement restrictions, bonemeal procedures, light and flammability. Saplings
currently use normal plant placement and do not grow trees yet; world
generation is not implemented.

Fluids support still/flowing textures, `Fluid` registration,
`BlockFluidClassic`, bucket generation, bucket models and client fluid state
mapping. Fog, overlays, custom flow conditions and fluid block procedures are
not implemented yet.

## Tool limitations

Shields are generated as a Forge 1.12.2 `ItemShield` subclass. Blocking uses the
native use action, `isShield` damage handling, shield block/break sounds,
durability, repair items, enchantability, rarity, tooltips, tool triggers and
attribute modifiers. A `blocking` item-model predicate selects the generated
`<registryname>_0` model while the shield is raised.

Tools with multiple creative tabs override `getSubItems`, so every selected tab
is populated. Attribute modifiers use deterministic UUIDs, allowing 1.12.2 to
remove an in-hand bonus when the tool is unequipped.

Custom shield blocking models (`blockingRenderType` 1 and 2) are rejected
explicitly, and shield GUI textures are hidden by the generator definition. Custom shields cannot use
the vanilla `builtin/entity` shield renderer or banner-pattern rendering,
because Forge 1.12.2 binds those to the vanilla shield item. Shield attribute
modifiers currently apply in both hands, since per-slot attribute modifier
entries are not fully mapped yet.

Fishing rods are intentionally not adapted for the current 1.12.2 tool
implementation.

## Localization keys

Generated keys follow the exact 1.12.2 lookup paths:

| Element | Generated key |
| --- | --- |
| Item | `item.<modid>.<registryname>.name` |
| Block / plant / fluid block | `tile.<modid>.<registryname>.name` |
| Tool / shield | `item.<modid>.<registryname>.name` |
| Armor piece | `item.<modid>.<registryname>_<piece>.name` |
| Fluid | `fluid.<modid>.<registryname>` |
| Fluid bucket | `item.<modid>.<registryname>_bucket.name` |
| Enchantment | `enchantment.<modid>.<registryname>` |
| Creative tab | `itemGroup.<modid>.<registryname>` |
| Attribute | `attribute.name.<modid>.<registryname>` |

Items, blocks, plants, tools, shields and armor use a `.name` suffix because
1.12.2 `Item`/`Block` display-name lookups append it. Enchantments and fluids do
not use `.name`: their APIs add the `enchantment.`/`fluid.` prefix and translate
the resulting key directly. Attribute names are the exception that keeps
`attribute.name.` as the complete tooltip lookup prefix. Generated code and
definition keys must be kept in this form together.

## Item extensions, loot tables and potions

**Item extension** supports furnace fuel values through Forge's
`FurnaceFuelBurnTimeEvent` and custom dispenser behavior through
`BlockDispenser.DISPENSE_BEHAVIOR_REGISTRY`. Fixed and procedure-based fuel
values, fuel success conditions, dispense success conditions and returned
itemstack procedures are generated. A returned-itemstack procedure is emitted
only when its return type is actually an itemstack; void procedures fall back
to consuming one item instead of producing an invalid cast. Composting has no
1.12.2 equivalent and is excluded.

**Loot table** emits native 1.12.2 JSON under
`assets/<modid>/loot_tables/<name>.json`, registers the table through
`LootTableList`, and supports pools, rolls, bonus rolls, item/empty entries,
weights, count ranges and enchant-with-levels functions. Modern top-level table
types, entry silk-touch/fortune/explosion-decay conditions and loot modifiers
are excluded rather than emitted as invalid JSON. Block elements can enable "use
custom loot table"; the block then resolves
`assets/<modid>/loot_tables/blocks/<registryname>.json`, so a Loot table element
must be named `blocks/<registryname>`. The 2026.3 shared editor still displays
the fortune and silk-touch controls for individual entries; the 1.12.2
generator ignores those two values because its loot-table JSON template has no
equivalent conditions. MCreator generator field exclusions cannot reach
dynamically-created entry components, so hiding those controls needs an upstream
GUI change.

**Potion effect** generates a `Potion` subclass with category, color, custom
status icon, attribute modifiers, instant/beneficial flags and optional
start/tick/expire/hurt/death procedures. Attribute modifiers are removed by
their stable UUIDs when the effect expires or is cured, including milk.
Honey curing and custom particle rendering are hidden because 1.13+ APIs are
unavailable. Modern effect entries not present in 1.12.2 fall back to
`MobEffects.SPEED` through the mapping default.

**Potion item** generates a registered `PotionType` with multiple effects and
vanilla potion item localization. Custom potion types appear in the brewing
creative tab and can be converted to splash/lingering variants through generated
brewing recipes. The element uses vanilla potion, splash potion, lingering
potion and tipped-arrow items; it does not create a new item class.

## Dimensions and biomes

**Biome** generates a registered 1.12.2 `Biome` with climate, rainfall, top and
filler blocks, water/grass/foliage/sky colors, spawn entries, vanilla tree
types and optional overworld biome placement. Stronghold and village placement
are supported. Custom trees use a high-value Java generator subset: trunk,
branches, vines, fruits and minimum height. `spawnInCaves` and
`spawnBiomeNether` drive generated Mixin-based global cave/Nether biome lookup
injection. Five climate rows (`genTemperature`, `genHumidity`,
`genContinentalness`, `genErosion`, `genWeirdness`) are exposed as a 1.12.2
biome-weight proxy: each maps `abs(max-min)/4` to `0..100`, summed to `0..500`
(minimum 1). Full modern tree features, modern climate/noise semantics, custom
particles, mood/music sound fields and modern structure placement remain
hidden.

**Dimension** generates a `WorldProvider`, a `DimensionType` registration, a
custom biome provider and optional portal/igniter assets. All non-Void custom
dimensions use the generated custom noise terrain generator; Void uses a minimal
empty chunk generator. Sky light, fog/cloud height, fixed time, ambient light,
coordinate scale, respawn/bed/weather behavior and player enter/leave procedures
are mapped. Custom six-face skyboxes use a client `IRenderHandler` and workspace
textures under `assets/<modid>/textures`; biome ambient/additions sounds use a
client tick handler. Portals use a custom `ITeleporter` that finds a safe
standing position and creates a fallback platform in void dimensions. The
terrain generator supports configurable main filler, fluid, sea level,
simplified aquifers, `MapGenCaves` and `MapGenRavine`. This is dimension-only;
no main-world or vanilla Nether generation hooks are created. Custom sun/moon
rendering remains hidden.

## Tags and the Ore Dictionary

Forge 1.12.2 has no tag registry. The generator keeps MCreator's tag editor
workflow, but generates Ore Dictionary registrations instead of functional tag
files:

- `ITEMS` and `BLOCKS` tags are registered through
  `net.minecraftforge.oredict.OreDictionary.registerOre` in the generated
  `<Mod>OreDictionary` class.
- Common tag paths are translated to conventional Ore Dictionary names, for
  example `forge:ores/copper` -> `oreCopper`,
  `forge:storage_blocks/copper` -> `blockCopper`,
  `forge:ingots/copper` -> `ingotCopper`, `forge:planks` -> `plankWood`.
  Other paths fall back to `<namespace>_<path>` with non-alphanumeric characters
  replaced by underscores.
- Nested `TAG:` entries are recursively flattened. Every member is registered
  under the parent ore name and its own normalized name, with cycle protection.
- The internal `mod:` namespace is normalized to the workspace mod id, so
  editor tags and procedure literals resolve to the same Ore Dictionary names.
- Tag JSON files are not generated. The MCreator tag editor remains available,
  but 1.12.2 has no tag file format, so only the Ore Dictionary registrations are
  emitted. Remove a legacy `data/<modid>/tags` directory once when upgrading an
  existing workspace.
- Other tag types (entities, biomes, structures, functions, enchantments, ...)
  have no 1.12.2 equivalent and are not registered.

## Recipe support

- Crafting (shaped and shapeless) is generated as 1.12.2 JSON.
- Furnace smelting is registered in Java through `GameRegistry.addSmelting`.
- Brewing is generated as a per-element `IBrewingRecipe` and registered through
  `BrewingRecipeRegistry.addRecipe`; potion inputs and outputs use
  `POTION:<PotionType>` values.
- Blasting, Smoking and Campfire cooking are emitted as furnace smelting
  recipes because the corresponding 1.12.2 workstations do not exist.
- Stone cutting and Smithing recipes converted from newer workspaces generate
  no runtime recipe. The editor elements remain readable, but 1.12.2 has no
  compatible station or recipe serializer.

## Requirements

1. **MCreator 2026.3 stable build 2026.3.48716** or any later `2026.3.x`
   build. The plugin lists both the exact target build and the `2026.3.x`
   major version.
2. **JDK 25 toolchain** to compile the plugin. Gradle 9.9.3 itself can run on
   JDK 21+, so Gradle must be able to find a JDK 25 through toolchain
   auto-detection or `org.gradle.java.installations.paths`. If the JDK 25
   launcher misreports a sandboxed project directory as not writable, launch
   Gradle with JDK 21 while keeping the JDK 25 toolchain.
3. **A Java 8 toolchain** for compiling and running the generated 1.12.2 mod.
   Gradle detects a locally installed JDK 8 automatically. If none is found, the
   Foojay toolchain resolver configured in the generated `settings.gradle`
   provisions one into the Gradle user home.
4. Gradle 9.9.3 from the official `services.gradle.org` distribution. The
   wrapper downloads it on first use and caches it in the workspace-local
   Gradle user home. Generated workspaces use the same official URL. Where that
   host is unreachable, the mirror profile described below redirects the
   dependencies, not the distribution itself.

## Network and repositories

Both this project and every generated workspace pick their repositories from a
network profile, so a build started on a restricted network does not sit on
unreachable hosts:

| Property | Value |
| --- | --- |
| Gradle property | `networkProfile` |
| Environment variable | `MCREATOR_NETWORK_PROFILE` |
| Accepted values | `auto`, `official`, `cn`, `ru` |
| Default | `auto` |

* `official` uses `repo.maven.apache.org`, `maven.minecraftforge.net`,
  `repo.spongepowered.org` and the GTNH Nexus for the RetroFuturaGradle plugin.
* `cn` puts the Aliyun, Tencent Cloud and Huawei Cloud mirrors in front and
  rewrites the Forge and Mojang repositories that RetroFuturaGradle registers to
  `https://bmclapi2.bangbang93.com/maven/`. The addresses that were replaced are
  kept as trailing fallback repositories, so an artifact the mirror does not
  carry is still found.
* `ru` inserts the GitVerse mirror in front of the central repositories.
* `auto` probes the official hosts first, then the mirror hosts, and uses the
  first profile that answers. The result is cached for 30 minutes in
  `caches/mcreator-network/profile.properties` inside the Gradle user home.

The profile is resolved once in `settings.gradle` and reused for
`pluginManagement` and for the project repositories, so both the plugin
resolution and the dependency resolution follow the same decision. The build log
starts with one line that names the profile and how it was obtained:

```text
[network] profile=cn (probed)
```

`probed`, `cached`, `default` and `forced` say whether the value came from a
probe, from the cache file, from the built-in default or from an explicit
property. Pass the property on the command line to override the decision for a
single build:

```bat
gradlew.bat build -PnetworkProfile=cn -g "caches/gradle-user-home"
```

The same property can be pinned in `gradle.properties`. Generated workspaces
ship the identical two scripts in their own `gradle` folder, so a workspace can
also be built with `-PnetworkProfile=cn` or `-PnetworkProfile=official` without
editing any file.

## Build the plugin

The wrapper downloads Gradle 9.9.3 from the official distribution URL on first
use. Passing `-g` keeps the Gradle user home and every downloaded artifact
inside the project:

```bat
gradlew.bat build -g "caches/gradle-user-home"
```

The build runs the generator validator before `assemble`. The plugin archive is
written to:

```text
build/dist/generator-forge-1.12.2.zip
```

Run only the static generator validation with:

```bat
gradlew.bat validateGenerator -g "caches/gradle-user-home"
```

## Install

The build does not copy the archive anywhere. Copy the generated
`build/dist/generator-forge-1.12.2.zip` into the MCreator plugins folder and
restart MCreator:

```text
{apps_root}/{mcreator_app_folder}/plugins/{plugin_id}.zip
```

or the user plugins folder:

```text
%USERPROFILE%\.mcreator\plugins\
```

The plugin declares `weight: 100`, so its `forge-1.12.2` resources take
precedence over resources of the same generator name shipped by other plugins.

## Create a workspace

1. Create a new MCreator workspace, open the generator selection and choose
   **Forge for 1.12.2 (14.23.5.2864)**; existing 2847 development caches remain
   usable because the generated mod accepts both versions.
2. Keep MCreator's Gradle Java home override at the default Java 25 runtime (do
   not point it to JDK 8; Gradle 9.9.3 requires Java 17+). The Java 8 toolchain is
   handled by Gradle/RetroFuturaGradle.
3. Build the generated project with MCreator or from the workspace folder with
   `gradlew.bat build -g "caches/gradle-user-home"`.

If a workspace was created with an older plugin build, recreate it or replace
its `build.gradle`, `settings.gradle`, `gradle.properties` and wrapper files with
the new workspace base before retrying.

## Local cache policy

- The wrapper itself keeps the default Gradle user home. Builds that must stay
  inside the project pass `-g "<workspace>/caches/gradle-user-home"` or export
  `GRADLE_USER_HOME` to that folder before running `gradlew`. Build commands in
  this README use the explicit `-g` form.
- `gradle-wrapper.properties` points to the official Gradle 9.9.3 distribution;
  the first build downloads it into the Gradle user home in use.
- RetroFuturaGradle stores MCP, Forge userdev, vanilla jars, assets and the
  decompiled cache inside the Gradle user home, which is the workspace-local
  `caches/gradle-user-home` folder when a build uses the `-g` form above.
- MCreator's Tooling API removes `GRADLE_USER_HOME` from the child environment
  and does not expose a generator-level cache setting. Caches produced by a
  Gradle build started by MCreator itself are therefore controlled by MCreator,
  not by this generator. Use the project wrapper for strict local caching.

## Project layout

```text
plugin-branch-2026.3/
  build.gradle, settings.gradle, gradle.properties
  gradlew, gradlew.bat, gradle/wrapper/
  LICENSE, CHANGELOG.md
  docs/
    README.md
    SUPPORT-MATRIX.md
    THIRD-PARTY-NOTICES.md
    TRIGGER-CLASSIFICATION.md
    LICENSE-APACHE-2.0.txt
    NOTICE.txt
  tools/lib/                      bundled validator dependencies (Apache 2.0)
  src/validator/java/             static generator validator
  src/main/resources/
    plugin.json
    forge-1.12.2/
      generator.yaml
      *.definition.yaml           mod element definitions
      mappings/                   MCP name mappings and data lists
      templates/                  FreeMarker templates
      utils/                      shared template helpers
      workspacebase/              Gradle project template for generated mods
      workspace.gitignore
```

## Validation

The generator validator checks YAML structure, mappings and FreeMarker syntax
before packaging. Representative block, item, entity, GUI, dimension, biome,
procedure and Mixin templates are rendered with mock data and compiled against
1.12.2. The generated-workspace chain is built with Gradle 9.9.3 on Java 25.

Machine-specific build artifacts and installation paths are not part of the
source tree. The distributable archive is written to
`build/dist/generator-forge-1.12.2.zip`.

## Attribution

- Generator architecture and 1.12.2 API templates are based on the Apache-2.0
  licensed `MCreator/Generator-Forge-1.12.2` project (tag `2021.1-v4.0.1`).
  The Apache license and NOTICE are included as `LICENSE-APACHE-2.0.txt` and
  `NOTICE.txt`.
- The 2026.3 generator format, mappings layout and feature baseline were derived
  from MCreator's `generator-26.3.x` and `forge-1.16.5` generators.
- The generated mod build chain uses RetroFuturaGradle 2.0.6 (LGPL-2.1), fetched
  as a build-time Gradle plugin from the GT New Horizons Maven repository. No
  RetroFuturaGradle code is bundled in this plugin archive.
- All new files in this repository are licensed under CC BY 4.0 unless a
  file states otherwise.
