# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Converts EPUB books to Kobo KEPUB format"
HOMEPAGE="https://pgaskin.net/kepubify/ https://github.com/pgaskin/kepubify"

EGO_SUM=(
	"github.com/pgaskin/htmlstream v0.0.4"
	"github.com/pgaskin/htmlstream v0.0.4/go.mod"
	"github.com/spf13/pflag v1.1.0"
	"github.com/spf13/pflag v1.1.0/go.mod"
	"golang.org/x/text v0.43.0"
	"golang.org/x/text v0.43.0/go.mod"
)
go-module_set_globals

SRC_URI="
	https://github.com/pgaskin/kepubify/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${EGO_SUM_SRC_URI}
"

LICENSE="MIT BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

BDEPEND=">=dev-lang/go-1.26.10"

src_compile() {
	ego build -trimpath -ldflags "-X github.com/pgaskin/kepubify/v5/internal.Version=v${PV}" -o kepubify .
}

src_test() {
	ego test ./...
}

src_install() {
	dobin kepubify
	dodoc README.md
}
