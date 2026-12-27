# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES="
	aead@0.6.1
	aes-gcm@0.11.1
	aes@0.9.4
	aho-corasick@1.1.5
	android_system_properties@0.1.7
	anstream@1.0.0
	anstyle-parse@1.0.0
	anstyle-query@1.1.5
	anstyle-wincon@3.0.11
	anstyle@1.0.14
	anyhow@1.0.104
	asn1-rs-derive@0.6.0
	asn1-rs-impl@0.2.0
	asn1-rs@0.7.2
	async-trait@0.1.92
	atomic-waker@1.1.2
	autocfg@1.5.1
	aws-lc-rs@1.20.0
	aws-lc-sys@0.48.0
	axum-core@0.5.6
	axum@0.8.9
	base16ct@1.0.0
	base64@0.23.1
	base64ct@1.8.3
	bit-vec@0.9.1
	bitfield-macros@0.19.5
	bitfield@0.19.5
	bitflags@2.13.2
	block-buffer@0.12.1
	block-padding@0.4.2
	block2@0.6.2
	bumpalo@3.20.3
	bytes@1.12.1
	cbc@0.2.1
	cbor4ii@1.2.4
	cc@1.11.1
	cfg-if@1.0.5
	cfg_aliases@0.2.2
	chacha20@0.10.2
	ciborium-io@0.2.2
	ciborium-ll@0.2.2
	ciborium@0.2.2
	cipher@0.5.3
	clap-serde-derive@1.0.0
	clap-serde-proc@0.3.0
	clap@4.6.10
	clap_builder@4.6.10
	clap_complete@4.6.12
	clap_derive@4.6.9
	clap_lex@1.1.1
	cmake@0.1.58
	cmov@0.5.4
	colorchoice@1.0.5
	const-oid@0.10.2
	const_format@0.2.37
	const_format_proc_macros@0.2.37
	core-foundation-sys@0.8.7
	core-foundation@0.10.1
	cpubits@0.1.1
	cpufeatures@0.3.1
	crunchy@0.2.4
	crypto-bigint@0.7.11
	crypto-common@0.2.2
	crypto-primes@0.7.2
	ctr@0.10.1
	ctrlc@3.5.4
	ctutils@0.4.8
	curve25519-dalek-derive@0.1.1
	curve25519-dalek@5.1.0
	darling@0.24.1
	darling_core@0.24.1
	darling_macro@0.24.1
	data-encoding@2.11.1
	der-parser@10.0.0
	der@0.8.3
	deranged@0.5.9
	digest@0.11.3
	dirs-sys@0.5.0
	dirs@6.0.0
	dirs@7.0.0
	dispatch2@0.3.1
	displaydoc@0.2.7
	dunce@1.0.5
	ecdsa@0.17.1
	ed25519-dalek@3.0.0
	ed25519@3.0.0
	elliptic-curve@0.14.3
	endi@1.1.1
	enumflags2@0.7.12
	enumflags2_derive@0.7.12
	env_filter@2.0.0
	env_logger@0.11.13
	equivalent@1.0.3
	errno@0.3.14
	fastrand@2.5.0
	ff@0.14.0
	fiat-crypto@0.3.0
	find-msvc-tools@0.1.15
	form_urlencoded@1.2.3
	futures-core@0.3.34
	futures-io@0.3.34
	futures-lite@2.7.0
	futures-task@0.3.34
	futures-util@0.3.34
	getrandom@0.2.17
	getrandom@0.4.3
	ghash@0.6.0
	git-state@0.1.0
	git2@0.22.0
	group@0.14.0
	half@1.8.3
	half@2.7.1
	hashbrown@0.17.1
	heck@0.5.0
	hex@0.4.3
	hidapi@2.6.7
	hkdf@0.13.0
	hmac@0.13.0
	hostname-validator@1.1.1
	hpke@0.15.3
	http-body-util@0.1.5
	http-body@1.1.0
	http@1.6.0
	httparse@1.10.1
	httpdate@1.0.4
	hybrid-array@0.4.15
	hyper-util@0.1.22
	hyper@1.13.1
	icu_collections@2.4.0
	icu_locale_core@2.4.0
	icu_normalizer@2.4.0
	icu_normalizer_data@2.4.0
	icu_properties@2.4.0
	icu_properties_data@2.4.0
	icu_provider@2.4.0
	ident_case@1.0.1
	idna@1.1.0
	idna_adapter@1.2.2
	indexmap@2.14.2
	inout@0.2.6
	is_debug@1.1.0
	is_terminal_polyfill@1.70.2
	itoa@1.0.19
	jiff-core@0.1.4
	jiff-core@1.0.1
	jiff-static@0.2.41
	jiff-static@1.0.1
	jiff-tzdb-platform@0.1.3
	jiff-tzdb@0.1.9
	jiff@0.2.41
	jiff@1.0.1
	jni-macros@0.22.5
	jni-sys-macros@0.4.1
	jni-sys@0.4.1
	jni@0.22.5
	jobserver@0.1.35
	js-sys@0.3.107
	jsonwebtoken@12.0.0
	keccak@0.2.2
	konst@0.2.20
	konst_macro_rules@0.2.19
	lazy_static@1.5.1
	libc@0.2.192
	libgit2-sys@0.19.0+2.0.0
	libredox@0.1.25
	libz-sys@1.1.33
	linux-raw-sys@0.12.1
	litemap@0.8.3
	lock_api@0.4.14
	log@0.4.35
	mac-notification-sys@0.6.16
	matchit@0.8.4
	mbox@0.7.1
	memchr@2.8.3
	memoffset@0.9.1
	mime@0.3.18
	minimal-lexical@0.2.1
	mio@1.2.6
	ml-dsa@0.1.3
	module-lattice@0.2.7
	nix@0.31.3
	nix@0.32.0
	nom@7.1.3
	notify-rust@4.19.1
	num-bigint@0.4.8
	num-conv@0.2.2
	num-derive@0.4.2
	num-integer@0.1.47
	num-traits@0.2.19
	objc2-core-foundation@0.3.2
	objc2-encode@4.1.0
	objc2-foundation@0.3.2
	objc2@0.6.5
	oid-registry@0.8.1
	oid@0.2.1
	once_cell@1.21.4
	once_cell_polyfill@1.70.2
	openssl-probe@0.2.2
	option-ext@0.2.0
	ordered-stream@0.2.0
	p256@0.14.0
	p384@0.14.0
	p521@0.14.1
	parking@2.2.1
	pem-rfc7468@1.0.0
	pem@4.0.1
	percent-encoding@2.3.2
	picky-asn1-der@0.5.7
	picky-asn1-x509@0.15.6
	picky-asn1@0.10.2
	pin-project-lite@0.2.19
	pkcs1@0.8.0
	pkcs8@0.11.0
	pkg-config@0.3.34
	polyval@0.7.3
	portable-atomic-util@0.2.8
	portable-atomic@1.15.0
	potential_utf@0.1.6
	powerfmt@0.2.1
	ppv-lite86@0.2.21
	primefield@0.14.0
	primeorder@0.14.0
	proc-macro2@1.0.109
	procfs-core@0.18.0
	procfs@0.18.0
	prs-lib@0.5.9
	psl-types@2.0.11
	psl@2.1.284
	quote@1.0.47
	r-efi@6.0.0
	rand@0.10.3
	rand@0.8.8
	rand_chacha@0.3.1
	rand_core@0.10.1
	rand_core@0.6.4
	rcgen@0.14.12
	redox_users@0.5.3
	regex-automata@0.4.18
	regex-syntax@0.8.11
	regex@1.13.1
	rfc6979@0.6.0
	ring@0.17.14
	rpassword@7.5.5
	rsa@0.10.0
	rtoolbox@0.0.6
	rustc_version@0.4.1
	rusticata-macros@4.1.0
	rustix@1.1.6
	rustls-native-certs@0.8.5
	rustls-pki-types@1.16.0
	rustls-platform-verifier-android@0.2.0
	rustls-platform-verifier@0.7.1
	rustls-webpki@0.103.17
	rustls@0.23.49
	rustversion@1.0.23
	same-file@1.0.6
	schannel@0.1.31
	scopeguard@1.2.0
	sec1@0.8.1
	secstr@0.5.1
	security-framework-sys@2.17.0
	security-framework@3.7.0
	semver@1.0.28
	serde@1.0.230
	serde_bytes@0.11.19
	serde_cbor@0.11.2
	serde_core@1.0.230
	serde_derive@1.0.230
	serde_json@1.0.157
	serde_repr@0.1.21
	serde_spanned@1.1.3
	serdect@0.4.3
	sha1@0.11.0
	sha2@0.11.3
	shadow-rs@2.0.0
	shake@0.1.0
	shellexpand@3.1.2
	shlex@2.0.1
	signal-hook-registry@1.4.8
	signal-hook@0.4.6
	signature@3.0.0
	simd_cesu8@1.2.1
	simdutf8@0.1.5
	slab@0.4.12
	smallvec@1.16.5
	socket2@0.6.7
	soft-fido2-crypto@0.22.3
	soft-fido2-ctap@0.22.3
	soft-fido2-transport@0.22.3
	soft-fido2@0.22.3
	spin@0.12.3
	spki@0.8.1
	sponge-cursor@0.1.0
	stable_deref_trait@1.2.1
	strsim@0.11.1
	subtle@2.6.1
	syn@1.0.109
	syn@2.0.119
	syn@3.0.10
	sync_wrapper@1.0.3
	synstructure@0.13.2
	synstructure@0.14.0
	systemd-journal-logger@2.2.2
	target-lexicon@0.12.16
	tauri-winrt-notification@0.8.1
	tempfile@3.27.0
	thiserror-impl@2.0.24
	thiserror@2.0.24
	time-core@0.1.9
	time-macros@0.2.32
	time@0.3.55
	tinystr@0.8.5
	tokio-macros@2.7.2
	tokio-rustls@0.26.6
	tokio@1.55.0
	toml@1.2.3+spec-1.1.0
	toml_datetime@1.1.3+spec-1.1.0
	toml_parser@1.1.7+spec-1.1.0
	toml_writer@1.2.0+spec-1.1.0
	tower-layer@0.3.3
	tower-service@0.3.3
	tower@0.5.3
	tracing-attributes@0.1.31
	tracing-core@0.1.36
	tracing@0.1.44
	try-lock@0.2.5
	tss-esapi-sys@0.6.0
	tss-esapi@7.7.0
	tungstenite@0.30.0
	typenum@1.20.1
	uds_windows@1.2.1
	unicode-ident@1.0.27
	unicode-xid@0.2.6
	universal-hash@0.6.1
	untrusted@0.7.1
	untrusted@0.9.0
	ureq-proto@0.7.2
	ureq@3.6.0
	url@2.5.9
	utf8-zero@0.8.1
	utf8_iter@1.1.0
	utf8parse@0.2.2
	utf_types@1.0.0
	uuid@1.29.2
	vcpkg@0.2.15
	version-compare@0.2.1
	walkdir@2.5.0
	want@0.3.2
	wasi@0.11.1+wasi-snapshot-preview1
	wasm-bindgen-macro-support@0.2.130
	wasm-bindgen-macro@0.2.130
	wasm-bindgen-shared@0.2.130
	wasm-bindgen@0.2.130
	webpki-root-certs@1.0.12
	webpki-roots@1.0.12
	which@8.0.6
	winapi-util@0.1.11
	windows-collections@0.3.2
	windows-core@0.62.2
	windows-future@0.3.2
	windows-implement@0.60.2
	windows-interface@0.59.3
	windows-link@0.100.0
	windows-link@0.101.0
	windows-link@0.2.1
	windows-numerics@0.3.1
	windows-result@0.4.1
	windows-strings@0.5.1
	windows-sys@0.101.0
	windows-sys@0.52.0
	windows-sys@0.61.2
	windows-targets@0.52.6
	windows-threading@0.2.1
	windows-version@0.1.7
	windows@0.62.2
	windows_aarch64_gnullvm@0.52.6
	windows_aarch64_msvc@0.52.6
	windows_i686_gnu@0.52.6
	windows_i686_gnullvm@0.52.6
	windows_i686_msvc@0.52.6
	windows_x86_64_gnu@0.52.6
	windows_x86_64_gnullvm@0.52.6
	windows_x86_64_msvc@0.52.6
	winnow@1.0.5
	wnaf@0.14.1
	writeable@0.6.4
	x509-parser@0.18.1
	yasna@0.6.0
	yoke-derive@0.8.4
	yoke@0.8.4
	zbus@6.9.0
	zbus_macros@6.9.0
	zbus_utils@6.2.0
	zcheapstr@1.3.0
	zerocopy-derive@0.8.63
	zerocopy@0.8.63
	zerofrom-derive@0.1.8
	zerofrom@0.1.8
	zeroize@1.9.2
	zeroize_derive@1.5.0
	zerotrie@0.2.5
	zerovec-derive@0.11.7
	zerovec@0.11.9
	zmij@1.0.23
	zocket@0.2.1
	zoter@0.3.0
	zruntime@0.2.5
