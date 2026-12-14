# Skrypt_globalny.gd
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

extends Node2D

const sceny_surowców_i_ich_informacje : Dictionary[int, Array] = {
	0: [preload("res://Surowce/Węgiel.tscn"), preload("res://Surowce/węgiel.png")],
	1: [preload("res://Surowce/Miedź.tscn"),  preload("res://Surowce/miedź.png")],
	2: [preload("res://Surowce/Żelazo.tscn"), preload("res://Surowce/żelazo.png")],
	3: [preload("res://Surowce/Stal.tscn"),   preload("res://Surowce/stal.png")],
	4: [preload("res://Surowce/Uran.tscn"),   preload("res://Surowce/uran.png")],
}

const sceny_struktur_i_ich_informacje : Dictionary[int, Array] = {
	 0: [null, 0, 0, [], null, ""],
	 1: [null, 6, 3, [], null, "Core"],
	
	11: [preload("res://Budynki/Wiertnica_miedziana.tscn"), 3, 2, [1, 8, 2, 6], preload("res://Interfejs/Dudzki/wiertnica_miedziana.png"), "Drill coppery"],
	12: [preload("res://Budynki/Wiertnica_żelazna.tscn"),	3, 2, [2,12, 3, 8], preload("res://Interfejs/Dudzki/wiertnica_żelazna.png"),   "Drill irony"],
	13: [preload("res://Taśmociąg/Taśmociąg.tscn"),			1, 1, [1, 2		 ], preload("res://Interfejs/Dudzki/taśmociąg.png"),		   "Conveyor belty"],
	14: [preload("res://Budynki/Huta_stali.tscn"),			4, 2, [1,10, 2,20], preload("res://Interfejs/Dudzki/huta_stali.png"),		   "Smeltery of steel"],
	
	21: [preload("res://Budynki/Energia/Punkt_energii.tscn"),		5, 1, [1, 1, 2, 2], preload("res://Interfejs/Dudzki/punkt_energii.png"),	   "Point of energy"],
	22: [preload("res://Budynki/Energia/Elektrownia_węglowa.tscn"),	6, 1, [1,10, 2,15], preload("res://Interfejs/Dudzki/elektrownia_węglowa.png"), "Generatory coaly"],
	23: [preload("res://Budynki/Energia/Elektrownia_atomowa.tscn"),	6, 3, [1,30, 3,40], preload("res://Interfejs/Dudzki/elektrownia_atomowa.png"), "Generatory atomical"],
	
	31: [preload("res://Drony_i_działa/Działo_miedziane.tscn"),	7, 1, [1,25, 2,15], preload("res://Interfejs/Dudzki/działo_miedziane.png"), "Cannon coppery"],
	32: [preload("res://Drony_i_działa/Działo_żelazne.tscn"),	7, 2, [2,75, 3,50], preload("res://Interfejs/Dudzki/działo_żelazne.png"),	"Cannon irony"],
	
	41: [preload("res://Bloki/Blok_węgla.tscn"),  8, 1, [0, 4], preload("res://Interfejs/Dudzki/Bloki/blok_węgla.png"),  "Block of coal"],
	42: [preload("res://Bloki/Blok_miedzi.tscn"), 8, 1, [1, 4], preload("res://Interfejs/Dudzki/Bloki/blok_miedzi.png"), "Block of copper"],
	43: [preload("res://Bloki/Blok_żelaza.tscn"), 8, 1, [2, 4], preload("res://Interfejs/Dudzki/Bloki/blok_żelaza.png"), "Block of iron"],
	44: [preload("res://Bloki/Blok_stali.tscn"),  8, 1, [3, 4], preload("res://Interfejs/Dudzki/Bloki/blok_stali.png"),  "Block of steel"],
	45: [preload("res://Bloki/Blok_uranu.tscn"),  8, 1, [4, 4], preload("res://Interfejs/Dudzki/Bloki/blok_uranu.png"),  "Block of uranium"],
	
	51: [preload("res://Bloki/Duży_blok_węgla.tscn"),  8, 2, [0, 16], preload("res://Interfejs/Dudzki/Bloki/duży_blok_węgla.png"),  "Big block of coal"],
	52: [preload("res://Bloki/Duży_blok_miedzi.tscn"), 8, 2, [1, 16], preload("res://Interfejs/Dudzki/Bloki/duży_blok_miedzi.png"), "Big block of copper"],
	53: [preload("res://Bloki/Duży_blok_żelaza.tscn"), 8, 2, [2, 16], preload("res://Interfejs/Dudzki/Bloki/duży_blok_żelaza.png"), "Big block of iron"],
	54: [preload("res://Bloki/Duży_blok_stali.tscn"),  8, 2, [3, 16], preload("res://Interfejs/Dudzki/Bloki/duży_blok_stali.png"),  "Big block of steel"],
	55: [preload("res://Bloki/Duży_blok_uranu.tscn"),  8, 2, [4, 16], preload("res://Interfejs/Dudzki/Bloki/duży_blok_uranu.png"),  "Big block of uranium"],
}

