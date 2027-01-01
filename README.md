# update-mirrors

[![AUR](https://img.shields.io/aur/version/update-mirrors)](https://aur.archlinux.org/packages/update-mirrors)
[![AUR votes](https://img.shields.io/aur/votes/update-mirrors)](https://aur.archlinux.org/packages/update-mirrors)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Platform](https://img.shields.io/badge/platform-Arch%20Linux%20%26%20derivatives-lightgrey.svg)]()

A simple command line (CLI) tool designed to simplify updating the mirrorlist of Arch Linux-based systems.

It fetches the highest-scored HTTPS mirrors from <https://archlinux.org/mirrorlist/>, optionally filters them by country, and installs the generated list in `/etc/pacman.d/mirrorlist` using `sudo`.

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

### Examples

```bash
# Update with the top 5 mirrors
update-mirrors -S 5

# Update with the top 5 mirrors from Brazil and Germany
update-mirrors -S 5 -C Brazil Germany

# Update with the top 10 mirrors from Brazil (two-letter code)
update-mirrors -S 10 -C BR

# Restore the original mirrorlist backup
update-mirrors -R
```

The backup of the original `/etc/pacman.d/mirrorlist` is stored in `~/.update-mirrors/mirrorlist.backup` and is only created on the first sync. Shell completion for options and country names is installed with the package.

## Dependencies

Runtime dependencies:

* [bash-completion](https://archlinux.org/packages/?name=bash-completion)
* [curl](https://archlinux.org/packages/?name=curl)

Building from Git additionally requires `base-devel` and [git](https://archlinux.org/packages/?name=git).

## Contributing

✨ Contributions are welcome! Please:

1) Fork the repository
2) Create a feature branch (`git checkout -b feature/your-feature`)
3) Commit your changes (`git commit -am 'Add some feature'`)
4) Push to the branch (`git push origin feature/your-feature`)
5) Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
