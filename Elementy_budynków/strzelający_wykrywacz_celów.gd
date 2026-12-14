# strzelający_wykrywacz_celów.gd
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

extends Area2D

@export var wykrywacz_jest_w_wrogu : bool = false
@export var siła_ataku : int = 0
@export var czas_ładowania_ataku : int = 0
@export var współrzędne_wyjścia_pocisków : Array[Vector2] = [Vector2.ZERO]

@onready var strzelacz : Node2D = $".."
@onready var celownik1 : RayCast2D = $Celownik1
@onready var celownik2 : RayCast2D = $Celownik2
@onready var wyjście_pocisków : Node2D = $"Wyjście_pocisków"
@onready var dźwięk_wystzału : AudioStreamPlayer2D = $"Dźwięk_wystrzału"

enum Czynności {
	SZUKANIE_POLEM,
	SZUKANIE_NIEZASŁONIONEGO_CELU,
	STRZELANIE,
}
var czynność : Czynności = Czynności.SZUKANIE_POLEM

var cele : Array[Node2D] = []
var liczba_celów : int = 0
var numer_celu : int = 0
var cel : PhysicsBody2D = null
var jest_patrzenie_na_cel : bool = false
var faza_ataku : int = 0


func _physics_process(_delta: float) -> void:
	if czynność < Czynności.STRZELANIE:
		if czynność == Czynności.SZUKANIE_POLEM:
			if has_overlapping_bodies():
				cele = get_overlapping_bodies()
				liczba_celów = cele.size()
				numer_celu = 0
				look_at(cele[0].global_position)
				
				czynność = Czynności.SZUKANIE_NIEZASŁONIONEGO_CELU
			
			elif jest_patrzenie_na_cel:
				jest_patrzenie_na_cel = false
				strzelacz.działanie_przy_braku_wrogów()
		
		else: #Czynności.SZUKANIE_NIEZASŁONIONEGO_CELU:
			if is_instance_valid(cele[numer_celu]) and \
			   is_instance_valid(celownik1.get_collider()) and is_instance_valid(celownik2.get_collider()) and \
			   celownik1.get_collider().identyfikator != -1 and celownik2.get_collider().identyfikator != -1:
				cel = cele[numer_celu]
				jest_patrzenie_na_cel = true
				strzelacz.działanie_po_wykryciu_wroga()
				czynność = Czynności.STRZELANIE
				return
			
			numer_celu += 1
			
			while numer_celu < liczba_celów:
				if is_instance_valid(cele[numer_celu]):
					look_at(cele[numer_celu].global_position)
					return
				
				numer_celu += 1
			
			if jest_patrzenie_na_cel:
				jest_patrzenie_na_cel = false
				strzelacz.działanie_przy_braku_wrogów()
			
			czynność = Czynności.SZUKANIE_POLEM
	
	else: #Czynności.STRZELANIE:
		if is_instance_valid(cel):
			strzelacz.look_at(cel.global_position)
			
			if faza_ataku == 0:
				if is_instance_valid(celownik1.get_collider()) and is_instance_valid(celownik2.get_collider()) and \
				   celownik1.get_collider().identyfikator != -1 and celownik2.get_collider().identyfikator != -1:
					look_at(cel.global_position)
					
					if strzelacz.amunicja_jest_załadowana():
						var pocisk: Sprite2D = null
						
						for indeks_współrzędnej in współrzędne_wyjścia_pocisków.size():
							wyjście_pocisków.position = współrzędne_wyjścia_pocisków[indeks_współrzędnej]
							
							if wykrywacz_jest_w_wrogu:
								pocisk = Skrypt_Globalny.pocisk_wroga_Scena.instantiate()
							elif strzelacz.identyfikator:
								pocisk = Skrypt_Globalny.pocisk_działa_Scena.instantiate()
							else:
								pocisk = Skrypt_Globalny.pocisk_gracza_Scena.instantiate()
							
							pocisk.siła_uderzenia = siła_ataku
							pocisk.global_position = wyjście_pocisków.global_position
							pocisk.rotation = strzelacz.rotation
							pocisk.kierunek_i_szybkość = (cel.global_position - global_position).normalized() * pocisk.szybkość
							Skrypt_Globalny.węzeł_pocisków.add_child(pocisk)
							
						dźwięk_wystzału.play()
						faza_ataku = czas_ładowania_ataku
						strzelacz.działanie_po_wystrzeleniu_pocisków()
				else:
					czynność = Czynności.SZUKANIE_POLEM
			else:
				faza_ataku -= 1
		else:
			czynność = Czynności.SZUKANIE_POLEM
