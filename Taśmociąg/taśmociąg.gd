# taśmociąg.gd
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

extends StaticBody2D

@export var identyfikator : int = 0
@export var maksymalna_ilość_wytrzymałości : int = 0

@onready var ilość_wytrzymałości : int = maksymalna_ilość_wytrzymałości

func _ready() -> void:
	$AnimatedSprite2D.play()


func działanie_przy_braku_wytrzymałości() -> void:
	$"Kierunek_tasmociągu".position += Vector2(0.0, -4.0)
	Skrypt_Globalny.pole_usuwania_surowców.transform = $"Kierunek_tasmociągu".global_transform
	
	for dane_pola in get_world_2d().direct_space_state.intersect_shape(Skrypt_Globalny.pole_usuwania_surowców):
		dane_pola["collider"].queue_free()
