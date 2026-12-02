<img width="1000" alt="forge generator banner 1 12 2" src="https://github.com/user-attachments/assets/147e8a32-d5cf-4a7d-88be-e4475f840045" />

# Forge 1.12.2 Generator for MCreator 2026.3

MCreator generator plugin for Minecraft Forge 1.12.2, targeting MCreator 2026.3
stable build `2026.3.48716` (`MCreator20263`). The plugin declares support for
the complete `2026.3.x` line.

| Property | Value |
| --- | --- |
| Plugin id | `generator-forge-1.12.2` |
| Generator id | `forge-1.12.2` |
| Plugin version | `2026.3-1.0.52.122-beta` |
| Minecraft / Forge | `1.12.2` / `14.23.5.2864` (declared compatible `2847`–`2864`) |
| Gradle for generated mods | Gradle 9.9.2 + RetroFuturaGradle 2.0.6 |
| Java for generated Gradle / MCreator | 25 (bundled MCreator JDK) |
| Java for plugin source build | 25 (Gradle 9.9.2 toolchain) |
| Java toolchain for the mod | 8 |
| License | CC BY 4.0 (see `LICENSE`) |

Current snapshot: `2026.3-1.0.52.122-beta`. This release targets MCreator 2026.3
stable build `2026.3.48716`, supports the `2026.3.x` line, updates the plugin
and generated-workspace Gradle wrappers to 9.9.2, and aligns the plugin
metadata and license with the project data table. The generator itself remains
`status: dev`; the target platform is stable, but the generator is not being
declared stable in this round. It includes the generator
foundation, creative tabs, items, recipes, blocks, plants, fluids, tools,
armor, enchantments, attributes, item extensions, native loot tables, potion
effects/items, procedures, dimensions, biomes, custom trees, portals/igniters,
skyboxes, sounds, custom dimension terrain with caves/aquifers, five-range
biome weight mapping, per-mod-relocated Mixin 0.7.11 worldgen injection,
advancements, Java structure/feature worldgen, villager professions/trades,
commands, functions, game rules, music discs, banner patterns, damage types,
native procedure triggers, global workspace variables with persistent
WorldSavedData/player-capability scopes, portable workspace conversion, and the
1.12.2 procedure block baseline. The 1.0.35.102 runtime compatibility pass adds
recursive nested-tag flattening, namespace-normalized Ore Dictionary lookups,
1.13-to-1.12 texture aliases, sorted blockstate variant keys, context-aware
loot-table loading and dedicated-server-safe proxy isolation. The 1.0.36.103
interaction compatibility pass adds multi-box custom block collision boxes,
block inventories with GUI binding, item on-use procedure hooks, a 1.12.2
block-inventory bridge for inventory-consuming procedures, boxed-number procedure dependency
casts, and safer item placement/teleport checks. The 1.0.37.104 stabilization
pass adds itemless block-tag registration, flowing-fluid aliases, corrected GUI
slot placement checks, non-full multi-box selection/collision, deterministic
item on-use results, and mob-effect expiry guards that prevent the mob effect
recursion or lingering. The 1.0.38.105 pass adds safe advancement lookups,
suffixed crop-property resolution, and per-state custom collision boxes for
integer block properties. The 1.0.39.106 pass correctly maps block
`onTickUpdate` to `randomTick` when `tickRandomly` is enabled and no longer
reschedules zero-rate update ticks every game tick. The 1.0.40.107 pass
preserves tile-entity inventories through same-block state updates. The
1.0.41.108 pass makes the command-based inventory read non-destructive. The
1.0.42.109 pass replaces NeoForge item handler capabilities with the 1.12.2
`IInventory` API and requests Forge 2864 for generated workspaces. The 1.0.49.116
pass stops emitting tag JSON files, removes the mixin debug launch flag, and
declares a 2847–2864 compatibility range in `mcmod.info`. The 1.0.50.118 pass
relocates the embedded Mixin runtime to `org.spongepowered.<modid>` with Shadow
9.2.2, so production jars do not share the global `org.spongepowered` namespace;
the development jar keeps the original tweaker for `runClient`. The
1.0.51.120/1.0.51.121 MCreator-stable-target passes change no generator
templates. The 1.0.52.122 pass adds per-block luminance: fixed values from 0
to 15 and numeric procedure-driven values, with the editor field exposed and
state-aware light updates.
The complete five-tier support matrix is in
[SUPPORT-MATRIX.md](SUPPORT-MATRIX.md); trigger levels are in
[TRIGGER-CLASSIFICATION.md](TRIGGER-CLASSIFICATION.md); known
limitations and the migration rationale are in
[MIGRATION-REPORT.md](MIGRATION-REPORT.md).