const koło_zagięgu_punktu_energii_Scena		= preload("res://Elementy_budynków/Koło_zagięgu_punktu_energii.tscn")
const koło_zagięgu_działa_miedzianego_Scena	= preload("res://Drony_i_działa/Koło_zagięgu_działa_miedzianego.tscn")
const koło_zagięgu_działa_żelaznego_Scena	= preload("res://Drony_i_działa/Koło_zagięgu_działa_żelaznego.tscn")

const pocisk_wroga_Scena  = preload("res://Pociski/Pocisk_wroga.tscn")
const pocisk_działa_Scena = preload("res://Pociski/Pocisk_działa.tscn")
const pocisk_gracza_Scena = preload("res://Pociski/Pocisk_gracza.tscn")

const dźwięk_uderzenia_Scena = preload("res://Dźwięki/Dźwięk_uderzenia.tscn")
const dźwięk_wybudowania_Scena = preload("res://Dźwięki/Dźwięk_wybudowania.tscn")
const dźwięk_demontowania_Scena = preload("res://Dźwięki/Dźwięk_demontowania.tscn")

const promień_koła : float = 64.0

enum Role_energetyczne {
	WYTWARZACZ = 1,
	PRZESYŁACZ = 2,
	ZUŻYWACZ = 3,
}

var grupy_energetyczne : Dictionary = {}
var mapa : Node2D = null
var węzeł_pocisków : Node2D = null
var węzeł_dźwięków : Node2D = null

var pole_punktów_energii := PhysicsShapeQueryParameters2D.new()
var pole_niepunktów_energii := PhysicsShapeQueryParameters2D.new()
var pole_usuwania_surowców := PhysicsShapeQueryParameters2D.new()
var numer_grupy_energetycznej : int = 0
var bufor_punktów_energii: Array[StaticBody2D] = []

var rozłączone_niepunkty_energii : Array[StaticBody2D] = []
var cele_ataków : Array[CollisionObject2D] = []
var siły_ataków : Array[int] = []
var są_cele_ataków_usunięcia : bool = false

var są_widoczne_koła_zagięgu_punktów_energii : bool = false
var są_widoczne_koła_zagięgu_dział : bool = false


func _ready() -> void:
	pole_punktów_energii.collision_mask = 16
	pole_punktów_energii.shape = CircleShape2D.new()
	pole_punktów_energii.shape.radius = promień_koła
	
	pole_niepunktów_energii.collision_mask = 32
	pole_niepunktów_energii.shape = CircleShape2D.new()
	pole_niepunktów_energii.shape.radius = promień_koła
	
	pole_usuwania_surowców.collision_mask = 1024
	pole_usuwania_surowców.shape = RectangleShape2D.new()
	pole_usuwania_surowców.shape.size = Vector2(12.0, 16.0)


func _physics_process(_delta: float) -> void:
	if są_cele_ataków_usunięcia:
		call_deferred("usuwanie_celów_ataków")


