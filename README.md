# nur-slashformotion

**My personal [NUR](https://github.com/nix-community/NUR) repository**

![Build and populate cache](https://github.com/slashformotion/nur-slashformotion/workflows/Build%20and%20populate%20cache/badge.svg)
[![Cachix Cache](https://img.shields.io/badge/cachix-nur--slashformotion-blue.svg)](https://nur-slashformotion.cachix.org)

## Packages

| Package | Description |
| --- | --- |
| [jayjay](https://github.com/hewigovens/jayjay) | GUI and CLI for the Jujutsu version control system |
| [cosmic-ext-applet-clipboard-manager](https://github.com/cosmic-ext-orbit/clipboard-manager) | Clipboard manager applet for COSMIC |
| [gui-scale-applet](https://github.com/cosmic-ext-orbit/gui-scale-applet) | COSMIC applet for Tailscale |
| [beancount-format](https://github.com/trim21/beancount-format) | Beancount formater written in rust |

## Usage

With flakes:

```nix
{
  inputs.nur-slashformotion.url = "github:slashformotion/nur-slashformotion";
}
```

Then access packages via `inputs.nur-slashformotion.packages.<system>.<name>`.

Or via NUR:

```nix
{ pkgs ? import <nixpkgs> { overlays = [ (import (builtins.fetchTarball "https://github.com/slashformotion/nur-slashformotion/tarball/master")) ]; } }
```
