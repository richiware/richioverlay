# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

# Upstream supports LLVM 12-22 (see README.md); LLVM 23 is not supported yet.
LLVM_COMPAT=({17..22})

if [[ ${PV} == *9999* ]]; then
    EGIT_REPO_URI="https://github.com/bkryza/${PN}.git"
    scm_eclass=git-r3
else
    KEYWORDS="~amd64"
    SRC_URI="https://github.com/bkryza/${PN}/releases/download/${PV}/${P}.tar.gz"
fi

inherit cmake llvm-r2 ${scm_eclass}

DESCRIPTION="C++ UML diagram generator based on Clang"
HOMEPAGE="https://clang-uml.github.io"

LICENSE="Apache-2.0"
SLOT="0"
IUSE="test"
RESTRICT="!test? ( test )"

DEPEND="
	dev-cpp/yaml-cpp
	$(llvm_gen_dep '
		llvm-core/clang:${LLVM_SLOT}=
		llvm-core/llvm:${LLVM_SLOT}=
	')
"
RDEPEND="${DEPEND}"

src_configure() {
    local mycmakeargs=(
        -DLINK_LLVM_SHARED=ON
        -DBUILD_TESTS=$(usex test)
        -DENABLE_BENCHMARKS=OFF
        -DCLANG_UML_ENABLE_BACKTRACE=OFF
    )
    cmake_src_configure
}
