# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit cmake desktop xdg

DESCRIPTION="A refined, classic DOOM source port for Windows and Linux"
HOMEPAGE="https://www.doomretro.com/"
SRC_URI="https://github.com/bradharding/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	media-libs/libsdl2[sound,video,opengl]
	media-libs/sdl2-image[png,jpeg]
	media-libs/sdl2-mixer[midi,mp3,vorbis,wav]
"
RDEPEND="${DEPEND}"

src_install() {
	# Deixa o sistema nativo do jogo instalar tudo nos locais corretos
	# (Binário em /usr/bin e recursos em /usr/share/doomretro)
	cmake_src_install

	# Instala os ícones do upstream (res/doomretro.iconset) no tema
	# hicolor, para o atalho do menu encontrá-los pelo nome "doomretro".
	# Sem isso, o make_desktop_entry abaixo aponta para um ícone que
	# não existe em /usr/share/icons e o menu mostra um ícone genérico.
	newicon -s 16 "res/doomretro.iconset/icon_16x16.png" doomretro.png
	newicon -s 32 "res/doomretro.iconset/icon_32x32.png" doomretro.png
	newicon -s 64 "res/doomretro.iconset/icon_32x32@2x.png" doomretro.png
	newicon -s 128 "res/doomretro.iconset/icon_128x128.png" doomretro.png
	newicon -s 256 "res/doomretro.iconset/icon_256x256.png" doomretro.png
	newicon -s 512 "res/doomretro.iconset/icon_512x512.png" doomretro.png

	# Cria o ícone no menu de aplicativos do Linux
	make_desktop_entry "doomretro" "DOOM Retro" "doomretro" "Game;ActionGame;"

	einstalldocs
}
