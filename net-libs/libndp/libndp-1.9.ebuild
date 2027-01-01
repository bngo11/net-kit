# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Library for Neighbor Discovery Protocol"
HOMEPAGE="http://libndp.org https://github.com/jpirko/libndp"
SRC_URI="https://github.com/jpirko/libndp/tarball/2730638bf88984b09531813974f9bd14e1a50165 -> libndp-1.9-2730638.tar.gz"

LICENSE="LGPL-2.1+"
SLOT="0"
KEYWORDS="*"

post_src_unpack() {
	if [ ! -d "${S}" ]; then
		mv "${WORKDIR}"/jpirko-* "${S}" || die
	fi
}

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	econf 		--disable-static 		--enable-logging
}

src_install() {
	default
	find "${ED}" -name '*.la' -delete || die
}