# pocisk.gd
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

@export var szybkość : float = 0.0
@export var czas_istnienia : int = 0

var kierunek_i_szybkość := Vector2.ZERO
var siła_uderzenia : int = 0

@onready var area2D : Area2D = $Area2D

func _physics_process(_delta: float) -> void:
	if area2D.has_overlapping_bodies():
		Skrypt_Globalny.stworzenie_dźwięku(Skrypt_Globalny.dźwięk_uderzenia_Scena, position)
		Skrypt_Globalny.atakowanie_celu(area2D.get_overlapping_bodies()[0], siła_uderzenia)
		queue_free()
	
	elif czas_istnienia > 0:
		czas_istnienia -= 1
	else:
		queue_free()
	
	position += kierunek_i_szybkość
