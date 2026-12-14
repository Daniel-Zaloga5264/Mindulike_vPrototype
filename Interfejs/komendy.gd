# komendy.gd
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

const liczby_pokazanych_struktur_i_klucze_dla_panelu : Dictionary[int, Array] = {
	1: [4, 2],
	2: [3, 2],
	3: [2, 1],
	4: [5, 3],
	5: [5, 3],
}

const rozmiar_i_położenie_panelu_struktur : Dictionary[int, Array] = {
	1: [Vector2(88,  48), Vector2(-88, -176)],
	2: [Vector2(88,  88), Vector2(-88, -216)],
	3: [Vector2(88, 128), Vector2(-88, -256)],
}

const ikony_struktur : Dictionary[int, Array] = {
	1: [
		preload("res://Interfejs/Panel/Ikony_struktur/Surowce/wiertnica_miedziana_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Surowce/wiertnica_żelazna_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Surowce/taśmociąg_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Surowce/huta_stali_ikona.png"),
		null,
	],
	2: [
		preload("res://Interfejs/Panel/Ikony_struktur/Energia/punkt_energii_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Energia/elektrownia_węglowa_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Energia/elektrownia_atomowa_ikona.png"),
		null,
		null,
	],
	3: [
		preload("res://Interfejs/Panel/Ikony_struktur/Działa/działo_miedziane_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Działa/działo_żelazne_ikona.png"),
		null,
		null,
		null,
	],
	4: [
		preload("res://Interfejs/Panel/Ikony_struktur/Bloki/blok_węgla_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Bloki/blok_miedzi_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Bloki/blok_żelaza_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Bloki/blok_stali_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Bloki/blok_uranu_ikona.png"),
	],
	5: [
		preload("res://Interfejs/Panel/Ikony_struktur/Bloki/duży_blok_węgla_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Bloki/duży_blok_miedzi_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Bloki/duży_blok_żelaza_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Bloki/duży_blok_stali_ikona.png"),
		preload("res://Interfejs/Panel/Ikony_struktur/Bloki/duży_blok_uranu_ikona.png"),
	],
}

const demontowanie_czerwone_Obraz : CompressedTexture2D = preload("res://Interfejs/Panel/Przyciski_panelu/demontowanie_czerwone.png")
const demontowanie_Obraz : CompressedTexture2D = preload("res://Interfejs/Panel/Przyciski_panelu/demontowanie.png")

var numer_przycisku : int = 6
var jest_włączony_tryb_demontowania : bool = false
var liczba_pokazanych_struktur : int = 0

@onready var budowanie_i_budynik : Control = $".."
@onready var demontowanie : TextureButton = $Demontowanie
@onready var anulowanie : TextureButton = $Anulowanie
@onready var wybudowanie : TextureButton = $Wybudowanie
@onready var obrócenie_w_prawo : TextureButton = $"Obrócenie_w_prawo"
@onready var obrócenie_w_lewo : TextureButton = $"Obrócenie_w_lewo"
@onready var panel_grup_struktur : Control = $Panel_grup_struktur
@onready var cena_w_surowcach2 : Control = $Cena_w_surowcach2
@onready var cena_w_surowcach : Control = $Cena_w_surowcach
@onready var panel_struktur : Control = $Panel_struktur
@onready var informacje_struktury : Control = $Informacje_struktury

@onready var przyciski_struktur : Array[TextureButton] = [
	$Panel_struktur/Struktura_1,
	$Panel_struktur/Struktura_2,
	$Panel_struktur/Struktura_3,
	$Panel_struktur/Struktura_4,
	$Panel_struktur/Struktura_5,
]


func pokazanie_grupy_struktur(numer_grupy_struktur: int) -> void:
	var indeks_przycisku_struktury: int = 0
	var klucz_wartość_dla_panelu_struktur: int = 0
	
	if not panel_grup_struktur.visible:
		numer_przycisku = 6
		panel_grup_struktur.visible = true
	
	if numer_przycisku != numer_grupy_struktur:
		panel_struktur.visible = true
		numer_przycisku = numer_grupy_struktur
	else:
		panel_struktur.visible = false
		numer_przycisku = 6
		return
	
	liczba_pokazanych_struktur		  = liczby_pokazanych_struktur_i_klucze_dla_panelu[numer_grupy_struktur][0]
	klucz_wartość_dla_panelu_struktur = liczby_pokazanych_struktur_i_klucze_dla_panelu[numer_grupy_struktur][1]
	
	panel_struktur.size	   = rozmiar_i_położenie_panelu_struktur[klucz_wartość_dla_panelu_struktur][0]
	panel_struktur.position = rozmiar_i_położenie_panelu_struktur[klucz_wartość_dla_panelu_struktur][1]
	
	panel_struktur.get_child(0).size = panel_struktur.size
	
	for ikona in ikony_struktur[numer_przycisku]:
		if ikona != null:
			przyciski_struktur[indeks_przycisku_struktury].texture_normal = ikona
			przyciski_struktur[indeks_przycisku_struktury].visible = true
		else:
			przyciski_struktur[indeks_przycisku_struktury].visible = false
		
		indeks_przycisku_struktury += 1