func stworzenie_dźwięku(dźwięk_Scena: PackedScene, położenie_dla_dźwięku: Vector2) -> void:
	var dźwięk : AudioStreamPlayer2D = dźwięk_Scena.instantiate()
	
	Skrypt_Globalny.węzeł_dźwięków.add_child(dźwięk)
	dźwięk.position = położenie_dla_dźwięku


func stworzenie_koła_zagięgu_struktury(węzeł_kół: CanvasGroup, struktura: StaticBody2D) -> void:
	var koło: Sprite2D = null
	
	if   struktura.identyfikator == 21:
		koło = koło_zagięgu_punktu_energii_Scena.instantiate()
	elif struktura.identyfikator == 31:
		koło = koło_zagięgu_działa_miedzianego_Scena.instantiate()
	else:
		koło = koło_zagięgu_działa_żelaznego_Scena.instantiate()
	
	węzeł_kół.add_child(koło)
	koło.position = struktura.position
	struktura.koło_zasięgu = koło


func szukanie_punktu_energii_i_dołączenie_do_jego_niepunktu_energii(niepunkt_energii: StaticBody2D) -> void:
	pole_punktów_energii.transform = niepunkt_energii.transform
	
	var punkty_energii: Array[Dictionary] = get_world_2d().direct_space_state.intersect_shape(pole_punktów_energii)
	
	if punkty_energii.is_empty():
		niepunkt_energii.wyłączenie()
	else:
		niepunkt_energii.numer_grupy_energetycznej = get_world_2d().direct_space_state.intersect_shape(pole_punktów_energii)[0]["collider"].numer_grupy_energetycznej
		
		if niepunkt_energii.rola_energetyczna == Role_energetyczne.WYTWARZACZ:
			grupy_energetyczne[niepunkt_energii.numer_grupy_energetycznej][1].append(niepunkt_energii)
		else:
			grupy_energetyczne[niepunkt_energii.numer_grupy_energetycznej][3].append(niepunkt_energii)
		
		działanie_przy_innym_przepływie_energii_niepunktu_energii(niepunkt_energii, true)


func działanie_przy_innym_przepływie_energii_niepunktu_energii(niepunkt_energii: StaticBody2D, jest_większy_przepływ: bool) -> void:
	if niepunkt_energii.numer_grupy_energetycznej:
		numer_grupy_energetycznej = niepunkt_energii.numer_grupy_energetycznej
		
		if jest_większy_przepływ:
			sprawdzenie_przepływu_energii_oraz_włączenie_lub_wyłączenie_zużywaczy_energii(true,   niepunkt_energii.przepływ_energii,  niepunkt_energii.rola_energetyczna)
		else:
			sprawdzenie_przepływu_energii_oraz_włączenie_lub_wyłączenie_zużywaczy_energii(true, -(niepunkt_energii.przepływ_energii), niepunkt_energii.rola_energetyczna)


func działanie_przy_różnicy_przepływóch_energii_elektrowni_atomowej(elektrownia: StaticBody2D) -> void:
	if elektrownia.numer_grupy_energetycznej:
		numer_grupy_energetycznej = elektrownia.numer_grupy_energetycznej
		
		sprawdzenie_przepływu_energii_oraz_włączenie_lub_wyłączenie_zużywaczy_energii(true, elektrownia.nowy_przepływ_energii - elektrownia.przepływ_energii,  elektrownia.rola_energetyczna)


func zmiana_w_grupie_energetycznej_niepunktu_energii(niepunkt_energii: StaticBody2D) -> void:
	pole_punktów_energii.transform = niepunkt_energii.transform
	
	var punkty_energii: Array[Dictionary] = get_world_2d().direct_space_state.intersect_shape(pole_punktów_energii)
	var odległość: float = INF
		
	if punkty_energii != []:
		for punkt in punkty_energii:
			if odległość > niepunkt_energii.position.distance_squared_to(punkt.position):
				odległość = niepunkt_energii.position.distance_squared_to(punkt.position)
				numer_grupy_energetycznej = punkt.numer_grupy_energetycznej
		
		niepunkt_energii.numer_grupy_energetycznej = numer_grupy_energetycznej
		grupy_energetyczne[numer_grupy_energetycznej][niepunkt_energii.rola_energetyczna].append(niepunkt_energii)
		
		if niepunkt_energii.rola_energetyczna == Role_energetyczne.ZUŻYWACZ:
			sprawdzenie_przepływu_energii_oraz_włączenie_lub_wyłączenie_zużywaczy_energii(true, -(niepunkt_energii.przepływ_energii), niepunkt_energii.rola_energetyczna)


