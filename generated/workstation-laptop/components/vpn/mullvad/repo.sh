source /ctx/lib/packages.helper.sh

add_pinned_repo "mullvad-stable" "https://repository.mullvad.net/rpm/stable/mullvad.repo" \
    "$ASSET_REPO_KEY_URL" "$ASSET_REPO_KEY_SHA256" /etc/pki/rpm-gpg/RPM-GPG-KEY-mullvad 99
