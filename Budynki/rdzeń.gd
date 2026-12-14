# rdzeń.gd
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

extends "res://Elementy_budynków/struktura_z_przepływem_energii_i_czasem_pracy_i_wejściem_surowców.gd"

@export var maksymalna_ilość_surowców : int = 0

var ilości_surowców : Array = [200, 200, 200, 200, 200]

@onready var wejścia_surowców : Array[Area2D] = [
	wejście_surowców,
	$Wejście_surowców_3_na_3_2,
	$Wejście_surowców_3_na_3_3,
	$Wejście_surowców_3_na_3_4,
	$Wejście_surowców_3_na_3_5,
]


func sprawdzenie_czy_ponosić_surowce() -> void:
	for f in range(5):
		if ilości_surowców[f] < maksymalna_ilość_surowców and wejścia_surowców[f].has_overlapping_bodies():
			for surowiec in wejścia_surowców[f].get_overlapping_bodies():
				if ilości_surowców[f] < maksymalna_ilość_surowców:
					ilości_surowców[f] += 1
					surowiec.queue_free()
				else:
					break


func działanie_przy_braku_wytrzymałości() -> void:
	$"../../..".działanie_po_zniszczeniu_rdzenia()
	Skrypt_Globalny.działanie_przy_usuwaniu_niepunktu_energii(self)


func _on_wejście_surowców_body_entered(węgiel: Node2D) -> void:
	if ilości_surowców[0] < maksymalna_ilość_surowców:
		ilości_surowców[0] += 1
		węgiel.queue_free()


func _on_wejście_surowców_3_na_3_2_body_entered(miedź: Node2D) -> void:
	if ilości_surowców[1] < maksymalna_ilość_surowców:
		ilości_surowców[1] += 1
		miedź.queue_free()


func _on_wejście_surowców_3_na_3_3_body_entered(żelazo: Node2D) -> void:
	if ilości_surowców[2] < maksymalna_ilość_surowców:
		ilości_surowców[2] += 1
		żelazo.queue_free()


func _on_wejście_surowców_3_na_3_4_body_entered(stal: Node2D) -> void:
	if ilości_surowców[3] < maksymalna_ilość_surowców:
		ilości_surowców[3] += 1
		stal.queue_free()


func _on_wejście_surowców_3_na_3_5_body_entered(uran: Node2D) -> void:
	if ilości_surowców[4] < maksymalna_ilość_surowców:
		ilości_surowców[4] += 1
		uran.queue_free()

func wyłączenie() -> void:
	pass
