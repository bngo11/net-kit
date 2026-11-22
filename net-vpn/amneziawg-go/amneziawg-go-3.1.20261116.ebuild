# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit go-module

DESCRIPTION="AmneziaWG VPN protocol"
HOMEPAGE="https://github.com/amnezia-vpn/amneziawg-go"
SRC_URI="https://github.com/amnezia-vpn/amneziawg-go/tarball/08fe3d33bbb116be09a6183d02609311b8b0c9e8 -> amneziawg-go-3.1.20261116-08fe3d3.tar.gz
https://direct.funtoo.org/7e/37/e9/7e37e9f51d85ce7dca1e20d7e417e79e740f8be91b20b2b69d132ff2b6631fc39c2c462c4606ca5b95c2e2dd305a34c2bb29b6569869f5a9fd4417f06ade0b7e -> amneziawg-go-3.1.20261116-funtoo-go-bundle-87d2e780d7a1f43637dfd35dafae8c628d374d60575af8e0d2356b8792a94022fac4e2bc41fc143c261b8759e27a386fd559dc00fd1b4d6c25e4d167a3c28ad6.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="*"

post_src_unpack() {
    mv ${WORKDIR}/amnezia-vpn-amneziawg-go-* ${S} || die
}