## Why the build chain uses RetroFuturaGradle

MCreator 2026.3 is built with Java 25. Its Gradle synchronization action
(`net.mcreator.gradle.GradleSyncBuildAction`) is a Java 25 class file (major
version 69). Legacy Gradle versions used by ForgeGradle 2.3 (Gradle 4.10.3)
cannot parse or load this class: their ASM version cannot read major version 69,
and their daemon cannot run a Java 25 action class. This is the
`Unsupported class file major version 69` failure reported when a workspace was
built with the old ForgeGradle 2.3 / Gradle 4.10.3 wrapper.

The generated mod therefore uses **RetroFuturaGradle 2.0.6** on **Gradle 9.9.2**.
Gradle 9.9.2 runs on MCreator's Java 25 runtime and can host MCreator's
synchronization action. RetroFuturaGradle keeps the 1.12.2 build semantics
(MCP snapshot `20171003`) and compiles/runs the mod with a **Java 8 toolchain**,
so generated code remains Java 8 compatible. RetroFuturaGradle 2.0.6 pins the
1.12.2 Forge dependency to 2847 internally; the generated workspace base adds a
`resolutionStrategy` override that requests `1.12.2-14.23.5.2864`. If that
artifact is not available in the local cache, the development runtime can still
use 2847; generated `mcmod.info` declares compatibility with both versions.

No MCreator "Java home override" to a JDK 8 is required anymore. Leave the
Gradle JVM at MCreator's bundled JDK (Java 25) or any JDK supported by
Gradle 9.9.2.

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
2. **JDK 25 toolchain** to compile the plugin. Gradle 9.9.2 itself can run on
   JDK 21+, so Gradle must be able to find a JDK 25 through toolchain
   auto-detection or `org.gradle.java.installations.paths`. If the JDK 25
   launcher misreports a sandboxed project directory as not writable, launch
   Gradle with JDK 21 while keeping the JDK 25 toolchain.
3. **A Java 8 toolchain** for compiling and running the generated 1.12.2 mod.
   Gradle detects a locally installed JDK 8 automatically. If none is found, the
   Foojay toolchain resolver configured in the generated `settings.gradle`
   provisions one into the Gradle user home.
4. Gradle 9.9.2 from the official `services.gradle.org` distribution. The
   wrapper downloads it on first use and caches it in the workspace-local
   Gradle user home. Generated workspaces use the same official URL.

## Build the plugin

The wrapper downloads Gradle 9.9.2 from the official distribution URL on first
use and keeps its caches inside the project:

```bat
gradlew.bat build
```

The build runs the generator validator before `assemble`. The plugin archive is
written to:

```text
build/dist/generator-forge-1.12.2.zip
```

Run only the static generator validation with:

```bat
gradlew.bat validateGenerator
```

## Install

The build does not copy the archive anywhere. Copy the generated
`build/dist/generator-forge-1.12.2.zip` into the MCreator plugins folder and
restart MCreator:

```text
<MCreator installation>/plugins/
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
   not point it to JDK 8; Gradle 9.9.2 requires Java 17+). The Java 8 toolchain is
   handled by Gradle/RetroFuturaGradle.
3. Build the generated project with MCreator or from the workspace folder with
   `gradlew.bat build`.

If a workspace was created with an older plugin build, recreate it or replace
its `build.gradle`, `settings.gradle`, `gradle.properties` and wrapper files with
the new workspace base before retrying.

## Local cache policy

- `gradlew` / `gradlew.bat` of this project and of the generated workspace set
  `GRADLE_USER_HOME` to `<project>/caches/gradle` when the variable is not
  already defined.
- `gradle-wrapper.properties` points to the official Gradle 9.9.2 distribution;
  the first build downloads it into the workspace-local Gradle user home.
- RetroFuturaGradle stores MCP, Forge userdev, vanilla jars, assets and the
  decompiled cache inside the Gradle user home, which is the workspace-local
  `caches/gradle` folder when the wrapper is used.
- MCreator's Tooling API removes `GRADLE_USER_HOME` from the child environment
  and does not expose a generator-level cache setting. Caches produced by a
  Gradle build started by MCreator itself are therefore controlled by MCreator,
  not by this generator. Use the project wrapper for strict local caching; see
  `MIGRATION-REPORT.md`.

## Project layout

```text
plugin-branch-2026.3/
  build.gradle, settings.gradle, gradle.properties
  gradlew, gradlew.bat, gradle/wrapper/
  LICENSE, CHANGELOG.md
  docs/
    README.md
    MIGRATION-REPORT.md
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

