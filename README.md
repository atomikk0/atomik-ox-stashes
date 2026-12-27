<div align="center">

<img src="assets/banner.png" alt="atomik-ox-stashes" width="100%" />

Add shared, personal, job and gang stashes to your server from **one config file**.

[![Framework: QBCore](https://img.shields.io/badge/Framework-QBCore-A77BFF?style=for-the-badge&labelColor=1A1029&logo=fivem&logoColor=white)](https://github.com/qbcore-fivem/qb-core)
[![Inventory: ox_inventory](https://img.shields.io/badge/Inventory-ox__inventory-A77BFF?style=for-the-badge&labelColor=1A1029)](https://github.com/overextended/ox_inventory)
[![Discord: Support](https://img.shields.io/badge/Discord-Support-A77BFF?style=for-the-badge&labelColor=1A1029&logo=discord&logoColor=white)](https://discord.gg/xenstore)

</div>

---

## Features

- **Public stashes** that everyone can open
- **Personal stashes** where every character gets their own storage
- **Job and gang stashes** that only open for the right group
- **Linked personal stashes**: one personal storage, reachable from several places
- Slots, weight, label and position set per stash
- Simple 3D text prompt, open with **E**

## Requirements

- [qb-core](https://github.com/qbcore-fivem/qb-core)
- [ox_inventory](https://github.com/overextended/ox_inventory)

## Installation

1. Download this repository and put the folder in your `resources` directory. Name the folder `atomik-ox-stashes`.
2. Add it to your `server.cfg`, after its dependencies:

```cfg
ensure qb-core
ensure ox_inventory
ensure atomik-ox-stashes
```

## Configuration

Every stash is one entry in `config.lua`:

```lua
Config.Distance = 5 -- how close a player must be to see the prompt

Config.Depolar = {
    [1] = {
        id = 'ems_storage',      -- unique id
        label = 'EMS Storage',   -- name shown in the inventory
        slots = 50,
        weight = 100000,         -- in grams
        personal = false,
        jobs = 'ambulance',      -- job name, or false
        gangs = false,           -- gang name, or false
        shared = false,
        coords = vector3(317.69, -239.11, 54.02)
    },
}
```

| Option | What it does |
|---|---|
| `id` | Unique name of the stash. Changing it later creates a new, empty stash |
| `personal` | `true` gives every character their own storage |
| `shared` | Only for personal stashes. Every personal stash with `shared = true` opens the same storage |
| `jobs` | Name of the job that can open it, or `false` |
| `gangs` | Name of the gang that can open it, or `false` |

The prompt and messages are in Turkish. You can change them in `client.lua`.

> **Want an in-game editor?** Take a look at our free [Stash Creator](https://xenshop.xyz/package/7431909).

---

<div align="center">

Made by **[Atomik](https://github.com/atomikk0)** · More scripts at **[Xen Store](https://xenshop.xyz)** · Help on **[Discord](https://discord.gg/xenstore)**

</div>