func zmiany_w_grupach_energetycznych(punkt_energii: StaticBody2D, są_rozłączone_punkty_energii: bool) -> void:
	var punkty_energii: Array[StaticBody2D] = []
	var niepunkty_energii: Array[StaticBody2D] = []
	var jest_nowy_niepunkt : bool = false
	
	pole_punktów_energii.transform = punkt_energii.transform
	pole_niepunktów_energii.transform = punkt_energii.transform
	
	punkt_energii.process_mode = Node.PROCESS_MODE_DISABLED
	
	for dane_punktu in get_world_2d().direct_space_state.intersect_shape(pole_punktów_energii):
		punkty_energii.append(dane_punktu["collider"])
	
	punkt_energii.process_mode = Node.PROCESS_MODE_INHERIT
	
	for dane_struktury in get_world_2d().direct_space_state.intersect_shape(pole_niepunktów_energii):
		niepunkty_energii.append(dane_struktury["collider"])
	
	if są_rozłączone_punkty_energii:
		if punkt_energii.numer_grupy_energetycznej == 0:
			szukanie_pierwszego_wolnego_numeru_grupy_energetycznej_i_utworzenie_grupy()
			punkt_energii.numer_grupy_energetycznej = numer_grupy_energetycznej
		
		for punkt in punkty_energii:
			if punkt.numer_grupy_energetycznej == 0:
				punkt.numer_grupy_energetycznej = numer_grupy_energetycznej
				bufor_punktów_energii.append(punkt)
	else:
		if punkty_energii.is_empty():
			szukanie_pierwszego_wolnego_numeru_grupy_energetycznej_i_utworzenie_grupy()
		else:
			var numery_grup_energetycznych_punktów_energii: Array[int] = []
			
			for punkt in punkty_energii:
				if not numery_grup_energetycznych_punktów_energii.has(punkt.numer_grupy_energetycznej):
					numery_grup_energetycznych_punktów_energii.append(punkt.numer_grupy_energetycznej)
			
			numery_grup_energetycznych_punktów_energii.sort()
			numer_grupy_energetycznej = numery_grup_energetycznych_punktów_energii.pop_front()
			
			if (not grupy_energetyczne[numer_grupy_energetycznej][1].is_empty()) or (not grupy_energetyczne[numer_grupy_energetycznej][3].is_empty()):
				for numer in numery_grup_energetycznych_punktów_energii:
					if (not grupy_energetyczne[numer][1].is_empty()) or (not grupy_energetyczne[numer][3].is_empty()):
						jest_nowy_niepunkt = true
			
			for numer in numery_grup_energetycznych_punktów_energii:
				for elektrownia in grupy_energetyczne[numer][1]:
					elektrownia.numer_grupy_energetycznej = numer_grupy_energetycznej
					grupy_energetyczne[numer_grupy_energetycznej]["w"] += elektrownia.przepływ_energii
				
				for _punkt_energii in grupy_energetyczne[numer][2]:
					_punkt_energii.numer_grupy_energetycznej = numer_grupy_energetycznej
				
				for zużywacz_energii in grupy_energetyczne[numer][3]:
					zużywacz_energii.numer_grupy_energetycznej = numer_grupy_energetycznej
					grupy_energetyczne[numer_grupy_energetycznej]["z"] += zużywacz_energii.przepływ_energii
				
				grupy_energetyczne[numer_grupy_energetycznej][1].append_array(grupy_energetyczne[numer][1])
				grupy_energetyczne[numer_grupy_energetycznej][2].append_array(grupy_energetyczne[numer][2])
				grupy_energetyczne[numer_grupy_energetycznej][3].append_array(grupy_energetyczne[numer][3])
				
				grupy_energetyczne.erase(numer)
	
		punkt_energii.numer_grupy_energetycznej = numer_grupy_energetycznej
	
	grupy_energetyczne[numer_grupy_energetycznej][2].append(punkt_energii)
	
	for niepunkt in niepunkty_energii:
		if niepunkt.numer_grupy_energetycznej == 0:
			jest_nowy_niepunkt = true
			niepunkt.numer_grupy_energetycznej = numer_grupy_energetycznej
			grupy_energetyczne[numer_grupy_energetycznej][niepunkt.rola_energetyczna].append(niepunkt)
	
	if jest_nowy_niepunkt:
		sprawdzenie_przepływu_energii_oraz_włączenie_lub_wyłączenie_zużywaczy_energii(false)
	elif grupy_energetyczne[numer_grupy_energetycznej]["w"] >= grupy_energetyczne[numer_grupy_energetycznej]["z"] and grupy_energetyczne[numer_grupy_energetycznej]["w"] > 0:
		for _punkt_energii in grupy_energetyczne[numer_grupy_energetycznej][2]:
			_punkt_energii.włączenie_lamp()