## Verification performed for the current snapshot

1. The plugin build with Java 25 completed with `BUILD SUCCESSFUL`, producing
   `build/dist/generator-forge-1.12.2.zip` version `2026.3-1.0.51.121-beta`.
   The wrapper resolves the official Gradle 9.9.2 distribution; validation
   used Gradle 9.9.2 on Java 25.
2. Generator validator on processed resources (YAML, mappings, FreeMarker
   syntax, template references): `VALIDATION PASSED` (82 YAML documents, 759
   FTL templates, 144 template references).
3. A converted test workspace was regenerated locally with 487 elements and
   `failed=0`. Its generated block and entity inventory procedures use
   `IInventory`, and the generated sources contain no `IItemHandler`,
   `CapabilityItemHandler` or `IItemHandlerModifiable` references.
4. The enchantment and armor templates were rendered with FreeMarker using the
   test element data, then compiled with `javac --release 8`: `PASSED`.
5. The generated shield class shape was compiled against the test workspace's
   1.12.2 classes with `javac --release 8`: `PASSED`.
6. The generated `blocking` item-model override and `<registryname>_0` model
   were validated as JSON and checked for the `minecraft:blocking` predicate and
   generated model path.
7. The test workspace language file was checked for every canonical item, block,
   tool, shield, armor, fluid and enchantment key; no expected key is missing.
8. Item extension, loot table, potion effect and potion item templates were
   rendered with FreeMarker using mock element data, then compiled with
   `javac --release 8`: `PASSED`.
9. The rendered loot table JSON parsed successfully and contains native 1.12.2
   pool names, roll/entry/function fields.
10. A void dispense-result procedure was rendered and compiled with
    `javac --release 8`: `PASSED`; no `void`-to-`ItemStack` cast is emitted.
11. A direct 1.12.2 attribute-map probe confirmed that the generated potion
    effect applies and removes both movement-speed and max-health modifiers by
    UUID.
12. MCreator's actual fixed-value `NumberProcedure` object was rendered through
    `elementinits/fuels.java.ftl` and compiled with `javac --release 8`:
    `PASSED`; the fuel class is generated without treating the fixed value as a
    callable procedure.
13. A generated multi-tab pickaxe was rendered and compiled with
    `javac --release 8`; a direct 1.12.2 attribute-map probe confirmed its
    deterministic movement-speed modifier is removed on unequip
    (`0.7 -> 3.7 -> 0.7`).
14. Biome and dimension templates were rendered with FreeMarker and compiled
    with `javac --release 8` for Normal, Nether, End, Void and custom-effects
    variants; the combined biome/dimension/mod templates also compile.
15. A metadata block reference (`Blocks.STONE#3`) was rendered as
    `Blocks.STONE.getStateFromMeta(3)` and compiled successfully.
16. Biome spawn entries using `EntityZombie` and `EntityEnderman` were rendered
    with fully-qualified vanilla entity classes and compiled successfully.
17. Portal/igniter, skybox, biome sound, custom-tree and custom-teleporter
    templates were rendered and compiled with `javac --release 8`; portal JSON
    models parsed, and the generated block/item registries compiled.
18. The custom terrain generator's noise, filler/fluid/sea-level and aquifer
    path was rendered and compiled with `javac --release 8`.
19. Worldgen hooks and the `World#getBiome` Mixin class were rendered and
    compiled with `javac --release 8` against Mixin 0.7.11 and the patched
    Minecraft classes; the generated Mixin JSON parsed successfully.
20. The built zip was copied to
    `apps/MCreator20263/plugins/generator-forge-1.12.2.zip`; source and
    installed SHA-256 hashes match.
21. Living entity, projectile, boat, GUI, overlay, key binding and particle
    templates were rendered with representative data and compiled with
    `javac --release 8` against the patched 1.12.2 client and Forge.
22. All 27 AI task templates, the GUI procedure templates and custom Java
    model renderers were rendered and compiled with zero errors.
