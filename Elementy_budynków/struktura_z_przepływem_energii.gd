# struktura_z_przepływem_energii.gd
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

extends "res://Elementy_budynków/struktura.gd"

@export var rola_energetyczna := Skrypt_Globalny.Role_energetyczne.WYTWARZACZ
@export var przepływ_energii : int = 0

var numer_grupy_energetycznej : int = 0

@onready var obudowa : AnimatedSprite2D = $Obudowa


func włączenie_lamp() -> void:
	if obudowa.frame == 0:
		obudowa.frame = 1


func wyłączenie_lamp() -> void:
	if obudowa.frame:
		obudowa.frame = 0
