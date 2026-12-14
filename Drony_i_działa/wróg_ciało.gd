# wróg_ciało.gd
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

extends Sprite2D

@export var szybkość_obracania_się : float = 0.0

var rdzeń_działa : bool = true
@onready var ruszacz_ciała : CharacterBody2D = $".."


func _ready() -> void:
	set_physics_process(false)


func _physics_process(_delta: float) -> void:
	rotation += szybkość_obracania_się


func działanie_po_wykryciu_wroga() -> void:
	set_physics_process(false)


func amunicja_jest_załadowana() -> bool:
	return true


func działanie_po_wystrzeleniu_pocisków() -> void:
	pass


func działanie_przy_braku_wrogów() -> void:
	if rdzeń_działa:
		set_physics_process(false)
		rotation = 0
	else:
		set_physics_process(true)
