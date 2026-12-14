# wróg_ruszacz_ciała.gd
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

@export var niezwyciężony : bool = false
@export var maksymalna_ilość_wytrzymałości : int = 0
@export var szybkość : float = 0.0

const identyfikator : int = 0

var punkt := Vector2.ZERO
var numer_punktu : int = 0

var jest_obiekt_na_ścieżce : bool = false

@onready var ciało : Sprite2D = $"Ciało"
@onready var wykrywacz_obiektów : Area2D = $"Wykrywacz_obiektów"

@onready var ilość_wytrzymałości : int = maksymalna_ilość_wytrzymałości
@onready var długość_ścieżki : int = Skrypt_Globalny.mapa.ścieżka.size()


func _ready() -> void:
	punkt = Skrypt_Globalny.mapa.ścieżka[numer_punktu]
	velocity = (punkt - position).normalized() * szybkość
	look_at(punkt)


func _physics_process(_delta: float) -> void:
	if jest_obiekt_na_ścieżce:
		if not wykrywacz_obiektów.has_overlapping_bodies():
			jest_obiekt_na_ścieżce = false
	else:
		if wykrywacz_obiektów.has_overlapping_bodies():
			jest_obiekt_na_ścieżce = true
			return
		
		if position.distance_to(punkt) > 1:
			move_and_collide(velocity)
		else:
			numer_punktu += 1
			
			if numer_punktu < długość_ścieżki:
				odczytywanie_kolejnego_punktu_i_kierowanie_się_do_jego()
			else:
				set_physics_process(false)


func odczytywanie_kolejnego_punktu_i_kierowanie_się_do_jego() -> void:
	punkt = Skrypt_Globalny.mapa.ścieżka[numer_punktu]
	velocity = (punkt - position).normalized() * szybkość
	look_at(punkt)


func działanie_przy_braku_wytrzymałości() -> void:
	if niezwyciężony:
		ilość_wytrzymałości = maksymalna_ilość_wytrzymałości
	else:
		queue_free()
