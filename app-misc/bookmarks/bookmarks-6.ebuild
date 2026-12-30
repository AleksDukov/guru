# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Bookmarks CLI application"
HOMEPAGE="https://github.com/AleksDukov/bookmarks"
SRC_URI="https://github.com/AleksDukov/bookmarks/releases/download/v${PV}/${PN}.zip -> ${P}.zip"

S="${WORKDIR}/${PN}"

LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
	app-arch/unzip
	>=dev-lang/go-1.27.3
"

src_compile() {
	ego build -o "${PN}" .
}

src_install() {
	dobin "${PN}"

	insinto /etc/profile.d
	doins bookmarks.sh

	insinto /usr/share/fish/vendor_functions.d
	doins bookmarks.fish
}

pkg_postinst() {
	elog "To enable directory jumping with 'bookmarks -jump' in your current session, run:"
	elog "  source /etc/profile.d/bookmarks.sh"
	elog ""
	elog "If your terminal emulator does not start login shells, add that"
	elog "line to your ~/.bashrc or ~/.zshrc."
}
