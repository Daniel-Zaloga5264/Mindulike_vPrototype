# elektrownia_węglowa.gd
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


func działanie_po_ponoszeniu_procji_pawila() -> void:
	if przepływ_energii == 0:
		liczba_procyj_pawila -= 1
		przepływ_energii = maksymalny_przepływ_energii
		postęp_pracy = 0
		włączenie_lamp()
		Skrypt_Globalny.działanie_przy_innym_przepływie_energii_niepunktu_energii(self, true)
