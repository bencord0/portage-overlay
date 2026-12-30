# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_PN="ngx_openidc_module"

# The NGINX 'config' file lives in src/ (generated from src/config.in).
NGINX_MOD_CONFIG_DIR="src"
# Install a load_module .conf stub into /etc/nginx/modules-available.
NGINX_MOD_INSTALL_CONF_STUB=1

inherit nginx-module

DESCRIPTION="OpenID Connect Relying Party and OAuth 2.0 module for NGINX"
HOMEPAGE="https://github.com/OpenIDC/ngx_openidc_module"

if [[ ${PV} == 9999 ]]; then
	EGIT_REPO_URI="https://github.com/OpenIDC/${MY_PN}.git"
	inherit git-r3
else
	SRC_URI="https://github.com/OpenIDC/${MY_PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	S="${WORKDIR}/${MY_PN}-${PV}"
	KEYWORDS="~amd64"
fi

LICENSE="Apache-2.0"
SLOT="0"

DEPEND+="
	>=dev-libs/liboauth2-2.2.1:=[nginx]
"
RDEPEND+="
	>=dev-libs/liboauth2-2.2.1:=[nginx]
"
BDEPEND+="
	virtual/pkgconfig
"

src_prepare() {
	# Upstream's autotools build is a standalone build against an NGINX
	# source tree; we only need the substituted NGINX 'config' file, so fill
	# in src/config.in from pkg-config directly.  NGINX prefixes every entry
	# of ngx_module_incs with -I, so only pass include directories there;
	# other preprocessor flags are added to CFLAGS in src_configure.
	local pc="$(tc-getPKG_CONFIG)"
	local incs libs
	incs="$(${pc} --cflags-only-I liboauth2 liboauth2_nginx)" || die
	incs="$(sed -e 's/\(^\| \)-I */\1/g' <<< "${incs}")" || die
	libs="$(${pc} --libs liboauth2 liboauth2_nginx)" || die

	sed -e "s|@OAUTH2_CFLAGS@ @OAUTH2_NGINX_CFLAGS@|${incs}|g" \
		-e "s|@OAUTH2_LIBS@ @OAUTH2_NGINX_LIBS@|${libs}|g" \
		src/config.in > src/config || die
	if grep -q '@[A-Z0-9_]*@' src/config; then
		die "unsubstituted placeholders remain in src/config"
	fi

	nginx-module_src_prepare
}

src_configure() {
	local cflags
	cflags="$($(tc-getPKG_CONFIG) --cflags-only-other liboauth2 liboauth2_nginx)" || die
	append-cflags ${cflags}

	nginx-module_src_configure
}
