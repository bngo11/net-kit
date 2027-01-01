# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools readme.gentoo-r1 systemd toolchain-funcs user

DESCRIPTION="Linux IPv6 Router Advertisement Daemon"
HOMEPAGE="https://radvd-project.github.io/"
SRC_URI="https://github.com/radvd-project/radvd/releases/download/v2.21/radvd-2.21.tar.xz -> radvd-2.21.tar.xz"

LICENSE="BSD"
SLOT="0"
KEYWORDS="*"
IUSE="selinux test"
RESTRICT="!test? ( test )"

BDEPEND="
	sys-devel/bison
	sys-devel/flex
	virtual/pkgconfig
"
DEPEND="test? ( dev-libs/check )"
RDEPEND="
	dev-libs/libbsd
	selinux? ( sec-policy/selinux-radvd )
"

pkg_setup() {
	enewgroup radvd
	enewuser radvd -1 -1 /dev/null radvd
}

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	export LEX=flex
	econf 		--with-pidfile=/run/radvd/radvd.pid 		--with-systemdsystemunitdir=no 		$(use_with test check)
}

src_compile() {
	emake AR="$(tc-getAR)"
}

src_install() {
	HTML_DOCS=( INTRO.html )
	default
	dodoc radvd.conf.example
	newinitd "${FILESDIR}"/${PN}-2.15.init ${PN}
	newconfd "${FILESDIR}"/${PN}.conf ${PN}
	systemd_dounit "${FILESDIR}"/${PN}.service
	DISABLE_AUTOFORMATTING=1
	local DOC_CONTENTS="Please create a configuration file ${EPREFIX}/etc/radvd.conf.
See ${EPREFIX}/usr/share/doc/${PF} for an example."
	readme.gentoo_create_doc
}

pkg_postinst() {
	readme.gentoo_print_elog
}