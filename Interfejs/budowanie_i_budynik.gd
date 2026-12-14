# budowanie_i_budynik.gd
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

extends Control

const klucze_ikon_surowców_struktur_pokazania : Dictionary[int, Array] = {
	 1: [0, 1, 2, 3, 4],
	11: [0, 1, 2,-1,-1],
	12: [0, 1, 2, 4,-1],
	14: [0, 2, 3,-1,-1],
	22: [0,-1,-1,-1,-1],
	23: [4,-1,-1,-1,-1],
	31: [1,-1,-1,-1,-1],
	32: [3,-1,-1,-1,-1],
}

const zasięg_drona : float = 96.0
const identyfikatory_struktur_2_na_2 : Array[int] = [11, 12, 14, 32, 51, 52, 53, 54, 55]

const ikona_demontowania_Obraz : CompressedTexture2D = preload("res://Interfejs/ikona_demontowania.png")

var położenie_kursora := Vector2i.ZERO
var przesunięcie_obrazka := Vector2i.ZERO

var struktura : StaticBody2D = null

var indeks_wymaganego_surowca2 : int = 0
var liczba_wymagalnych_surowców2 : int = 0
var liczba_surowców2 : int = 0
var indeks_wymaganego_surowca : int = 0
var liczba_wymagalnych_surowców : int = 0
var liczba_surowców : int = 0

var identyfikator_struktury : int = 0
var można_wybudować_strukturę : bool = false
var można_zdemontować_strukturę : bool = false
var jest_pokazywany_interfejs_struktury : bool = false

var są_pokazane_informacje_struktury : bool = false
var odświeżać_informacje_struktury : bool = false
var indeks_ilości_surowca : int = 0

var obrót_tasmociągu : int = 0

@onready var mapa : Node2D = $"../../../Mapa"
@onready var teren : Node2D = $"../../../Mapa/Teren"
@onready var rdzeń : StaticBody2D = $"../../../Mapa/Elektrownie/Rdzeń"
@onready var dron : CharacterBody2D = $"../../../Mapa/Gracz/Dron"
@onready var koła_zagięgu_punktów_energii : CanvasGroup = $"../../../Mapa/Koła_zagięgu_punktów_energii"
@onready var koła_zagięgów_dział : CanvasGroup = $"../../../Mapa/Koła_zagięgów_dział"
@onready var koło_zasięgu : Sprite2D = $"../../../Pole_zasięgu"
@onready var pole_struktur : Area2D = $"../../../Pole_struktur"
@onready var kształt_pola_struktur : CollisionShape2D = $"../../../Pole_struktur/CollisionShape2D"
@onready var duch_struktury_albo_ikona_demontowania : Area2D = $"../../../Duch_struktury_albo_ikona_demontowania"
@onready var pole_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania : CollisionShape2D = $"../../../Duch_struktury_albo_ikona_demontowania/CollisionShape2D"
@onready var obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania : Sprite2D = $"../../../Duch_struktury_albo_ikona_demontowania/CollisionShape2D/Sprite2D"

@onready var komendy : Control = $Komendy
@onready var anulowanie : TextureButton = $Komendy/Anulowanie
@onready var wybudowanie_Przycisk : TextureButton = $Komendy/Wybudowanie
@onready var obrócenie_w_prawo : TextureButton = $"Komendy/Obrócenie_w_prawo"
@onready var obrócenie_w_lewo : TextureButton = $"Komendy/Obrócenie_w_lewo"

@onready var cena_w_surowcach2 : Control = $Komendy/Cena_w_surowcach2
@onready var cws_ikona2 : TextureRect = $Komendy/Cena_w_surowcach2/Ikona
@onready var ilość2 : Label = $Komendy/Cena_w_surowcach2/Ilość
@onready var cena2 : Label = $Komendy/Cena_w_surowcach2/Cena
@onready var cena_w_surowcach : Control = $Komendy/Cena_w_surowcach
@onready var cws_ikona : TextureRect = $Komendy/Cena_w_surowcach/Ikona
@onready var ilość : Label = $Komendy/Cena_w_surowcach/Ilość
@onready var cena : Label = $Komendy/Cena_w_surowcach/Cena

