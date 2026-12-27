# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit acct-group

DESCRIPTION="Group with access to /dev/uhid, for software FIDO2 authenticators"

# No ID is reserved for this group in ::gentoo, so let the system choose one.
ACCT_GROUP_ID=-1