"

RUST_MIN_VER="1.93.0"

inherit cargo linux-info optfeature shell-completion systemd udev

DESCRIPTION="Software FIDO2 authenticator that offers passkeys as a virtual security key"
HOMEPAGE="https://github.com/pando85/passless"
SRC_URI="
	https://github.com/pando85/passless/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${CARGO_CRATE_URIS}
"

LICENSE="GPL-3"
# Dependent crate licenses. AGPL-3 is for the soft-fido2 crates.
LICENSE+="
	AGPL-3 AGPL-3+ Apache-2.0 Apache-2.0-with-LLVM-exceptions BSD
	CDLA-Permissive-2.0 ISC LGPL-3 MIT MPL-2.0 Unicode-3.0 Unlicense
	ZLIB
"
SLOT="0"
KEYWORDS="~amd64"
IUSE="+agent gateway +sync tpm"
# raa-gateway runs `passless agent mcp playwright`
REQUIRED_USE="gateway? ( agent )"

# The range of libgit2 is the one that libgit2-sys accepts.
DEPEND="
	>=dev-libs/libgit2-2.0.0:= <dev-libs/libgit2-2.1:=
	virtual/libudev:=
	tpm? ( >=app-crypt/tpm2-tss-2.4.6:= )
"
RDEPEND="
	${DEPEND}
	acct-group/fido
