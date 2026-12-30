# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools flag-o-matic

DESCRIPTION="Generic library to build OAuth 2.x and OpenID Connect C applications"
HOMEPAGE="https://github.com/OpenIDC/liboauth2"

if [[ ${PV} == 9999 ]]; then
	EGIT_REPO_URI="https://github.com/OpenIDC/${PN}.git"
	inherit git-r3
else
	SRC_URI="https://github.com/OpenIDC/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64"
fi

LICENSE="Apache-2.0"
# Subslot follows the liboauth2.so soname major.
SLOT="0/1"
IUSE="apache2 jq memcached nginx redis test"
RESTRICT="!test? ( test )"

DEPEND="
	dev-libs/cjose
	dev-libs/jansson:=
	dev-libs/libpcre2:=
	dev-libs/openssl:=
	net-misc/curl
	apache2? (
		dev-libs/apr:1=
		dev-libs/apr-util:1=
		www-servers/apache
	)
	jq? ( app-misc/jq )
	memcached? ( dev-libs/libmemcached )
	nginx? ( www-servers/nginx:=[modules(-)] )
	redis? ( dev-libs/hiredis:= )
"
RDEPEND="${DEPEND}"
DEPEND+="
	test? ( dev-libs/check )
"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	default
	eautoreconf
}

src_configure() {
	local myeconfargs=(
		$(use_with apache2 apache)
		$(use_with jq)
		$(use_with memcached memcache)
		$(use_with redis)
	)

	if use nginx; then
		# liboauth2_nginx expects an NGINX source tree.  Gentoo installs the
		# headers (including ngx_auto_config.h) into /usr/include/nginx, so
		# fake the src/ and objs/ layout on top of them.
		mkdir -p "${WORKDIR}/nginx" || die
		ln -s "${ESYSROOT}/usr/include/nginx" "${WORKDIR}/nginx/src" || die
		ln -s "${ESYSROOT}/usr/include/nginx" "${WORKDIR}/nginx/objs" || die
		myeconfargs+=( --with-nginx="${WORKDIR}/nginx" )
		# NGINX defines _GNU_SOURCE in ngx_config.h; test/check_nginx.c pulls
		# in system headers first, so struct in6_pktinfo would be missing.
		append-cppflags -D_GNU_SOURCE
	fi
	# Note: any --with-nginx (even =no) enables NGINX support upstream, so
	# pass nothing when the flag is disabled.

	if use apache2; then
		myeconfargs+=( --with-apxs="${ESYSROOT}/usr/bin/apxs" )
	fi

	econf "${myeconfargs[@]}"
}

src_install() {
	default
	find "${ED}" -name '*.la' -delete || die
}
