# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="Converts EPUB books to Kobo KEPUB format"
HOMEPAGE="https://pgaskin.net/kepubify/ https://github.com/pgaskin/kepubify"

EGO_SUM=(
	"github.com/beevik/etree v1.1.0"
	"github.com/beevik/etree v1.1.0/go.mod"
	"github.com/kr/smartypants v0.1.0"
	"github.com/kr/smartypants v0.1.0/go.mod"
	"github.com/pgaskin/kepubify/_/go116-zip.go117 v0.0.0-20210611152744-2d89b3182523"
	"github.com/pgaskin/kepubify/_/go116-zip.go117 v0.0.0-20210611152744-2d89b3182523/go.mod"
	"github.com/pgaskin/kepubify/_/html v0.0.0-20211223234002-6ee2cc632cdc"
	"github.com/pgaskin/kepubify/_/html v0.0.0-20211223234002-6ee2cc632cdc/go.mod"
	"github.com/spf13/pflag v1.0.5"
	"github.com/spf13/pflag v1.0.5/go.mod"
	"golang.org/x/sync v0.0.0-20210220032951-036812b2e83c"
	"golang.org/x/sync v0.0.0-20210220032951-036812b2e83c/go.mod"
	"golang.org/x/text v0.3.6"
	"golang.org/x/text v0.3.6/go.mod"
	"golang.org/x/tools v0.0.0-20180917221912-90fa682c2a6e/go.mod"
	"github.com/bamiaux/rez v0.0.0-20170731184118-29f4463c688b"
	"github.com/bamiaux/rez v0.0.0-20170731184118-29f4463c688b/go.mod"
	"github.com/hexops/gotextdiff v1.0.3"
	"github.com/hexops/gotextdiff v1.0.3/go.mod"
	"github.com/mattn/go-sqlite3 v1.14.12"
	"github.com/mattn/go-sqlite3 v1.14.12/go.mod"
	"github.com/pgaskin/koboutils/v2 v2.1.2-0.20220306004009-a07e72ebae42"
	"github.com/pgaskin/koboutils/v2 v2.1.2-0.20220306004009-a07e72ebae42/go.mod"
)
go-module_set_globals

SRC_URI="
	https://github.com/pgaskin/kepubify/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${EGO_SUM_SRC_URI}
"

LICENSE="MIT BSD"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

src_compile() {
	ego build -trimpath -ldflags "-X main.version=v${PV}" -o kepubify ./cmd/kepubify
}

src_test() {
	ego test ./kepub/...
}

src_install() {
	dobin kepubify
	dodoc README.md
}