"
BDEPEND="virtual/pkgconfig"

CONFIG_CHECK="~HIDRAW ~UHID"

QA_FLAGS_IGNORED="usr/bin/.*"

pkg_setup() {
	linux-info_pkg_setup
	rust_pkg_setup
}

src_configure() {
	# Not the copy that is bundled in libgit2-sys
	export LIBGIT2_NO_VENDOR=1

	local myfeatures=(
		$(usev agent passless-rs/agent)
		$(usev sync passless-rs/sync)
		$(usev tpm passless-rs/tpm)
	)
	cargo_src_configure --package passless-rs $(usev gateway "--package raa-gateway")
}

src_test() {
	# The same subset as upstream's Arch package: these tests need D-Bus, a TPM,
	# other users or real browser processes.
	local CARGO_SKIP_TESTS=(
		agent::prompt::dbus_tests
		authenticator::pin_state_tests::a_blocked_tpm_pin_can_be_removed
		authenticator::pin_state_tests::the_tpm_state_is_followed_and_reset
		tpm_portable_missing_parent_errors
		agent::browser::tests::test_cdp_pipes_drop_closes_fds
		agent::browser::tests::test_child_in_separate_process_group
		agent::browser::tests::test_no_fd_leakage_to_child
		agent::browser::tests::test_concurrent_launch_and_revoke
		agent::browser::tests::test_manager_cleanup_detects_inode_change
		agent::runtime::tests
		agent::launcher::tests::test_spawn_principal_non_root_fails_closed
		commands::agent_admin::tests::auto_fails_when_no_agent_detected
		# Portage's sandbox adds variables to the environment of the child, and
		# overflows the small stack
		agent::prompt::tests::process_child_has_a_scrubbed_environment_no_new_privs_and_no_inherited_fds
		agent::safe_fs::tests::a_tree_of_any_depth_is_removed_with_few_descriptors_and_a_small_stack
		# Upstream does not know the aead_checktag error of GnuPG 2.5
		storage::pass::tests::a_passkey_that_cannot_be_opened_does_not_hide_the_others
	)

	# Not ${T}: passless refuses directories below one that is group-writable, as
	# ${PORTAGE_TMPDIR}/portage is, and the path is too long for gpg-agent sockets.
	local -x TMPDIR=$(mktemp -d /tmp/passless.XXXXXX || die)
	# Not cargo_src_test, which tests a release build: the tests need hooks that
	# only debug builds have, and with fat LTO they take several GiB of memory.
	local -x CARGO_PROFILE_DEV_DEBUG=0
	set -- "${CARGO}" test "${ECARGO_ARGS[@]}" --package passless-core --lib --bins \
		-- "${CARGO_SKIP_TESTS[@]/#/--skip=}"
	einfo "${@}"
	cargo_env "${@}" || die "cargo test failed"
	rm -r "${TMPDIR}" || die
}

