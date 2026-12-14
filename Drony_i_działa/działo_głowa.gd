# działo_głowa.gd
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

@export var maksymalna_ilość_amunicji : int = 0
@export var potrzebna_ilość_amunicji_do_wystrzału : int = 0

var ilość_amunicji : int = 0

@onready var podstawa = $".."
@onready var identyfikator : int = podstawa.identyfikator


func _physics_process(_delta: float) -> void:
	if ilość_amunicji < maksymalna_ilość_amunicji:
		if podstawa.wejście_surowców.get_overlapping_bodies():
			ilość_amunicji += 1
			podstawa.wejście_surowców.get_overlapping_bodies()[0].queue_free()


func działanie_po_wykryciu_wroga() -> void:
	pass


func amunicja_jest_załadowana() -> bool:
	return ilość_amunicji >= potrzebna_ilość_amunicji_do_wystrzału


func działanie_po_wystrzeleniu_pocisków() -> void:
	ilość_amunicji -= potrzebna_ilość_amunicji_do_wystrzału


func działanie_przy_braku_wrogów() -> void:
	pass
