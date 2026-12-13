<h1 align="center">HoudiniMinecraftTools</h1>

<p align="center">
  Turn 3D models, heightfields, simulations and animations into Minecraft blocks, right inside Houdini.
</p>

<p align="center">
  <img alt="Version" src="https://img.shields.io/badge/version-1.0.1-blue">
  <img alt="Houdini" src="https://img.shields.io/badge/Houdini-21.0-ff4713?logo=houdini&logoColor=white">
  <img alt="Minecraft" src="https://img.shields.io/badge/Minecraft-26.1-62b47a">
  <img alt="Python" src="https://img.shields.io/badge/Python-3.11-3776ab?logo=python&logoColor=white">
</p>

---

## Overview

HoudiniMinecraftTools is a set of Houdini digital assets (HDAs) that converts 3D content into Minecraft blocks. Build your scene in Houdini, convert it to blocks, then preview it in the viewport and export it as a schematic for Minecraft.

**Highlights**

- Convert meshes, heightfields, fluid simulations and animated models
- Import `.nbt`, `.schem`, `.litematic` and `.mca` files
- Export `.nbt`, `.schem` and `.litematic` files
- Animation workflow: places each frame and adds prefilled command blocks to play it in-game
- Visualize node to preview your blocks in the viewport before exporting
- Utility nodes such as transform, merge and hollow to edit your builds

---

## Concept

Minecraft blocks are represented by **points**. Each point carries a block **Id** and block **Data** attribute, and sits at a **rounded position**, where one unit equals one block.

These are the basic workflows to turn 3D assets into block structures:

```mermaid
flowchart LR
    A["3D Asset<br/>mesh, animation,<br/>simulation, heightfield"]
    G["Import<br/><code>houmc_import</code>"]
    A --> B["Colored points<br/><code>houmc_convert_geometry</code>"]
    B --> C["Block ID points<br/><code>houmc_block_id_by_color</code>"]
    J@{ shape: f-circ }
    C --- J
    A --- J
    G --- J
    J --> E["Preview<br/><code>houmc_visualize</code>"]
    J --> F["Export<br/><code>houmc_export</code>"]
```

> **You can add nodes anywhere in this chain.** Any other node from this toolset (for example `houmc_transform`, `houmc_hollow` or `houmc_merge`) or any standard Houdini node can sit between the steps above. Again blocks are represented by regular Houdini points, so they combine freely with the rest of Houdini.

---

## Nodes

| Node | Description |
|---|---|
| `houmc_import` | Import `.nbt`, `.schem`, `.litematic` and `.mca` files |
| `houmc_export` | Export to `.nbt`, `.schem` and `.litematic` |
| `houmc_convert_geometry` | Convert geometry to colored points |
| `houmc_convert_heightfield` | Convert heightfields to block points |
| `houmc_block_id_by_color` | Set the block Id of points from their color |
| `houmc_color_by_block_id` | Set the color of points from their block Id |
| `houmc_set_block` | Set the block Id and block data of specific points |
| `houmc_add_entity` | Add an entity point |
| `houmc_merge` | Merge 2 structures |
| `houmc_transform` | Transform points : offset, rotate and scale structures |
| `houmc_hollow` | Hollow structures |
| `houmc_visualize` | Preview the blocks in the viewport |
| `houmc_data_validation` | Check and fix block data |
| `houmc_convert_anim_frames` | Convert animation frames to block structures lined up side by side |
| `houmc_add_copy_commandblocks_to_frames` | Add prefilled command blocks that play the frames in-game |

---

## Help

**All nodes come with a help page** that documents their parameters, inputs and outputs.

To open it in Houdini:

- Select the node in the network editor and press **F1**, or
- Click the **Help** (question mark) button in the node's parameter pane.

---

## Requirements

- Houdini Apprentice (tested with 21.0.671)
- Python library [`nbtlib`](https://pypi.org/project/nbtlib/)

> The project and files were saved in Houdini's non-commercial format. Opening them in Houdini Indie or a commercial edition switches that session to non-commercial.

## Installation

### 1. Get the project

Clone or download this repository.

### 2. Install `nbtlib`

**Automatic installation:** run `setup_python_libs.bat`.

<details>
<summary><b>Manual installation</b></summary>

From the Houdini shell (menu bar: **Windows > Shell**):

1. Install pip into Houdini's Python.

   Check if pip is already installed:
   ```bat
   hython -m pip --version
   ```
   If pip is not installed:
   ```bat
   curl https://bootstrap.pypa.io/get-pip.py -o %TEMP%\get-pip.py
   hython %TEMP%\get-pip.py
   ```
2. Install the library:
   ```bat
   hython -m pip install nbtlib
   ```

Need help? Follow this tutorial: https://www.youtube.com/watch?v=cIEN50WuPoc

</details>

---

## Texture packs

Minecraft's textures belong to Mojang and are **not included** in this repository.

`houmc_visualize` needs a texture pack to render blocks. If the default pack is missing, the node asks to download it from Mojang's official servers and stores it in the `texturepacks` folder.

To use a custom pack, unzip it and put it in `texturepacks`. The texture pack dropdown detects it automatically, and selecting it overrides the default pack.

---

## Disclaimer

This is an unofficial tool. It is not approved by or associated with Mojang or Microsoft. Minecraft is a trademark of Mojang Synergies AB. Houdini is a trademark of SideFX Software.