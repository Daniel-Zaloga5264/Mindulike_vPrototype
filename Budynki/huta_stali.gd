# huta_stali.gd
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

extends "res://Elementy_budynków/huta_stali_lub_wiertnica.gd"

@export var maksymalny_przepływ_energii : int = 0

@onready var wejście_surowców : Area2D = $"Wejście_surowców"
@onready var wejście_surowców2 : Area2D = $"Wejście_surowców2"
@onready var dźwięk_pracy : AudioStreamPlayer2D = $"Dźwięk_pracy"


func pracowanie() -> void:
	sprawdzenie_czy_ponosić_surowce()
	
	if jest_wytwór_w_procesie:
		postęp_pracy += 1
		
		if postęp_pracy == czas_pracy:
			postęp_pracy = 0
			ilości_surowców[2] += 1
			są_gotowe_wytwory = true
			
			if można_wytwarzać_kolejny_wytwór():
				ilości_surowców[0] -= 1
				ilości_surowców[1] -= 1
				dźwięk_pracy.play()
			else:
				dźwięk_pracy.stop()
				jest_wytwór_w_procesie = false
				wyłączenie_lamp()
				Skrypt_Globalny.działanie_przy_innym_przepływie_energii_niepunktu_energii(self, false)
				przepływ_energii = 0
	
	elif można_wytwarzać_kolejny_wytwór():
		ilości_surowców[0] -= 1
		ilości_surowców[1] -= 1
		dźwięk_pracy.play()
		jest_wytwór_w_procesie = true
		przepływ_energii = maksymalny_przepływ_energii
		włączenie_lamp()
		Skrypt_Globalny.działanie_przy_innym_przepływie_energii_niepunktu_energii(self, true)


func można_wytwarzać_kolejny_wytwór() -> bool:
	return ilości_surowców[2] < maksymalna_ilość_surowców and ilości_surowców[0] > 0 and ilości_surowców[1] > 0


func sprawdzenie_czy_ponosić_surowce() -> void:
	if ilości_surowców[0] < maksymalna_ilość_surowców and wejście_surowców.has_overlapping_bodies():
		ilości_surowców[0] += 1
		wejście_surowców.get_overlapping_bodies()[0].queue_free()
	
	if ilości_surowców[1] < maksymalna_ilość_surowców and wejście_surowców2.has_overlapping_bodies():
		ilości_surowców[1] += 1
		wejście_surowców2.get_overlapping_bodies()[0].queue_free()


func położenie_surowca() -> void:
	var stal = Skrypt_Globalny.sceny_surowców_i_ich_informacje[3][0].instantiate()
	stal.global_position = wyjście_surowców.global_position
	get_parent().get_parent().get_child(3).add_child(stal)
	
	ilości_surowców[2] -= 1
	wytwór_został_położony = true
	
	if ilości_surowców[2] == 0:
		są_gotowe_wytwory = false


func włączenie() -> void:
	if jest_wytwór_w_procesie:
		dźwięk_pracy.play()
		włączenie_lamp()
	
	set_physics_process(true)


func wyłączenie() -> void:
	dźwięk_pracy.stop()
	wyłączenie_lamp()
	set_physics_process(false)
