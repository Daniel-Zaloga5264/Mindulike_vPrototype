# wiertnica.gd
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

@onready var pole_wiertła : Area2D = $Pole_wiertła
@onready var dźwięk_pracy : AudioStreamPlayer2D = $"Dźwięk_pracy"

const współrzędne_pola_wiertła : Array[Vector2] = [
	Vector2(-8,-8),
	Vector2( 8,-8),
	Vector2( 8, 8),
	Vector2(-8, 8),
]

enum Czynności_wiertła {
	SPRAWDZENIE_PODŁOŻA,
	WYDOBYWANIE_SUROWCA,
	CZEKANIE,
	PRZESUNIĘCIE_POLA_WIERTŁA,
}
var czynność_wiertła : Czynności_wiertła = Czynności_wiertła.SPRAWDZENIE_PODŁOŻA

var indeks_współrzędnych_pola_wiertła : int = 3
var tryb_sprawdzienia = 1
var jest_miejsce = false
var numer_wyjscia : int = 0
var numer_pola : int = 0
var numer_położonego_surowca : int = 0
var numer_wydobywanego_surowca : int = 0
var liczba_rodzajów_surowców : int = 0


func _ready() -> void:
	if identyfikator == 12:
		ilości_surowców.append(0)
	
	liczba_rodzajów_surowców = ilości_surowców.size()


func pracowanie() -> void:
	match czynność_wiertła:
		Czynności_wiertła.SPRAWDZENIE_PODŁOŻA:
			if pole_wiertła.has_overlapping_bodies():
				numer_wydobywanego_surowca = pole_wiertła.get_overlapping_bodies()[0].get_cell_atlas_coords(pole_wiertła.global_position / 16).x
				
				if ilości_surowców[numer_wydobywanego_surowca] < maksymalna_ilość_surowców:
					if not obudowa.is_playing():
						obudowa.play()
						dźwięk_pracy.playing = true
					
					czynność_wiertła = Czynności_wiertła.WYDOBYWANIE_SUROWCA
				else:
					czynność_wiertła = Czynności_wiertła.CZEKANIE
			else:
				czynność_wiertła = Czynności_wiertła.CZEKANIE
		
		Czynności_wiertła.WYDOBYWANIE_SUROWCA:
			postęp_pracy += 1
			
			if postęp_pracy == czas_pracy:
				postęp_pracy = 0
				jest_wytwór_w_procesie = false
				ilości_surowców[numer_wydobywanego_surowca] += 1
				
				if ilości_surowców[numer_wydobywanego_surowca] == maksymalna_ilość_surowców:
					obudowa.pause()
					dźwięk_pracy.playing = false
				
				są_gotowe_wytwory = true
				czynność_wiertła = Czynności_wiertła.PRZESUNIĘCIE_POLA_WIERTŁA
		
		Czynności_wiertła.CZEKANIE:
			postęp_pracy += 1
			
			if postęp_pracy == czas_pracy:
				postęp_pracy = 0
				czynność_wiertła = Czynności_wiertła.PRZESUNIĘCIE_POLA_WIERTŁA
		
		Czynności_wiertła.PRZESUNIĘCIE_POLA_WIERTŁA:
			if  indeks_współrzędnych_pola_wiertła <= 2:
				indeks_współrzędnych_pola_wiertła += 1
			else:
				indeks_współrzędnych_pola_wiertła = 0
			
			pole_wiertła.position = współrzędne_pola_wiertła[indeks_współrzędnych_pola_wiertła]
			
			czynność_wiertła = Czynności_wiertła.SPRAWDZENIE_PODŁOŻA


func położenie_surowca() -> void:
	var surowiec: CharacterBody2D = null
	
	for indeks_surowca in liczba_rodzajów_surowców:
		if ilości_surowców[indeks_surowca] != 0:
			numer_położonego_surowca = indeks_surowca
			break
	
	if numer_położonego_surowca == 3:
		surowiec = Skrypt_Globalny.sceny_surowców_i_ich_informacje[4][0].instantiate()
	else:
		surowiec = Skrypt_Globalny.sceny_surowców_i_ich_informacje[numer_położonego_surowca][0].instantiate()
	
	surowiec.global_position = wyjście_surowców.global_position
	get_parent().get_parent().get_child(2).add_child(surowiec)
	
	ilości_surowców[numer_położonego_surowca] -= 1
	wytwór_został_położony = true
	
	if not obudowa.is_playing():
		obudowa.play()
		dźwięk_pracy.playing = true
	
	for ilość in ilości_surowców:
		if ilość != 0:
			return
	
	są_gotowe_wytwory = false


func włączenie() -> void:
	if not obudowa.is_playing() and ilości_surowców[numer_wydobywanego_surowca] < maksymalna_ilość_surowców:
		obudowa.play()
		dźwięk_pracy.playing = true
	
	set_physics_process(true)


func wyłączenie() -> void:
	obudowa.pause()
	dźwięk_pracy.playing = false
	set_physics_process(false)
