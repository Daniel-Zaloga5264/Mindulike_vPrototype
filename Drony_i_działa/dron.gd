# dron.gd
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

const identyfikator : int = 0

@export var maksymalna_ilość_wytrzymałości : int = 0

var v
var a
var r
var speed := 200
var ACCELERATION = 500

@onready var ilość_wytrzymałości : int = maksymalna_ilość_wytrzymałości

@onready var animationPlayer : AnimationPlayer = $AnimationPlayer
@onready var kamera : Camera2D = $"../../../Kamera"
@onready var rdzeń : StaticBody2D = $"../../Elektrownie/Rdzeń"


func _ready() -> void:
	$Pancerz.self_modulate = Color.WHITE


func _physics_process(_delta: float) -> void:
	
	if velocity == Vector2(0, 0):
		v = get_global_mouse_position() - global_position
		a = v.angle()
		r = global_rotation
		global_rotation = lerp_angle(global_rotation, a, 10 * _delta)
	else:
		v = kamera.global_position - global_position
		a = v.angle()
		r = global_rotation
		global_rotation = lerp_angle(global_rotation, a, 10 * _delta)
		
	if global_position.distance_to(kamera.global_position) >= 20:
		velocity = velocity.move_toward(Vector2(cos(rotation), sin(rotation)) * speed, ACCELERATION * _delta)
	else:
		velocity = velocity.move_toward(Vector2.ZERO, ACCELERATION * _delta)
	
	set_velocity(velocity)
	move_and_slide()


func działanie_przy_braku_wytrzymałości() -> void:
	kamera.position = rdzeń.position
	position = rdzeń.position
	rotation = -PI / 2
	ilość_wytrzymałości = maksymalna_ilość_wytrzymałości
	set_physics_process(false)
	animationPlayer.play("Przezroczystość")	


func włączenie() -> void:
	set_physics_process(true)
