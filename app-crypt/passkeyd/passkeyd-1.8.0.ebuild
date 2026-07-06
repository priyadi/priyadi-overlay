# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd xdg-utils

DESCRIPTION="Opinionated WebAuthn authenticator backed by a TPM"
HOMEPAGE="https://github.com/bjn7/passkeyd"
SRC_URI="
	amd64? (
		https://github.com/bjn7/passkeyd/releases/download/v${PV}/passkeyd-x86_64-unknown-linux-gnu.tar.gz
			-> ${P}-amd64.tar.gz
	)
"
S="${WORKDIR}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="-* ~amd64"

# The passkeyd daemon links directly against pam and tpm2-tss; the iced-based
# UI helpers (passkeyd-enroll/select/selection) dlopen Wayland/X11/Vulkan at
# runtime via winit + wgpu.
RDEPEND="
	app-crypt/tpm2-tss:=
	sys-libs/pam
	dev-libs/wayland
	media-libs/vulkan-loader
	x11-libs/libX11
	x11-libs/libxkbcommon
"

RESTRICT="strip"
QA_PREBUILT="*"

src_install() {
	dobin passkeyd passkeyd-manager

	exeinto /usr/lib/passkeyd
	doexe passkeyd-enroll passkeyd-select passkeyd-migrate passkeyd-selection

	insinto /etc
	doins passkeyd.conf

	insinto /usr/share/passkeyd
	doins theme.conf

	systemd_dounit passkeyd.service

	newicon -s 32 icons/32x32/passkeyd.png passkeyd.png
	newicon -s 64 icons/64x64/passkeyd.png passkeyd.png

	keepdir /var/lib/passkeyd/database
	fperms 700 /var/lib/passkeyd/database
}

pkg_postinst() {
	xdg_icon_cache_update

	elog "Before starting passkeyd, review the configuration in:"
	elog "    /etc/passkeyd.conf"
	elog
	elog "See the upstream setup guide for required initial configuration:"
	elog "    https://github.com/bjn7/passkeyd/wiki/Initial-Required-Configuration"
	elog
	elog "Enable and start the daemon with:"
	elog "    systemctl enable --now passkeyd.service"
}

pkg_postrm() {
	xdg_icon_cache_update
}