23. The next-batch advancement, structure/feature, villager trade/profession,
    command/function, game-rule and music-disc templates were rendered with
    representative data and compiled with `javac --release 8`: `PASSED`.
24. The plugin build reported `VALIDATION PASSED` and `BUILD SUCCESSFUL` for
    `2026.3-1.0.38.105-beta`.
25. The variable render probe generated the variables class and proxies for all
    configured types/scopes; the generated Java compiled with `compileJava`
    without javac errors.
26. The plugin and generated-workspace wrappers resolve the official Gradle
    9.9.2 distribution; the stable-upgrade build and generated-workspace chain
    were validated with Gradle 9.9.2 on Java 25. The generated-workspace build
    chain is otherwise unchanged from the validated 1.0.50.118 base.
27. A headless plugin load packaged the custom variable labels; the previous
    missing-label warnings for `map`, `world` and `registryname` are gone and the
    plugin reports `failed=0`.
28. A headless `WorkspaceGeneratorSetup.setupWorkspaceBase` run replaced a
    deliberately stale Fabric `build.gradle` with the Forge
    RetroFuturaGradle base. The copied script contains no unescaped Groovy
    interpolation, and later generator `subversion` bumps force the same setup for
    workspaces created with an older base.
29. The four test workspaces were regenerated through the real MCreator
    generation path and built with `compileJava` and `build`; all produced
    `BUILD SUCCESSFUL` and normal mod jars. Their command argument dispatch,
    door/trapdoor/fence-gate models, custom projectiles, custom JSON item models
    and XP triggers are covered by this run. All four were also launched through
    `runClient` and completed Forge mod loading without mod-initialization
    crashes; gameplay behavior still requires a real client test.
30. The 1.0.35.102 runtime pass was verified against the four test workspaces:
    - Ore Dictionary registration now contains the flattened parent and leaf
      composite tags.
    - Generated texture references use 1.12.2 aliases such as
      `minecraft:blocks/stone_granite` and
      `minecraft:blocks/wool_colored_yellow`.
    - Converted blockstates emit sorted keys such as
      `level=0,state=inactive`; the client no longer reports missing variants.
    - All four final clients joined an integrated world; the dedicated server
      also loaded without texture, model, Ore Dictionary or loot JSON errors.
      Manual tag right-click and placement interaction remains for user testing.
31. The 1.0.36.103 interaction pass was verified against the four workspaces:
    - Every workspace regenerates, compiles, builds and reaches Forge mod
      loading with the rebuilt mod jar; no startup, model, Ore Dictionary or
      loot-table errors remain.
    - Generated block classes contain per-box collision and a union selection
      box for custom `boundingBoxes`, with slabs and non-collidable blocks
      excluded from duplicate overrides.
    - Block inventories persist through `IInventory` NBT and bound GUIs use the
      tile inventory; the block GUI button reads and clears that inventory.
    - Item `onRightClickedOnBlock` procedures generate `onItemUse`, and the
      teleport water comparison uses the target block state correctly.
    - Manual GUI, collision and right-click gameplay checks remain for the
      user's real-client test.
32. The 1.0.37.104 stabilization pass was verified against the four workspaces:
    - Every workspace regenerates with `failed=0` and completes a fresh
      `gradlew build`.
    - The generated block-tag registry preserves itemless crop/plant/fluid
      block tags; Ore Dictionary and block-tag procedure lookups consult it.
    - GUI slot placement conditions are negated for `isItemValid`, mob-effect
      expiry removes a same-effect re-add, and custom multi-box
      selection/collision uses the first box while retaining per-box collision.
    - Item on-use procedures return `EnumActionResult.SUCCESS`; manual milk,
      natural-expiry, collision, GUI, tagged right-click, farmland and part-block
      placement behavior remains for the user's real-client test.
33. The 1.0.38.105 regression pass was verified against all four workspaces:
    - Advancement checks emit null-safe `hasAdvancement` calls; missing
      advancement IDs no longer reach `getProgress(null)`.
    - Crop procedures resolve suffixed properties such as `age_7`, so tagged
      right-click ripening writes the advanced crop state.
    - Per-state collision boxes are generated for integer properties; full-only
      state boxes are skipped and farmland keeps its partial top-level box.
    - All four workspaces regenerate with `failed=0` and complete a fresh
      `gradlew build`; manual in-game retesting remains for the user.