@onready var informacje_struktury : Control = $Komendy/Informacje_struktury
@onready var nazwa : Label = $Komendy/Informacje_struktury/Nazwa
@onready var numer_grupy_energetycznej : Label = $Komendy/Informacje_struktury/Numer_grupy_energetycznej
@onready var ilość_energii : Label = $"Komendy/Informacje_struktury/Ilość_energii"
@onready var maksymalna_ilość_energii : Label = $"Komendy/Informacje_struktury/Maksymalna_ilość_energii"
@onready var ilość_wytrzymałości : Label = $"Komendy/Informacje_struktury/Ilość_wytrzymałości"
@onready var maksymalna_ilość_wytrzymałości : Label = $"Komendy/Informacje_struktury/Maksymalna_wytrzymałość"

@onready var ilość_surowca_1 : Label = $"Komendy/Ilość_surowców1/Ilość"
@onready var ilość_surowca_2 : Label = $"Komendy/Ilość_surowców2/Ilość"
@onready var ilość_surowca_3 : Label = $"Komendy/Ilość_surowców3/Ilość"
@onready var ilość_surowca_4 : Label = $"Komendy/Ilość_surowców4/Ilość"
@onready var ilość_surowca_5 : Label = $"Komendy/Ilość_surowców5/Ilość"

@onready var ilości_surowców : Array[Control] = [
	$"Komendy/Ilość_surowców1",
	$"Komendy/Ilość_surowców2",
	$"Komendy/Ilość_surowców3",
	$"Komendy/Ilość_surowców4",
	$"Komendy/Ilość_surowców5",
]

@onready var drzewo_sceny : SceneTree = get_tree()

func _physics_process(_delta: float) -> void:
	położenie_kursora = teren.get_global_mouse_position()
	pole_struktur.position = położenie_kursora - ((położenie_kursora - przesunięcie_obrazka) % 16)
	duch_struktury_albo_ikona_demontowania.position = pole_struktur.position
	koło_zasięgu.position = obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.global_position
	
	if identyfikator_struktury != -1:
		if jest_pokazywany_interfejs_struktury:
			if not pole_struktur.has_overlapping_bodies():
				informacje_struktury.visible = false
				jest_pokazywany_interfejs_struktury = false
				ukrycie_ilość_surowców_struktury()
				
				if identyfikator_struktury == -1:
					pokazanie_ilość_surowców_rdzenia()
			
			elif struktura == pole_struktur.get_overlapping_bodies()[0]:
				if odświeżać_informacje_struktury:
					odświeżanie_informacj_struktury()
				
				ilość_wytrzymałości.text = str(struktura.ilość_wytrzymałości)
			else:
				pokazanie_informacj_struktury()
		else:
			if identyfikator_struktury <= 0 && pole_struktur.get_overlapping_bodies():
				pokazanie_informacj_struktury()
	
	if identyfikator_struktury > 0:
		ilość.text = str(rdzeń.ilości_surowców[indeks_wymaganego_surowca])
		
		if indeks_wymaganego_surowca2 != -1:
			ilość2.text = str(rdzeń.ilości_surowców[indeks_wymaganego_surowca2])
		
		if można_wybudować_strukturę:
			if obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.global_position.distance_to(dron.global_position) > zasięg_drona or duch_struktury_albo_ikona_demontowania.has_overlapping_bodies():
				obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.material.set_shader_parameter("ikona", 2)
				można_wybudować_strukturę = false
		
		elif obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.global_position.distance_to(dron.global_position) <= zasięg_drona and not duch_struktury_albo_ikona_demontowania.has_overlapping_bodies():
			obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.material.set_shader_parameter("ikona", 1)
			można_wybudować_strukturę = true
	
	elif identyfikator_struktury == -1:
		odświeżanie_ilość_surowców_rdzenia()
		
		if można_zdemontować_strukturę:
			if obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.global_position.distance_to(dron.global_position) > zasięg_drona:
				obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.material.set_shader_parameter("ikona", 1)
				można_zdemontować_strukturę = false
		
		elif obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.global_position.distance_to(dron.global_position) <= zasięg_drona:
			obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.material.set_shader_parameter("ikona", 0)
			można_zdemontować_strukturę = true