func szukanie_pierwszego_wolnego_numeru_grupy_energetycznej_i_utworzenie_grupy() -> void:
	numer_grupy_energetycznej = 1
	
	while true:
		if not grupy_energetyczne.has(numer_grupy_energetycznej):
			break
		
		numer_grupy_energetycznej += 1
		
	grupy_energetyczne[numer_grupy_energetycznej] = {}
	grupy_energetyczne[numer_grupy_energetycznej][1] = []
	grupy_energetyczne[numer_grupy_energetycznej][2] = []
	grupy_energetyczne[numer_grupy_energetycznej][3] = []
	grupy_energetyczne[numer_grupy_energetycznej]["w"] = 0
	grupy_energetyczne[numer_grupy_energetycznej]["z"] = 0


func działanie_przy_usuwaniu_punktu_energii(_punkt_energii: StaticBody2D) -> void:
	numer_grupy_energetycznej = _punkt_energii.numer_grupy_energetycznej
	grupy_energetyczne[numer_grupy_energetycznej][2].erase(_punkt_energii)
	
	for elektrownia in grupy_energetyczne[numer_grupy_energetycznej][1]:
		elektrownia.numer_grupy_energetycznej = 0
		rozłączone_niepunkty_energii.append(elektrownia)
	
	for punkt_energii in grupy_energetyczne[numer_grupy_energetycznej][2]:
		punkt_energii.numer_grupy_energetycznej = 0
	
	for zużywacz_energii in grupy_energetyczne[numer_grupy_energetycznej][3]:
		zużywacz_energii.numer_grupy_energetycznej = 0
		rozłączone_niepunkty_energii.append(zużywacz_energii)
	
	var punkty_energii: Array = grupy_energetyczne[numer_grupy_energetycznej][2]
	
	grupy_energetyczne.erase(numer_grupy_energetycznej)
	
	while not punkty_energii.is_empty():
		if bufor_punktów_energii.is_empty():
			bufor_punktów_energii = [punkty_energii[0]]
		
		for punkt in bufor_punktów_energii:
			zmiany_w_grupach_energetycznych(punkt, true)
			punkty_energii.erase(punkt)
		
		sprawdzenie_przepływu_energii_oraz_włączenie_lub_wyłączenie_zużywaczy_energii(false)
		bufor_punktów_energii.clear()
	
	for niepunkt_energii in rozłączone_niepunkty_energii:
		if niepunkt_energii.numer_grupy_energetycznej == 0:
			szukanie_punktu_energii_i_dołączenie_do_jego_niepunktu_energii(niepunkt_energii)
	
	rozłączone_niepunkty_energii.clear()


