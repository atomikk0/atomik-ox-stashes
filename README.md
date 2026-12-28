<div align="center">

<img src="assets/banner.png" alt="atomik-ox-stashes" width="100%" />

Add public, personal, job and gang stashes to your server from **one config file**.

[![Framework: QBCore](https://img.shields.io/badge/Framework-QBCore-A77BFF?style=for-the-badge&labelColor=1A1029&logo=fivem&logoColor=white)](https://github.com/qbcore-fivem/qb-core)
[![Inventory: ox_inventory](https://img.shields.io/badge/Inventory-ox__inventory-A77BFF?style=for-the-badge&labelColor=1A1029)](https://github.com/overextended/ox_inventory)
[![Target: ox_target](https://img.shields.io/badge/Target-ox__target-A77BFF?style=for-the-badge&labelColor=1A1029)](https://github.com/overextended/ox_target)
[![Discord: Support](https://img.shields.io/badge/Discord-Support-A77BFF?style=for-the-badge&labelColor=1A1029&logo=discord&logoColor=white)](https://discord.gg/xenstore)

</div>

---

## Features

- **Public stashes** that everyone can open
- **Personal stashes** where every character gets their own storage
- **Job and gang stashes** with a lowest grade
- **Linked personal stashes**: one personal storage, reachable from several places
- **Server-side checks**: access and distance are checked by the server, and only the owner can open a personal stash
- Export that lists the stashes of a job or a gang
- English and Turkish

## Requirements

- OneSync
- [qb-core](https://github.com/qbcore-fivem/qb-core)
- [ox_inventory](https://github.com/overextended/ox_inventory)
- [ox_target](https://github.com/overextended/ox_target)

## Installation

1. Download this repository and put the folder in your `resources` directory. Name the folder `atomik-ox-stashes`.
2. Add it to your `server.cfg`, after its dependencies:

```cfg
ensure qb-core
ensure ox_inventory
ensure ox_target
ensure atomik-ox-stashes
```

3. Add your stashes to `config.lua` and restart the server.

## Configuration

Every stash is one entry in `config.lua`:

```lua
Config.Depolar = {
    {
        id = 'police_stash',
        label = 'Police Stash',
        slots = 75,
        weight = 500000,          -- in grams
        personal = false,
        shared = false,
        jobs = { police = 2 },    -- police, grade 2 and above
        gangs = false,
        coords = vector3(317.69, -239.11, 54.02),
    },
}
```

| Option | What it does |
|---|---|
| `id` | Unique name of the stash. Changing it later opens a new, empty stash |
| `personal` | `true` gives every character their own storage |
| `shared` | Only for personal stashes. All personal stashes with `shared = true` open the same storage |
| `jobs`, `gangs` | `false`, a name such as `'police'`, or a list with the lowest grade such as `{ police = 2 }` |
| `minGrade` | Lowest grade when `jobs` or `gangs` is a name |

English and Turkish texts are included in `locales.lua`. Choose one with `Config.Locale`.

## For developers

```lua
-- Server: ids of the stashes that belong to a job or a gang
exports['atomik-ox-stashes']:GetGroupStashes('job', 'police') -- { 'police_stash' }
```

> **Want an in-game editor?** Take a look at our free [Stash Creator](https://github.com/atomikk0/xen-stashcreator).

## Updating from version 1

This version uses `ox_target` instead of 3D text. Replace the whole folder and move your stashes into the new `config.lua`. **Keep the same `id` values**, so the items inside stay where they are.

---

<div align="center">

Made by **[Atomik](https://github.com/atomikk0)** · More scripts at **[Xen Store](https://xenshop.xyz)** · Help on **[Discord](https://discord.gg/xenstore)**

</div>
