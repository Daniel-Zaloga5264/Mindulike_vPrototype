# surowiec.gd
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

extends CharacterBody2D

@onready var kierunek_tasmociągu = $"Kierunek_tasmociągu"
@onready var timer = $Timer

var vector: Vector2

func _physics_process(_delta) -> void:
	if kierunek_tasmociągu.get_overlapping_areas():
		vector = Vector2.ZERO
		
		for pole_tasmociągu in kierunek_tasmociągu.get_overlapping_areas():
			if	 pole_tasmociągu.global_rotation_degrees ==	  0.0:
				vector.y = -1
			elif pole_tasmociągu.global_rotation_degrees ==  90.0:
				vector.x =  1
			elif pole_tasmociągu.global_rotation_degrees == -90.0:
				vector.x = -1
			else:#pole_tasmociągu.global_rotation_degrees == 270.0:
				vector.y =  1
		
		if !test_move(transform, Vector2(vector.x, 0) * 0.25):
			position += Vector2(vector.x, 0) * 0.25
			#move_and_collide(vector * 0.001 / delta)
		
		if !test_move(transform, Vector2(0, vector.y) * 0.25):
			position += Vector2(0, vector.y) * 0.25
