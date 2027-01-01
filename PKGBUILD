# Maintainer: Wellinton Vieira <wellintonvieira.office@gmail.com>

pkgname="update-mirrors"
pkgver="1.29"
pkgrel=1
pkgdesc="CLI to update the Arch Linux mirrorlist"
arch=("any")
url="https://github.com/nellowint/update-mirrors"
license=("MIT")
depends=("bash-completion" "curl")
makedepends=("git")
source=("git+https://github.com/nellowint/update-mirrors.git#tag=v$pkgver")
sha256sums=('b78d139c5cb7b0ef649ea61dd8392172300936bc7220dac43ea78f169395b9ae')

package() {
	cd "$pkgname"
	install -Dm755 update-mirrors.sh "$pkgdir/usr/bin/update-mirrors"
	install -Dm644 update-mirrors-complete.sh "$pkgdir/usr/share/bash-completion/completions/update-mirrors"
	install -Dm644 LICENSE "$pkgdir/usr/share/licenses/$pkgname/LICENSE"
}
