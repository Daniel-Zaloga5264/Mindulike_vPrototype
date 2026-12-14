# huta_stali_lub_wiertnica.gd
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

extends "res://Elementy_budynków/struktura_z_przepływem_energii_i_czasem_pracy.gd"

@export var maksymalna_ilość_surowców : int = 0

var ilości_surowców : Array[int] = [0, 0, 0]
var kierunek_tasmociągu : float = 0

@onready var wyjście_surowców : Node2D = $"Wyjście_surowców"
@onready var pole_tasmociągów : Area2D = $"Wyjście_surowców/Pole_tasmociągów"
@onready var pole_surowców : Area2D = $"Wyjście_surowców/Pole_surowców"

const współrzędne_wyjścia_surowców : Array[Vector2] = [
	Vector2( -8, -24),
	Vector2(  8, -24),
	Vector2( 24,  -8),
	Vector2( 24,   8),
	Vector2(  8,  24),
	Vector2( -8,  24),
	Vector2(-24,   8),
	Vector2(-24,  -8),
]

enum Czynności {
	CZEKANIE_NA_WYTWÓR,
	SZUKANIE_WOLNEGO_TASMOCIĄGU_I_POŁOŻENIE_SUROWCA,
	PRZESUNIĘCIE_WYJŚCIA_SUROWCÓW,
}
var czynność : Czynności = Czynności.CZEKANIE_NA_WYTWÓR

var indeks_współrzędnych_wyjścia_surowców : int = 0
var jest_wytwór_w_procesie : bool = false
var są_gotowe_wytwory : bool = false
var wytwór_został_położony : bool = false


func _physics_process(_delta: float) -> void:
	pracowanie()
	
	match czynność:
		Czynności.CZEKANIE_NA_WYTWÓR:
			if są_gotowe_wytwory:
				czynność = Czynności.SZUKANIE_WOLNEGO_TASMOCIĄGU_I_POŁOŻENIE_SUROWCA
		
		Czynności.SZUKANIE_WOLNEGO_TASMOCIĄGU_I_POŁOŻENIE_SUROWCA:
			if pole_tasmociągów.has_overlapping_areas() and jest_właściwy_kierunek_tasmociągu() and not pole_surowców.has_overlapping_bodies():
				położenie_surowca()
			
			czynność = Czynności.PRZESUNIĘCIE_WYJŚCIA_SUROWCÓW
		
		Czynności.PRZESUNIĘCIE_WYJŚCIA_SUROWCÓW:
			if  indeks_współrzędnych_wyjścia_surowców < 7:
				indeks_współrzędnych_wyjścia_surowców += 1
			else:
				indeks_współrzędnych_wyjścia_surowców = 0
			
			wyjście_surowców.position = współrzędne_wyjścia_surowców[indeks_współrzędnych_wyjścia_surowców]
			
			if wytwór_został_położony:
				wytwór_został_położony = false
				czynność = Czynności.CZEKANIE_NA_WYTWÓR
			else:
				czynność = Czynności.SZUKANIE_WOLNEGO_TASMOCIĄGU_I_POŁOŻENIE_SUROWCA


func pracowanie() -> void:
	pass


func jest_właściwy_kierunek_tasmociągu() -> bool:
	kierunek_tasmociągu = pole_tasmociągów.get_overlapping_areas()[0].global_rotation_degrees
	
	if	 indeks_współrzędnych_wyjścia_surowców <= 1:
		if kierunek_tasmociągu > -179.0:
			return true
	elif indeks_współrzędnych_wyjścia_surowców <= 3:
		if kierunek_tasmociągu != -90.0:
			return true
	elif indeks_współrzędnych_wyjścia_surowców <= 5:
		if kierunek_tasmociągu !=	0.0:
			return true
	else:#indeks_współrzędnych_wyjścia_surowców <= 7:
		if kierunek_tasmociągu !=  90.0:
			return true
	
	return false


func położenie_surowca() -> void:
	pass


func działanie_przy_braku_wytrzymałości() -> void:
	Skrypt_Globalny.działanie_przy_usuwaniu_niepunktu_energii(self)