34. The 1.0.49.116 build was validated with `VALIDATION PASSED` (82 YAML
    documents, 759 FTL templates, 144 template references) and
    `BUILD SUCCESSFUL`. A probe workspace regenerated 488 elements with
    `failed=0` and no `data/<modid>/tags` directory.
35. Forge resolution was checked in a generated Gradle project:
    `net.minecraftforge:forge:1.12.2-14.23.5.2847 -> 1.12.2-14.23.5.2864`.
    The actual development runtime still uses 2847 when the 2864 universal or
    userdev artifact is not present in the cache.
36. The 1.0.50.118 Shadow pass was validated with the exact workspace-base
    `build.gradle` and a real `World#getWorldTime` mixin. The development jar
    kept the original Mixin namespace and `TweakClass`; the shadow and
    reobfuscated production jars contained 476 relocated class references,
    zero `org/spongepowered/asm` references, relocated service files, the
    relocated `TweakClass`, and the generated refmap. A fresh `reobfJar`
    completed successfully, and `runClient` applied the mixin and reached an
    integrated world. The plugin build reported `VALIDATION PASSED` (82 YAML
    documents, 759 FTL templates, 144 template references) and
    `BUILD SUCCESSFUL`; the installed ZIP is 472479 bytes with SHA-256
    `5F9E0DCD8EFFD5247C685480E6308464E66776CAD6D4CF480BEF1FC9E1BFFB63`.
    The production jar layout was verified by archive inspection; a
    production-client launch remains for the user's real-machine test.
37. The 1.0.51.121 MCreator-stable-target build reported `VALIDATION PASSED` (82 YAML
    documents, 759 FTL templates, 144 template references) and
    `BUILD SUCCESSFUL`. The archive was installed in
    `apps/MCreator20263/plugins/generator-forge-1.12.2.zip`; source and
    installed SHA-256 hashes match at
    `09038A395E7DD01162078F371152343E5FF7EA8CF2DD71D054F449AB888CAF5F`
    (472466 bytes). The QA archive copy was not performed in this restricted
    run because the destination is outside the workspace and the required
    permission was declined; the installed plugin matches the validated build
    output.
38. The exact workspace-base build chain was rebuilt with Gradle 9.9.2 on Java
    25: `BUILD SUCCESSFUL`. The production jar had
    749 entries, 569 relocated `org/spongepowered/qaenchants` classes, zero
    unrelocated `org/spongepowered/asm` entries, and the relocated
    `TweakClass: org.spongepowered.qaenchants.asm.launch.MixinTweaker`.
39. The 1.0.52.122 block-luminance build reported `VALIDATION PASSED` (82 YAML
    documents, 759 FTL templates, 144 template references) and
    `BUILD SUCCESSFUL`. The 472597-byte archive with SHA-256
    `1BDB5D820BA4B7187686B240BDC19702EA27DA386E36DC8AC2DC1F8C661B6FDD`
    was installed in `apps/MCreator20263/plugins/generator-forge-1.12.2.zip`
    and copied to the `2026.3` QA archive. Fixed and procedure-driven light
    methods were rendered from the template, and the emitted method bodies
    compiled in the generated test workspace.

The latest user tests confirmed custom dimension portals, skyboxes, terrain,
cave/Nether Mixin basics, custom biome/weight behavior and chunk seam fixes.
The `1.0.25.64` cave `y=0` exclusion remains a pending regression test:
verify vanilla tree restoration and custom surface-biome generation in a new
world/new chunks. The entity, GUI, overlay, key-binding and particle batch in
`1.0.26.73` has passed user testing; the advancement/structure/feature,
villager, command/function/game-rule, music-disc, trigger and variable changes
in `1.0.30.96`/`1.0.31.98` require real-client testing before further
development. The workspace-conversion fix in `1.0.32.99` also needs a real
Fabric-to-Forge conversion test in MCreator. The four test workspaces compile,
build and reach Forge mod loading in `1.0.38.105`. Custom collision, block
GUI/inventory, block-inventory output, item placement, tag right-click and the
teleport/effect flow still need real-client gameplay testing; the conversion UI
flow also remains to be rechecked. The 1.0.50.118 Shadow relocation has been
validated by build, archive inspection and a development-client mixin smoke
test; a production client with a normal mod list still needs the user's
real-machine test. The 1.0.52.122 block-luminance build has been built and
installed; loading it in the stable MCreator GUI and the final production-client
test remain for the user's real-machine pass.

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
