# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit edo java-pkg-2 systemd

DESCRIPTION="Self-hosted, multi-user digital library with OPDS, Kobo and KOReader sync"
HOMEPAGE="https://grimmory.org https://github.com/grimmory-tools/grimmory"

if [[ ${PV} == 9999 ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/grimmory-tools/grimmory.git"
	# Dependencies are fetched in src_unpack, where portage allows network access for live ebuilds.
	PROPERTIES="live"
else
	SRC_URI="https://github.com/grimmory-tools/grimmory/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64 ~arm64"
	# The npm and Gradle dependencies are fetched in src_unpack,
	# which needs network access outside of a live ebuild.
	# Upstream has no npm lockfile (it uses pnpm), so they can't be pinned in SRC_URI.
	RESTRICT="network-sandbox"
fi

LICENSE="AGPL-3"
SLOT="0"
IUSE="+ffmpeg kepubify"

# Upstream's test suite needs a database.
RESTRICT+=" test"

# Java: the backend is compiled with --enable-preview, which marks the class
# files as preview classfiles that only load on the exact JDK major they were
# compiled for. The Gradle toolchain also asks for languageVersion 25.
#
# Gradle: the wrapper specifies 9.9.x, but the build uses nothing newer than
# 9.7. The Spring Boot, Hibernate ORM and versions plugins target the Gradle 9
# API, and Gradle majors remove deprecated APIs.
#
# Node: the root package.json requires node >= 26.
BDEPEND="
	>=dev-java/gradle-bin-9.7.0:*
	<dev-java/gradle-bin-10:*
	>=net-libs/nodejs-26[npm]
"
# The acct packages are also in DEPEND, because src_install sets ownership.
ACCT_DEPEND="
	acct-group/grimmory
	acct-user/grimmory
"
DEPEND="
	${ACCT_DEPEND}
	virtual/jdk:25
"
RDEPEND="
	${ACCT_DEPEND}
	virtual/jre:25
	ffmpeg? ( media-video/ffmpeg )
	kepubify? ( app-text/kepubify )
"

pkg_setup() {
	# pdfiumNativesClassifier() in backend/build.gradle.kts only knows these.
	case ${ARCH} in
		amd64|arm64) ;;
		*) die "Grimmory only ships pdfium natives for amd64 and arm64" ;;
	esac

	java-pkg-2_pkg_setup
}

_grimmory_env() {
	export HOME="${T}/home"
	export GRADLE_USER_HOME="${WORKDIR}/gradle-home"
	export npm_config_cache="${WORKDIR}/npm-cache"
	export npm_config_update_notifier=false
	export npm_config_fund=false
	export npm_config_audit=false
	export npm_config_fetch_retries=5
	export npm_config_fetch_retry_maxtimeout=120000
	export CI=1
	export NG_CLI_ANALYTICS=false
	mkdir -p "${HOME}" || die
}

_grimmory_gradle() {
	local gradle_pkg gradle
	gradle_pkg=$(best_version -b '<dev-java/gradle-bin-10') ||
		die "dev-java/gradle-bin 9.x is not installed"
	gradle_pkg=${gradle_pkg#dev-java/gradle-bin-}
	gradle="${BROOT}/usr/bin/gradle-bin-${gradle_pkg%-r*}"
	[[ -x ${gradle} ]] || die "${gradle} not found"

	local -a args=(
		--no-daemon
		--console=plain
		--no-configuration-cache
		--project-dir "${S}/backend"
		-Dorg.gradle.java.installations.auto-detect=false
		-Dorg.gradle.java.installations.auto-download=false
		-Dorg.gradle.java.installations.paths="${JAVA_HOME}"
		"$@"
	)
	edo "${gradle}" "${args[@]}"
}

src_unpack() {
	if [[ ${PV} == 9999 ]]; then
		git-r3_src_unpack
	else
		default
	fi
	_grimmory_env

	# Frontend dependencies. There is no npm lockfile upstream (pnpm is used),
	# so versions resolve from the package.json ranges.
	# Like pnpm, don't fail on peer dependency conflicts (e.g. between vitest and
	# @vitest/coverage-v8, which are only used by tests).
	pushd "${S}/frontend" >/dev/null || die
	edo npm install --ignore-scripts --no-audit --no-fund --legacy-peer-deps
	popd >/dev/null || die

	# Backend dependencies, with their artifacts, so that the compile phase can run offline.
	_grimmory_gradle \
		--init-script "${FILESDIR}"/resolve-dependencies.init.gradle.kts \
		resolveAllDependencies
}

src_compile() {
	_grimmory_env

	pushd "${S}/frontend" >/dev/null || die
	edo npm run build:prod
	popd >/dev/null || die

	if [[ ${PV} == 9999 ]]; then
		export APP_VERSION="9999-${EGIT_VERSION:0:8}"
	else
		export APP_VERSION="${PV}"
	fi
	_grimmory_gradle --offline \
		-PfrontendDistDir="${S}/frontend/dist/grimmory/browser" \
		bootJar
}

src_install() {
	local jar
	jar=$(find backend/build/libs -maxdepth 1 -name '*.jar' ! -name '*plain.jar' -print -quit) || die
	[[ -n ${jar} ]] || die "bootJar output not found"

	java-pkg_newjar "${jar}" ${PN}.jar
	java-pkg_dolauncher ${PN} \
		--jar ${PN}.jar \
		--java_args "--enable-native-access=ALL-UNNAMED --enable-preview"

	systemd_dounit "${FILESDIR}"/${PN}.service

	insinto /etc/${PN}
	insopts -m0640 -g ${PN}
	doins "${FILESDIR}"/${PN}.env

	local d
	for d in /var/lib/${PN}/{data,bookdrop} /var/log/${PN}; do
		keepdir "${d}"
		fowners ${PN}:${PN} "${d}"
		fperms 0750 "${d}"
	done

	dodoc README.md
}

pkg_postinst() {
	elog "Grimmory needs a MariaDB database, e.g. dev-db/mariadb, initialised"
	elog "with: emerge --config dev-db/mariadb"
	elog "Set DATABASE_URL, DATABASE_USERNAME and DATABASE_PASSWORD in"
	elog "${EROOT}/etc/${PN}/${PN}.env, then start the service:"
	elog "  systemctl start ${PN}"
	elog "The web interface listens on port 6060 by default."
}
