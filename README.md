# update-mirrors

[![AUR](https://img.shields.io/aur/version/update-mirrors)](https://aur.archlinux.org/packages/update-mirrors)
[![AUR votes](https://img.shields.io/aur/votes/update-mirrors)](https://aur.archlinux.org/packages/update-mirrors)
[![License: GPL v3](https://img.shields.io/badge/license-GPL%20v3-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Arch%20Linux%20%26%20derivatives-lightgrey.svg)]()

##

A simple command line (CLI) tool designed to simplify updating mirrors of Arch Linux-based systems.

## Installation

### From AUR
```bash
yay -S update-mirrors
```
### From Git
```bash
git clone https://github.com/nellowint/update-mirrors.git
cd update-mirrors
makepkg -si
```

## Usage

```text
update-mirrors {-S --sync   } [number of mirrors]
update-mirrors {-S --sync   } [number of mirrors] -C [country names or acronyms]
update-mirrors {-L --list   }
update-mirrors {-R --restore}
update-mirrors {-h --help   }
update-mirrors {-V --version}
```

- `-S/--sync [n]` downloads the top `n` mirrors by score from <https://archlinux.org/mirrorlist/> and installs the list in `/etc/pacman.d/mirrorlist`.
- `-C` filters by country using names (e.g. `Brazil`, `United States`) or two-letter codes (e.g. `BR`, `US`). Multiple countries are allowed: `update-mirrors -S 5 -C Brazil Germany`.
- `-L/--list` prints the current `/etc/pacman.d/mirrorlist`.
- `-R/--restore` restores the backup made before the first sync (`~/.update-mirrors/mirrorlist.backup`).
- `-h/--help` and `-V/--version` show help and version.

The generated list and backup are stored in `~/.update-mirrors/`. Shell completion for options and country names is installed with the package.

## Dependencies

Runtime dependencies:

* [bash-completion](https://archlinux.org/packages/?name=bash-completion)
* [curl](https://archlinux.org/packages/?name=curl)

Build from Git additionally requires `base-devel` and [git](https://archlinux.org/packages/?name=git).

## Contributing
✨ Contributions are welcome! Please:

1) Fork the repository
2) Create a feature branch (git checkout -b feature/your-feature)
3) Commit your changes (git commit -am 'Add some feature')
4) Push to the branch (git push origin feature/your-feature)
5) Open a Pull Request

## License
This project is licensed under the GNU GENERAL PUBLIC LICENSE - see the LICENSE file for details.
