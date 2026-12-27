# Distributed under the terms of the GNU General Public License v2

EAPI=7

inherit go-module

DESCRIPTION="AmneziaWG VPN protocol"
HOMEPAGE="https://github.com/amnezia-vpn/amneziawg-go"
SRC_URI="https://github.com/amnezia-vpn/amneziawg-go/tarball/1015ffbe5c7c17b1911521bdd9c8f63b8bfc5c11 -> amneziawg-go-3.1.20261221-1015ffb.tar.gz
https://direct.funtoo.org/4d/3e/67/4d3e6714690b2fc1e78e56e29e7cd1230adaf94629eb53ef10bc377e99b264b6aa51d6ab5ed06a91fc404907ccfed5f1002f18ef46b16ad859bfa236f5de4316 -> amneziawg-go-3.1.20261221-funtoo-go-bundle-87d2e780d7a1f43637dfd35dafae8c628d374d60575af8e0d2356b8792a94022fac4e2bc41fc143c261b8759e27a386fd559dc00fd1b4d6c25e4d167a3c28ad6.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="*"

post_src_unpack() {
    mv ${WORKDIR}/amnezia-vpn-amneziawg-go-* ${S} || die
}