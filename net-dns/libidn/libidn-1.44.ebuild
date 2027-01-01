# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit elisp-common libtool

DESCRIPTION="Internationalized Domain Names (IDN) implementation"
HOMEPAGE="https://www.gnu.org/software/libidn/"
SRC_URI="https://ftp.gnu.org/gnu/libidn/libidn-1.44.tar.gz -> libidn-1.44.tar.gz
"

LICENSE="GPL-2 GPL-3 LGPL-3"
SLOT="0/12"
KEYWORDS="*"
IUSE="emacs nls"

DEPEND="nls? ( >=virtual/libintl-0-r1 )"
RDEPEND="${DEPEND}"
BDEPEND="
	emacs? ( >=app-editors/emacs-23.1:* )
	nls? ( >=sys-devel/gettext-0.17 )
"

DOCS=( AUTHORS ChangeLog FAQ NEWS README THANKS )

src_prepare() {
	default
	elibtoolize
}

src_configure() {
	export gl_cv_warn_c__fanalyzer=no
	econf 		$(use_enable nls) 		--disable-gcc-warnings 		--disable-doc 		--disable-gtk-doc 		--disable-gtk-doc-html 		--disable-gtk-doc-pdf 		--disable-csharp 		--disable-java 		--disable-valgrind-tests 		--with-lispdir="${EPREFIX}${SITELISP}/${PN}"
}

src_compile() {
	default
	use emacs && elisp-compile "${S}"/src/*.el
}

src_install() {
	default
	if use emacs; then
		elisp-install ${PN} "${S}"/src/*.elc
		elisp-site-file-install "${FILESDIR}"/50${PN}-gentoo.el
	else
		rm -rf "${ED}"/usr/share/emacs || die
	fi
	find "${ED}" -name '*.la' -delete || die
}

pkg_postinst() {
	use emacs && elisp-site-regen
}

pkg_postrm() {
	use emacs && elisp-site-regen
}