func _input(zdarzenie: InputEvent) -> void:
	if not drzewo_sceny.paused and zdarzenie is InputEventMouseButton:
		if zdarzenie.button_index == MOUSE_BUTTON_LEFT and zdarzenie.pressed:
			if identyfikator_struktury > 0 and można_wybudować_strukturę:
				wybudowanie()
			elif identyfikator_struktury == -1 and można_zdemontować_strukturę:
				zdemontowanie()
		
		elif zdarzenie.button_index == MOUSE_BUTTON_RIGHT and identyfikator_struktury != 0:
			if identyfikator_struktury == -1:
				komendy._on_demontowanie_button_up()
			else:
				wyłączenie_trybu_budowania_lub_demontowania()


func pokazanie_informacj_struktury() -> void:
	informacje_struktury.visible = true
	jest_pokazywany_interfejs_struktury = true
	struktura = pole_struktur.get_overlapping_bodies()[0]
	
	ilość_wytrzymałości.text = str(struktura.ilość_wytrzymałości)
	maksymalna_ilość_wytrzymałości.text = str(struktura.maksymalna_ilość_wytrzymałości)
	nazwa.text = Skrypt_Globalny.sceny_struktur_i_ich_informacje[struktura.identyfikator][5]
	
	if struktura.identyfikator >= 41 or struktura.identyfikator == 13:
		numer_grupy_energetycznej.text = "Lack"
		ilość_energii.text = "0"
		maksymalna_ilość_energii.text = "0"
		ukrycie_ilość_surowców_struktury()
		odświeżać_informacje_struktury = false
	else:
		odświeżanie_informacj_struktury()
		odświeżać_informacje_struktury = true
		
		if not klucze_ikon_surowców_struktur_pokazania.has(struktura.identyfikator):
			ukrycie_ilość_surowców_struktury()
		else:
			if not są_pokazane_informacje_struktury:
				indeks_ilości_surowca = 0
				
				for klucz in klucze_ikon_surowców_struktur_pokazania[struktura.identyfikator]:
					if klucz >= 0:
						ilości_surowców[indeks_ilości_surowca].get_child(1).texture = Skrypt_Globalny.sceny_surowców_i_ich_informacje[klucz][1]
						ilości_surowców[indeks_ilości_surowca].visible = true
					else:
						ilości_surowców[indeks_ilości_surowca].visible = false
					
					indeks_ilości_surowca += 1


func ukrycie_ilość_surowców_struktury() -> void:
	for _ilość in ilości_surowców:
		_ilość.visible = false


