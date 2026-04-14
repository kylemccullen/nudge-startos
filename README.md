# Nudge for StartOS

This repository packages [Nudge](https://github.com/kylemccullen/nudge) for deployment on [StartOS](https://github.com/Start9Labs/start-os).

## What is Nudge?

Nudge is a schedule-based task management app with a Blazor WebAssembly frontend and ASP.NET Core backend. It distributes tasks across your week based on priority and effort, keeping a backlog of anything that doesn't fit.

## Building

Clone with submodules, then run `make`:

```bash
git clone --recurse-submodules https://github.com/kylemccullen/nudge-startos
cd nudge-startos
make
```

If you already cloned without `--recurse-submodules`:

```bash
git submodule update --init
```

To install directly to a connected Start9 device:

```bash
make install
```

## Repository Structure

```
nudge-startos/
├── Dockerfile              # Builds the service image from the nudge submodule
├── docker_entrypoint.sh    # Generates JWT secret on first run, starts the app
├── Makefile                # Builds the .s9pk package
├── manifest.yaml           # StartOS package manifest
├── instructions.md         # In-app user instructions
└── nudge/                  # Upstream app (git submodule)
```
