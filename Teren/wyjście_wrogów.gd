# wyjście_wrogów.gd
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

extends Area2D

const wróg_Scena = preload("res://Drony_i_działa/Wróg.tscn")

@onready var węzeł_wrogów = $"../../Wrogowie"


func przywołanie_wroga() -> void:
	var wróg = wróg_Scena.instantiate()
	
	wróg.global_position = global_position
	węzeł_wrogów.add_child(wróg)


func przywołanie_super_wroga() -> void:
	var super_wróg = load("res://Drony_i_działa/Super_wróg.tscn").instantiate()
	
	super_wróg.global_position = global_position
	węzeł_wrogów.add_child(super_wróg)