func odświeżanie_informacj_struktury() -> void:
	numer_grupy_energetycznej.text = str(struktura.numer_grupy_energetycznej)
	
	if struktura.rola_energetyczna != Skrypt_Globalny.Role_energetyczne.ZUŻYWACZ:
		ilość_energii.text = str(Skrypt_Globalny.grupy_energetyczne[struktura.numer_grupy_energetycznej]["w"])
		
		if struktura.rola_energetyczna == Skrypt_Globalny.Role_energetyczne.PRZESYŁACZ:
			maksymalna_ilość_energii.text = str(Skrypt_Globalny.grupy_energetyczne[struktura.numer_grupy_energetycznej]["z"])
		else:
			maksymalna_ilość_energii.text = str(struktura.przepływ_energii)
	else:
		if Skrypt_Globalny.grupy_energetyczne[struktura.numer_grupy_energetycznej]["z"]:
			ilość_energii.text = str(int(float(struktura.przepływ_energii) / Skrypt_Globalny.grupy_energetyczne[struktura.numer_grupy_energetycznej]["z"] * Skrypt_Globalny.grupy_energetyczne[struktura.numer_grupy_energetycznej]["w"]))
		else:
			ilość_energii.text = "0"
		
		maksymalna_ilość_energii.text = str(struktura.przepływ_energii)
	
	if struktura.identyfikator == 1:
		ilość_surowca_1.text = str(struktura.ilości_surowców[0])
		ilość_surowca_2.text = str(struktura.ilości_surowców[1])
		ilość_surowca_3.text = str(struktura.ilości_surowców[2])
		ilość_surowca_4.text = str(struktura.ilości_surowców[3])
		ilość_surowca_5.text = str(struktura.ilości_surowców[4])
	
	elif struktura.identyfikator == 11:
		ilość_surowca_1.text = str(struktura.ilości_surowców[0])
		ilość_surowca_2.text = str(struktura.ilości_surowców[1])
		ilość_surowca_3.text = str(struktura.ilości_surowców[2])
	
	elif struktura.identyfikator == 12:
		ilość_surowca_1.text = str(struktura.ilości_surowców[0])
		ilość_surowca_2.text = str(struktura.ilości_surowców[1])
		ilość_surowca_3.text = str(struktura.ilości_surowców[2])
		ilość_surowca_4.text = str(struktura.ilości_surowców[3])
	
	elif struktura.identyfikator == 14:
		ilość_surowca_1.text = str(struktura.ilości_surowców[0])
		ilość_surowca_2.text = str(struktura.ilości_surowców[1])
		ilość_surowca_3.text = str(struktura.ilości_surowców[2])
	
	elif struktura.identyfikator == 22 or struktura.identyfikator == 23:
		ilość_surowca_1.text = str(struktura.liczba_procyj_pawila)
	
	elif struktura.identyfikator == 31 or struktura.identyfikator == 32:
		ilość_surowca_1.text = str(struktura.głowa.ilość_amunicji)


func pokazanie_ilość_surowców_rdzenia() -> void:
	for indeks_ilości in 5:
		ilości_surowców[indeks_ilości].get_child(1).texture = Skrypt_Globalny.sceny_surowców_i_ich_informacje[indeks_ilości][1]
		ilości_surowców[indeks_ilości].visible = true
	
	odświeżanie_ilość_surowców_rdzenia()


func odświeżanie_ilość_surowców_rdzenia() -> void:	
	ilość_surowca_1.text = str(rdzeń.ilości_surowców[0])
	ilość_surowca_2.text = str(rdzeń.ilości_surowców[1])
	ilość_surowca_3.text = str(rdzeń.ilości_surowców[2])
	ilość_surowca_4.text = str(rdzeń.ilości_surowców[3])
	ilość_surowca_5.text = str(rdzeń.ilości_surowców[4])


func obrócenie_taśmociągu_w_prawo() -> void:
	obrót_tasmociągu = obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.rotation_degrees
	
	match obrót_tasmociągu:
		0:
			obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.rotation_degrees = 90
		90:
			obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.rotation_degrees = 180
		180:
			obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.rotation_degrees = 270
		270:
			obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.rotation_degrees = 0


func obrócenie_taśmociągu_w_lewo() -> void:
	obrót_tasmociągu = obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.rotation_degrees
	
	match obrót_tasmociągu:
		0:
			obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.rotation_degrees = 270
		90:
			obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.rotation_degrees = 0
		180:
			obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.rotation_degrees = 90
		270:
			obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.rotation_degrees = 180


