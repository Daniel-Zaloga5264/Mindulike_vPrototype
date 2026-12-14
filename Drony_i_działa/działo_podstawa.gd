# działo_podstawa.gd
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

extends "res://Elementy_budynków/struktura_z_przepływem_energii_i_czasem_pracy_i_wejściem_surowców.gd"

var koło_zasięgu : Sprite2D = null

@onready var głowa : Sprite2D = $"Głowa"


func włączenie() -> void:
	głowa.process_mode = Node.PROCESS_MODE_INHERIT


func wyłączenie() -> void:
	głowa.process_mode = Node.PROCESS_MODE_DISABLED


func działanie_przy_braku_wytrzymałości() -> void:
	koło_zasięgu.queue_free()
	Skrypt_Globalny.działanie_przy_usuwaniu_niepunktu_energii(self)
