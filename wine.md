INSTALL WINE ON 64-BIT SYSTEM TO PLAY COMPATIBLE 32 BIT VIDEO GAMES
===================================================================

1. Enable 32-bit packages:
sudo dpkg add-architecture i386

2. Synchronize your personal vault with official repositories:
sudo apt update

3. Download and install the WineHQ's (compatibility layer for Windows applications on POSIX systems) repository key:
wget -nc https://dl.winehq.org/wine-builds/winehq.key | gpg --dearmor | sudo tee /etc/apt/keyrings/winehq-keyring.gpg

6. Add the WineHQ repository in your sources'list:
echo "deb https://dl.winehq.org/wine-builds/debian/ bookworm main" > /etc/apt/sources.list.d/aux.list

7. Again, update your packages' list:
sudo apt update

8. Install the staging branch if you want even newer packages not yet upstreamed into the development branch:
sudo apt install --install-recommends winehq-staging && sudo apt install winetricks

9. Create a 32-bit wineprefix on a 64-bit system to run correctly 32-bit applications (including most of modern video \
games):
WINEARCH=win32 WINEPREFIX=~/.wine-games wine winecfg

N.B.: Once a 32 bit wineprefix is created, you no longer have to specify WINEARCH in the command line to use it, as \
the architecture of an existing wineprefix cannot be changed.


0. Install wine and its auxilliary tool:
`sudo xbps-install -S wine winetricks wine-mono wine-gecko`

10. Create a new prefix to compartimentalize your different wine instances and prevent them from mingling with broken \
dependencies. Then make it permanent as a new environment variable.
```elvish
sed -i "set E:WINEARCH = win64 \
set E:WINEPREFIX = '/home/aurele/.wine-games'" ~/.config/elvish/rc.elv
exec elvish
wine winecfg
```

*N.B.*: Alternatively, you can run `WINEPREFIX=<path/to/wineprefix> wine <command>`.

11. Accept the automatic installation for both Gecko and Mono (respectively .net framework and HTML engine rendering) \
as they are required dependencies.

12. Install a helper script to download and install various redistributable runtime libraries required to run some \
programs in Wine:
sudo apt install winetricks

13. Run the auxilliary tool to add some Windows-related components to ensure games will work properly:
wine winetricks --gui

14. Check off the following components to add them to wine's environment:
d3dx*
physx
vcrun*
wmp*
xact*
xna*

15. Install the essential font's package.
`winetricks corefonts`

16. Restart wine to regenerate the newly installed fonts.
`wineboot`

17. Run a game's installer by setting the working directory for the program if it needs it:
`wine start /unix <path/to/msi/or/exe/installer>` / `wine msiexec /i <msi_file>`

18. Uninstall a program installed with wine
`wine uninstaller`


=================================================
sudo xbps-install -S void-repo-multilib void-repo-multilib-nonfree
sudo xbps-install -S nvidia580-libs-32bit libglvnd-32bit vulkan-loader-32bit \
  gnutls-32bit libgcc-32bit libstdc++-32bit wine wine-32bit winetricks wine-gecko
=================================================
  
with-env { WINEPREFIX: $"($env.HOME)/Games/t4c32bit", WINEARCH: "win32" } {
    wineboot --init  // optionnel car wine crée un nouveau préfixe lors de sa première exécution
    wine ~/Downloads/t4c_launcher_setup.exe
}

// dotnet 4.8 fonctionne mieux que l'émulation wine-mono et est rétrocompatible avec dotnet 4.6
with-env { WINEPREFIX: $"($env.HOME)/Games/t4c32bit" } {
    winetricks -q dotnet48 corefonts
    winetricks -q vcrun2022
}

// Optionnel : supprimer des paquets selon leur ID:
with-env { WINEPREFIX: $"($env.HOME)/Games/t4c32bit" } {
    wine uninstaller --remove "{6ACBF2AF-9C57-5316-AE54-8AF0404959C5}"
    wine uninstaller --remove "{6F51A098-3BDC-5018-8634-4728247AD42F}"
}

// Optionnel : accéder à la configuration pour utiliser (par exemple) un bureau virtuel et fixer une résolution
  with-env { WINEPREFIX: $"($env.HOME)/Games/t4c32bit" } { wine winecfg }
  
=================================================
DAOC
====

with-env { WINEPREFIX: $"($env.HOME)/Games/daoc", WINEARCH: "win64" } {
    wine ~/Downloads/DAoCSetup.exe
    wine ~/Downloads/EdenLauncher.msi
    winetricks -q d3dx9 corefonts cvrun2010 vcrun2013 vcrun2015 vcrun2019 vcrun2022 d3dx9 d3dcompiler_47 dxvk dotnet48
}
====

glxinfo | grep -i "opengl renderer"
vulkaninfo | grep i "deviceName"

====

with-env { WINEPREFIX: $"($env.HOME)/Games/daoc", DXVK_HUD: "fps,gpuload" } {
    wine "C:\\Program Files (x86)\\EdenLauncher\\EdenLauncher.exe"
}

==========================
Voir les paquets installés
==========================

with-env { WINEPREFIX: "/home/aurele/Games/age_of_mythology" } {                                                         03/06/26 01:12:05
    wine uninstaller --list
}

with-env { WINEPREFIX: "/home/aurele/Games/age_of_mythology" } {
    winetricks list-installed
}