func wybieranie_typu_struktur_do_wybudowania_albo_trybu_demontowania(_identyfikator_struktury: int) -> void:
	if identyfikator_struktury == _identyfikator_struktury:
		wyłączenie_trybu_budowania_lub_demontowania()
	else:
		identyfikator_struktury = _identyfikator_struktury
		pokazanie_lub_ukrytanie_kola_zasięgu_struktury()
		
		if identyfikator_struktury == -1:
			przesunięcie_obrazka = Vector2(0, 0)
			pole_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.shape.extents = Vector2(7, 7)
			obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.texture = ikona_demontowania_Obraz
			return
		
		anulowanie.visible = true
		wybudowanie_Przycisk.visible = true
		cena_w_surowcach.visible = true
		obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.rotation_degrees = 0
		
		if identyfikator_struktury == 13:
			obrócenie_w_prawo.visible = true
			obrócenie_w_lewo.visible = true
		else:
			obrócenie_w_prawo.visible = false
			obrócenie_w_lewo.visible = false
		
		if identyfikator_struktury in identyfikatory_struktur_2_na_2:
			przesunięcie_obrazka = Vector2(8, 8)
			pole_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.shape.extents = Vector2(15, 15)
		else:
			przesunięcie_obrazka = Vector2(0, 0)
			
			if identyfikator_struktury == 23:
				pole_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.shape.extents = Vector2(23, 23)
			else:
				pole_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.shape.extents = Vector2(7, 7)
		
		cena_w_surowcach.visible = false
		cena_w_surowcach2.visible = false
		
		obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.texture = Skrypt_Globalny.sceny_struktur_i_ich_informacje[identyfikator_struktury][4]
		indeks_wymaganego_surowca = Skrypt_Globalny.sceny_struktur_i_ich_informacje[identyfikator_struktury][3][0]
		
		cena_w_surowcach.get_child(1).texture = Skrypt_Globalny.sceny_surowców_i_ich_informacje[Skrypt_Globalny.sceny_struktur_i_ich_informacje[identyfikator_struktury][3][0]][1]
		cena_w_surowcach.get_child(4).text = str(Skrypt_Globalny.sceny_struktur_i_ich_informacje[identyfikator_struktury][3][1])
		cena_w_surowcach.visible = true
		liczba_surowców  = rdzeń.ilości_surowców[indeks_wymaganego_surowca]
		
		if 2 < Skrypt_Globalny.sceny_struktur_i_ich_informacje[identyfikator_struktury][3].size():
			indeks_wymaganego_surowca2 = Skrypt_Globalny.sceny_struktur_i_ich_informacje[identyfikator_struktury][3][2]
			
			cena_w_surowcach2.get_child(1).texture = Skrypt_Globalny.sceny_surowców_i_ich_informacje[Skrypt_Globalny.sceny_struktur_i_ich_informacje[identyfikator_struktury][3][2]][1]
			cena_w_surowcach2.get_child(4).text = str(Skrypt_Globalny.sceny_struktur_i_ich_informacje[identyfikator_struktury][3][3])
			cena_w_surowcach2.visible = true
			liczba_surowców2 = rdzeń.ilości_surowców[indeks_wymaganego_surowca2]
		else:
			indeks_wymaganego_surowca2 = -1
			cena_w_surowcach2.visible = false
		
		if identyfikator_struktury != 0:
			ilość.text  = str(liczba_surowców)
			
			if indeks_wymaganego_surowca2 != -1:
				ilość2.text = str(liczba_surowców2)


func wyłączenie_trybu_budowania_lub_demontowania() -> void:
	obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.texture = null
	identyfikator_struktury = 0
	anulowanie.visible = false
	wybudowanie_Przycisk.visible = false
	obrócenie_w_prawo.visible = false
	obrócenie_w_lewo.visible = false
	koło_zasięgu.texture =  null
	cena_w_surowcach2.visible = false
	cena_w_surowcach.visible = false


func pokazanie_lub_ukrytanie_kola_zasięgu_struktury() -> void:
	match identyfikator_struktury:
		21:
			koło_zasięgu.texture = load("res://Elementy_budynków/p_e_128.png")
			return
		31:
			koło_zasięgu.texture = load("res://Drony_i_działa/d_m_176.png")
			return
		32:
			koło_zasięgu.texture = load("res://Drony_i_działa/d_m_352.png")
			return
	
	koło_zasięgu.texture = null


