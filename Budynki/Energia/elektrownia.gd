# elektrownia.gd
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

@export var maksymalna_liczba_procji_pawila : int = 0
@export var ilość_energii_za_1_procję_pawila : int = 0
@export var maksymalny_przepływ_energii : int = 0

var liczba_procyj_pawila : int = 0

@onready var dźwięk_pracy : AudioStreamPlayer2D = $"Dźwięk_pracy"


func _ready() -> void:
	postęp_pracy = czas_pracy


func _physics_process(_delta: float) -> void:
	if liczba_procyj_pawila < maksymalna_liczba_procji_pawila and wejście_surowców.has_overlapping_bodies():
		sprawdzenie_czy_ponosić_surowce()
	
	if postęp_pracy < czas_pracy:
		postęp_pracy += 1
	else:
		if liczba_procyj_pawila:
			liczba_procyj_pawila -= 1
			postęp_pracy = 0
			działanie_po_zużyciu_procji_pawila()
		elif przepływ_energii:
			działanie_przy_braku_procyj_pawila()


func sprawdzenie_czy_ponosić_surowce() -> void:
	for surowiec in wejście_surowców.get_overlapping_bodies():
		if liczba_procyj_pawila < maksymalna_liczba_procji_pawila:
			surowiec.queue_free()
			liczba_procyj_pawila += 1
			działanie_po_ponoszeniu_procji_pawila()
		else:
			break


func działanie_po_ponoszeniu_procji_pawila() -> void:
	pass


func działanie_po_zużyciu_procji_pawila() -> void:
	pass


func działanie_przy_braku_procyj_pawila() -> void:
	dźwięk_pracy.stop()
	wyłączenie_lamp()
	Skrypt_Globalny.działanie_przy_innym_przepływie_energii_niepunktu_energii(self, false)
	przepływ_energii = 0


func działanie_przy_braku_wytrzymałości() -> void:
	Skrypt_Globalny.działanie_przy_usuwaniu_niepunktu_energii(self)


func wyłączenie() -> void:
	pass
