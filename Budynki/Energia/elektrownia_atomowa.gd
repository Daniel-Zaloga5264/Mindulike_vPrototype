# elektrownia_atomowa.gd
#
# This file is part of: Mindulike vPrototype
#     https://github.com/Daniel-Zaloga5264
#
# Copyright (C) 2022-2024, 2026 Daniel Załoga
#
# This program is free software: you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation, either version 3 of the License, or
# (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.

extends "res://Budynki/Energia/elektrownia.gd"

var nowy_przepływ_energii : int = 0


func działanie_po_ponoszeniu_procji_pawila() -> void:
	działanie_po_zużyciu_procji_pawila()


func działanie_po_zużyciu_procji_pawila() -> void:
	if liczba_procyj_pawila <= 8:
		obudowa.frame = 1 + liczba_procyj_pawila
	else:
		obudowa.frame = 10
	
	nowy_przepływ_energii = obudowa.frame * ilość_energii_za_1_procję_pawila
	
	if nowy_przepływ_energii != przepływ_energii:
		Skrypt_Globalny.działanie_przy_różnicy_przepływóch_energii_elektrowni_atomowej(self)
		przepływ_energii = nowy_przepływ_energii