func wybranie_identyfikatora_struktury_i_pokazanie_wymaganych_surowców(numer_przycisku_struktury: int) -> void:
	if budowanie_i_budynik.identyfikator_struktury == -1:
		budowanie_i_budynik.ukrycie_ilość_surowców_struktury()
	
	if numer_przycisku_struktury <= liczba_pokazanych_struktur:
		var identyfikator_struktury: int = 0
		
		if numer_przycisku != 6:
			identyfikator_struktury = 10 * numer_przycisku + numer_przycisku_struktury
			budowanie_i_budynik.wybieranie_typu_struktur_do_wybudowania_albo_trybu_demontowania(identyfikator_struktury)


func _on_pokazanie_panelu_button_up() -> void:
	if not panel_grup_struktur.visible:
		panel_grup_struktur.visible = true
		
		if jest_włączony_tryb_demontowania:
			jest_włączony_tryb_demontowania = false
			demontowanie.texture_normal = demontowanie_Obraz
			budowanie_i_budynik.identyfikator_struktury = budowanie_i_budynik.identyfikator_struktury
	else:
		_on_ukrywanie_panelu_button_up()


func _on_demontowanie_button_up() -> void:
	if jest_włączony_tryb_demontowania == false:
		_on_ukrywanie_panelu_button_up()
		budowanie_i_budynik.wyłączenie_trybu_budowania_lub_demontowania()
		budowanie_i_budynik.wybieranie_typu_struktur_do_wybudowania_albo_trybu_demontowania(-1)
		budowanie_i_budynik.jest_pokazywany_interfejs_struktury = false
		jest_włączony_tryb_demontowania = true
		demontowanie.texture_normal = demontowanie_czerwone_Obraz
		informacje_struktury.visible = false
		budowanie_i_budynik.pokazanie_ilość_surowców_rdzenia()
	else:
		budowanie_i_budynik.wyłączenie_trybu_budowania_lub_demontowania()
		jest_włączony_tryb_demontowania = false
		demontowanie.texture_normal = demontowanie_Obraz
		budowanie_i_budynik.ukrycie_ilość_surowców_struktury()
		
		if budowanie_i_budynik.jest_pokazywany_interfejs_struktury:
			budowanie_i_budynik.pokazanie_informacj_struktury()


func _on_ukrywanie_panelu_button_up() -> void:
	liczba_pokazanych_struktur = 0
	panel_struktur.visible = false
	panel_grup_struktur.visible = false


func _on_ukrywanie_panelu_grup_struktur_pressed() -> void:
	liczba_pokazanych_struktur = 0
	panel_struktur.visible = false
	panel_grup_struktur.visible = false


func _on_anulowanie_button_up() -> void:
	if anulowanie.visible:
		budowanie_i_budynik.wyłączenie_trybu_budowania_lub_demontowania()


func _on_wybudowanie_button_up() -> void:
	if wybudowanie.visible and budowanie_i_budynik.można_wybudować_strukturę == true and not budowanie_i_budynik.drzewo_sceny.paused:
		budowanie_i_budynik.wybudowanie()


func _on_obrócenie_w_prawo_button_up() -> void:
	if obrócenie_w_prawo.visible:
		budowanie_i_budynik.obrócenie_taśmociągu_w_prawo()


func _on_obrócenie_w_lewo_button_up() -> void:
	if obrócenie_w_lewo.visible:
		budowanie_i_budynik.obrócenie_taśmociągu_w_lewo()


func _on_surowce_button_up() -> void:
	pokazanie_grupy_struktur(1)


func _on_energia_button_up() -> void:
	pokazanie_grupy_struktur(2)


func _on_działa_button_up() -> void:
	pokazanie_grupy_struktur(3)


func _on_małe_bloki_button_up() -> void:
	pokazanie_grupy_struktur(4)


func _on_duże_bloki_button_up() -> void:
	pokazanie_grupy_struktur(5)


func _on_struktura_1_button_up() -> void:
	wybranie_identyfikatora_struktury_i_pokazanie_wymaganych_surowców(1)


func _on_struktura_2_button_up() -> void:
	wybranie_identyfikatora_struktury_i_pokazanie_wymaganych_surowców(2)


func _on_struktura_3_button_up() -> void:
	wybranie_identyfikatora_struktury_i_pokazanie_wymaganych_surowców(3)


func _on_struktura_4_button_up() -> void:
	wybranie_identyfikatora_struktury_i_pokazanie_wymaganych_surowców(4)


func _on_struktura_5_button_up() -> void:
	wybranie_identyfikatora_struktury_i_pokazanie_wymaganych_surowców(5)