func działanie_przy_usuwaniu_niepunktu_energii(niepunkt_energii: StaticBody2D) -> void:
	numer_grupy_energetycznej = niepunkt_energii.numer_grupy_energetycznej
	
	if numer_grupy_energetycznej:
		grupy_energetyczne[numer_grupy_energetycznej][niepunkt_energii.rola_energetyczna].erase(niepunkt_energii)
		
		sprawdzenie_przepływu_energii_oraz_włączenie_lub_wyłączenie_zużywaczy_energii(true, -niepunkt_energii.przepływ_energii, niepunkt_energii.rola_energetyczna)


func sprawdzenie_przepływu_energii_oraz_włączenie_lub_wyłączenie_zużywaczy_energii(jest_zmiana_ilości_energii_u_tylko_jednej_struktury: bool, przepływ_energii_struktury: int = 0, rola_energetyczna_struktury: = Role_energetyczne.PRZESYŁACZ) -> void:
	var wskaźnik_wytwarzania_energii: int = 0
	var wskaźnik_zużycia_energii: int = 0
	var bramka_warunków: int = 0
	
	if jest_zmiana_ilości_energii_u_tylko_jednej_struktury:
		if rola_energetyczna_struktury == Role_energetyczne.WYTWARZACZ:
			wskaźnik_wytwarzania_energii = przepływ_energii_struktury + grupy_energetyczne[numer_grupy_energetycznej]["w"]
			bramka_warunków = 2
		else:
			wskaźnik_zużycia_energii = przepływ_energii_struktury + grupy_energetyczne[numer_grupy_energetycznej]["z"]
			bramka_warunków = 1
	else:
		for wytwarzacz_energii in grupy_energetyczne[numer_grupy_energetycznej][1]:
			wskaźnik_wytwarzania_energii += wytwarzacz_energii.przepływ_energii
		
		for zużywacz_energii in grupy_energetyczne[numer_grupy_energetycznej][3]:
			wskaźnik_zużycia_energii += zużywacz_energii.przepływ_energii
		
		bramka_warunków = 3
	
	if bramka_warunków > 1:
		grupy_energetyczne[numer_grupy_energetycznej]["w"] = wskaźnik_wytwarzania_energii
	if bramka_warunków - 2:
		grupy_energetyczne[numer_grupy_energetycznej]["z"] = wskaźnik_zużycia_energii
	
	if grupy_energetyczne[numer_grupy_energetycznej]["w"] >= grupy_energetyczne[numer_grupy_energetycznej]["z"] and grupy_energetyczne[numer_grupy_energetycznej]["w"] > 0:
		for zużywacz_energii in grupy_energetyczne[numer_grupy_energetycznej][3]:
			zużywacz_energii.włączenie()
		
		for punkt_energii in grupy_energetyczne[numer_grupy_energetycznej][2]:
			punkt_energii.włączenie_lamp()
	else:
		for zużywacz_energii in grupy_energetyczne[numer_grupy_energetycznej][3]:
			zużywacz_energii.wyłączenie()
		
		for punkt_energii in grupy_energetyczne[numer_grupy_energetycznej][2]:
			punkt_energii.wyłączenie_lamp()


func atakowanie_celu(cel: Node2D, siła_ataku: int) -> void:
	if cel.identyfikator >= 0:
		cel.ilość_wytrzymałości -= siła_ataku
		
		if cel.ilość_wytrzymałości <= 0:
			if cel.identyfikator > 0:
				dodanie_celu_ataków_usunięcia(cel)
			else:
				cel.działanie_przy_braku_wytrzymałości()


func dodanie_celu_ataków_usunięcia(cel: Node2D) -> void:
	if not cele_ataków.has(cel):
		cele_ataków.append(cel)
		są_cele_ataków_usunięcia = true


func usuwanie_celów_ataków() -> void:
	for cel in cele_ataków:
		cel.process_mode = Node.PROCESS_MODE_DISABLED
		cel.działanie_przy_braku_wytrzymałości()
		cel.queue_free()
	
	cele_ataków.clear()
	są_cele_ataków_usunięcia = false
