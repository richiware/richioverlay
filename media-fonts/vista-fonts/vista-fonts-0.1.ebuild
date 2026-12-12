EAPI=9

DESCRIPTION="Original Vista Fonts"
HOMEPAGE="http://www.arcong.ath.cx/"
SRC_URI="mirror://arcon/${P}.tar.lzma"

LICENSE="MSttfEULA"
SLOT="0"
KEYWORDS="alpha amd64 arm hppa ia64 mips ppc ppc64 s390 sh sparc x86 ~x86-fbsd"
RESTRICT="strip"

S=${WORKDIR}

src_install() {
	cp -a "${WORKDIR}"/* "${D}"/ || die
}
