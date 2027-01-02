dnf5 swap -y fedora-logos generic-logos

# generic-logos draws a cartoon hot dog under the same icon names as the Fedora logo.
# Fedora's Plasma theme sets start-here on the app menu.
# os-release names fedora-logo-icon as the logo.
icons=/usr/share/icons/hicolor/scalable/apps
for icon in start-here fedora-logo-icon; do
    ln -sfn ../../../breeze/places/64/start-here-kde.svg "${icons}/${icon}.svg"
    test -e "${icons}/${icon}.svg"
done

sed -i 's|^LogoPath=.*|LogoPath=start-here-kde|' /etc/xdg/kcm-about-distrorc
grep -qx 'LogoPath=start-here-kde' /etc/xdg/kcm-about-distrorc