func wybudowanie() -> void:
	if not pole_struktur.has_overlapping_bodies() and pole_struktur.get_overlapping_bodies().is_empty():
		var _struktura: StaticBody2D = null
		var indeks_węzła_struktur: int = 0
		
		var indeksy_i_ilości_wymagalnych_surowców: Array = Skrypt_Globalny.sceny_struktur_i_ich_informacje[identyfikator_struktury][3]
		
		for f in range(0, indeksy_i_ilości_wymagalnych_surowców.size(), 2):
			if rdzeń.ilości_surowców[indeksy_i_ilości_wymagalnych_surowców[f]] < indeksy_i_ilości_wymagalnych_surowców[f + 1]:
				return
		
		for f in range(0, indeksy_i_ilości_wymagalnych_surowców.size(), 2):
			rdzeń.ilości_surowców[indeksy_i_ilości_wymagalnych_surowców[f]] -= indeksy_i_ilości_wymagalnych_surowców[f + 1]
		
		rdzeń.sprawdzenie_czy_ponosić_surowce()
		
		_struktura = Skrypt_Globalny.sceny_struktur_i_ich_informacje[identyfikator_struktury][0].instantiate()
		indeks_węzła_struktur = Skrypt_Globalny.sceny_struktur_i_ich_informacje[identyfikator_struktury][1]
		
		_struktura.global_position = obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.global_position
		
		mapa.get_child(indeks_węzła_struktur).add_child(_struktura)
		
		if identyfikator_struktury == 13:
			_struktura.rotation_degrees = obrazek_ducha_struktury_albo_ikony_demontowania_albo_ikony_demontowania.rotation_degrees
		
		elif identyfikator_struktury == 21:
			Skrypt_Globalny.stworzenie_koła_zagięgu_struktury(koła_zagięgu_punktów_energii, _struktura)
			Skrypt_Globalny.zmiany_w_grupach_energetycznych(_struktura, false)
		
		elif identyfikator_struktury < 41:
			if identyfikator_struktury in [31, 32]:
				Skrypt_Globalny.stworzenie_koła_zagięgu_struktury(koła_zagięgów_dział, _struktura)
			
			Skrypt_Globalny.szukanie_punktu_energii_i_dołączenie_do_jego_niepunktu_energii(_struktura)
		
		Skrypt_Globalny.stworzenie_dźwięku(Skrypt_Globalny.dźwięk_wybudowania_Scena, kształt_pola_struktur.global_position)


func zdemontowanie() -> void:
	if pole_struktur.has_overlapping_bodies():
		struktura = null
		
		for _struktura in pole_struktur.get_overlapping_bodies():
			struktura = _struktura
			break
		
		if struktura == null:
			return
		
		var indeksy_i_ilości_wymagalnych_surowców: Array = Skrypt_Globalny.sceny_struktur_i_ich_informacje[struktura.identyfikator][3]
		
		if struktura.identyfikator != 1:
			for f in range(0, indeksy_i_ilości_wymagalnych_surowców.size(), 2):
				rdzeń.ilości_surowców[indeksy_i_ilości_wymagalnych_surowców[f]] += indeksy_i_ilości_wymagalnych_surowców[f + 1]
				
				if rdzeń.ilości_surowców[indeksy_i_ilości_wymagalnych_surowców[f]] > rdzeń.maksymalna_ilość_surowców:
					rdzeń.ilości_surowców[indeksy_i_ilości_wymagalnych_surowców[f]] = rdzeń.maksymalna_ilość_surowców
			
			Skrypt_Globalny.atakowanie_celu(struktura, 99999)
		
		struktura = null
		Skrypt_Globalny.stworzenie_dźwięku(Skrypt_Globalny.dźwięk_demontowania_Scena, kształt_pola_struktur.global_position)
