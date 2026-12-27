# Roblox Development

A collection of reusable Luau modules and practical examples for Roblox developers.

## About

This repository contains independent scripts and utilities designed to help Roblox developers build and organize their experiences. The focus is on modular code, readability, and reusability.

## Modules

### 1. CooldownService
A reusable cooldown management module.

- Player-specific cooldown tracking.
- Customizable cooldown durations.
- Remaining cooldown checks.
- Player cooldown cleanup.

### 2. InteractionHandler
A module for managing ProximityPrompt interactions.

- Register prompts with custom callbacks.
- Prevent duplicate registrations.
- Handle callback errors.
- Unregister individual or all prompts.

### 3. PlayerDataUtils
A collection of utilities for managing player data tables.

- Create independent copies of default data.
- Merge missing default values.
- Reset data to its default structure.
- Support nested tables.

## Examples

The `Examples` folder contains demonstrations of how to use each module:

- `CooldownExample.server.lua`
- `InteractionExample.server.lua`
- `PlayerDataExample.server.lua`

## Requirements

- Roblox Studio
- Basic knowledge of Luau
- Familiarity with Roblox ModuleScripts

## Installation

1. Download or copy the desired module.
2. Create a ModuleScript in Roblox Studio.
3. Paste the module's code into it.
4. Place it in the appropriate location.
5. Follow the corresponding example to use it.

## Notes

These modules are independent development utilities, not a complete game framework. Review and test them before integrating them into your experiences.

## License

Refer to the repository's license information before reusing or distributing the code.
