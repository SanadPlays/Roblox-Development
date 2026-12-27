# Roblox-Development
A collection of my Roblox Lua scripts, gameplay systems, and development projects. Every Lua module can be reused for developing games on Roblox.


## About

This repository contains programming examples and reusable systems developed for Roblox experiences. The goal is to create modular, readable, and maintainable code that can be adapted to different game projects.

## Modules

### CooldownService
A reusable cooldown management module.


**Features:**
- Player-specific cooldown tracking.
- Custom cooldown durations.
- Remaining cooldown time checks.
- Individual player cooldown cleanup.

### InteractionHandler

A reusable module for managing ProximityPrompt interactions.

**Features:**
- Register interaction prompts with custom callbacks.
- Prevent duplicate registrations.
- Handle callback errors safely.
- Unregister individual prompts or all registered prompts.

### PlayerDataUtils

A collection of utility functions for managing player data tables.

**Features:**
- Create independent copies of default data.
- Merge missing default values into existing player data.
- Reset player data to its default structure.
- Support nested tables.

## Project Structure

- `CooldownService.lua` — Player-specific cooldown management.
- `InteractionHandler.lua` — ProximityPrompt interaction management.
- `PlayerDataUtils.lua` — Player data table utilities.

## Important Notes

These modules are independent utilities and are not a complete game framework. They should be tested and adapted before being used in live experiences.

## Technologies

- Luau
- Roblox Studio
- Roblox API

## Usage

Scripts are provided as learning and development resources. Each module should be reviewed and tested in Roblox Studio before being integrated into a project.

## License

See the repository's license information before reusing or distributing any code.
