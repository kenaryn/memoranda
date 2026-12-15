#!/usr/bin/env zsh
#: Description : Remove all files and settings related to Wine environment.

# If string's length is non-zero AND file is non-empty
if [[ -n "${WINEPREFIX}" ]] && [[ -s "${WINEPREFIX}" ]]; then
    rm -rf "${WINEPREFIX}"
else
    printf '%s\n' "No Wine prefix has been found. Nothing to remove."
fi

# If file exists and is non empty
if [[ -s "${HOME}/share/mime/packages/" ]]; then
    rm -f ~/.local/share/mime/packages/x-wine*
fi

rm -f ~/.local/share/applications/wine-extension*
rm -f ~/.local/share/icons/hicolor/*/*/application-x-wine-extension*
rm -f ~/.local/share/mime/application/x-wine-extension*
rm -f ~/.config/menus/applications-merged/wine*

# If file exists and is a symbolic link
if [[ -h "${HOME}/share/applications/wine" ]]; then
    rm -f ~/.local/share/applications/wine
fi

rm -f ~/.local/share/desktop-directories/wine*

# If file exists and is a directory
if [[ -d "${HOME}/.local/share/icons/\*-x-wine-\*" ]]; then
    rm -f ~/.local/share/icons/*-x-wine-*.{xpm,png}
fi

printf '%s\n' "All files and settings related to Wine have been removed."
exit 0