src_install() {
	local target_dir=$(cargo_target_dir)

	dobin "${target_dir}"/passless{,-git-sync}
	use agent && dobin "${target_dir}"/sign-proxy
	use gateway && dobin "${target_dir}"/raa-gateway

	# cargo-1.100 changed build/<pkg>-<hash>/out to build/<pkg>/<hash>/out
	local completions=$(
		find "${target_dir}"/build -type d -path '*/passless-rs*/out/completions' -print -quit
	)
	[[ -n ${completions} ]] || die "shell completions not found"
	newbashcomp "${completions}"/passless.bash passless
	dozshcomp "${completions}"/_passless
	dofishcomp "${completions}"/passless.fish
	insinto /usr/share/elvish/lib
	doins "${completions}"/passless.elv

	systemd_douserunit contrib/systemd/passless.service
	udev_dorules contrib/udev/90-passless.rules
	insinto /usr/lib/modules-load.d
	newins contrib/modules-load.d/fido.conf passless.conf

	dodoc -r README.md CHANGELOG.md docs
}

pkg_postinst() {
	udev_reload

	if [[ -z ${REPLACING_VERSIONS} ]]; then
		elog "To let a user create the virtual security key, add them to the 'fido' group,"
		elog "then log out and in again:"
		elog "    usermod -aG fido <user>"
		elog "The uhid kernel module is loaded at boot. To load it now:"
		elog "    modprobe uhid"
		elog "Then start passless as that user, not as root:"
		elog "    systemctl --user enable --now passless.service"
	fi

	optfeature "the default storage backend" app-admin/pass
	optfeature "syncing the password store" dev-vcs/git
	optfeature "confirming sign-ins on the desktop" virtual/notification-daemon
	use agent && optfeature "browser tools for agents (Playwright MCP)" net-libs/nodejs
}

pkg_postrm() {
	udev_reload
}
