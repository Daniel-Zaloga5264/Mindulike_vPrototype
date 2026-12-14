# mindulike_vPrototype.gd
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

extends Node

@export var indeks_rozdzielczości : int = 0

const rozdzielczości : Array[Vector2i] = [
	Vector2i( 800,  600),
	
	Vector2i(1024,  576),
	Vector2i(1024,  640),
	Vector2i(1024,  768),
	
	Vector2i(1280,  720),
	Vector2i(1280,  800),
	Vector2i(1280,  960),
	Vector2i(1280, 1024),
	
	Vector2i(1600,  900),
	Vector2i(1600, 1000),
	
	Vector2i(1680, 945),
	Vector2i(1680, 1050),
	
	Vector2i(1920, 1080),
]

const minimalna_rozdzielczość := Vector2i(800, 600)

const tryb_pełnego_ekranu : DisplayServer.WindowMode = DisplayServer.WINDOW_MODE_FULLSCREEN

var inna_rozdzielczość := Vector2i.ZERO

@onready var obecna_rozdzielczość := Vector2i.ZERO

@onready var kotwica_menu : BoxContainer = $Giu/Kotwica_menu

@onready var licznik : Control = $Giu/Kotwica_licznika/Licznik
@onready var menu : Control = $Giu/Kotwica_menu/Menu/Panel
@onready var pomoc1 : Control = $Giu/Kotwica_menu/Menu/Pomoc1
@onready var pomoc2 : Control = $Giu/Kotwica_menu/Menu/Pomoc2
@onready var o_grze1 : Control = $Giu/Kotwica_menu/Menu/O_grze1
@onready var o_grze2 : Control = $Giu/Kotwica_menu/Menu/O_grze2
@onready var tryb_okna : TextureButton = $Giu/Kotwica_menu/Menu/Panel/Tryb_okna
@onready var pytanie_wyjścia_z_gry : Control = $"Giu/Kotwica_menu/Menu/Panel/Pytanie_wyjścia"

@onready var rozdzielczość_Szerokość : Label = $"Giu/Kotwica_menu/Menu/Panel/Rozdzielczość_Szerokość"
@onready var rozdzielczość_Wysokość : Label = $"Giu/Kotwica_menu/Menu/Panel/Rozdzielczość_Wysokość"

@onready var komendy : Control = $Giu/Kotwica_panelu_struktur/Budowanie_i_budynik/Komendy
@onready var mapa : Node2D = $Mapa
@onready var koła_zagięgu_punktów_energii : CanvasGroup = $"Mapa/Koła_zagięgu_punktów_energii"
@onready var koła_zagięgów_dział : CanvasGroup = $"Mapa/Koła_zagięgów_dział"

@onready var zxc : Dictionary[int, Callable] = {
	
	KEY_P: Callable(self, "_on_menu_button_up"),
	KEY_H: Callable(self, "_on_pomoc_przycisk_button_up"),
	KEY_T: Callable(self, "pokazanie_lub_ukrywanie_kół_zasięgu_punktów_energii"),
	KEY_Y: Callable(self, "pokazanie_lub_ukrywanie_kół_zasięgów_dział"),
	KEY_O: Callable(self, "pokazanie_lub_ukrywanie_przycisku_resetu_gry"),
	
	KEY_M: Callable(komendy, "_on_pokazanie_panelu_button_up"),
	KEY_N: Callable(komendy, "_on_demontowanie_button_up"),
	KEY_B: Callable(komendy, "_on_anulowanie_button_up"),
	KEY_V: Callable(komendy, "_on_wybudowanie_button_up"),
	KEY_C: Callable(komendy, "_on_obrócenie_w_prawo_button_up"),
	KEY_X: Callable(komendy, "_on_obrócenie_w_lewo_button_up"),
	
	KEY_Q: Callable(komendy, "_on_surowce_button_up"),
	KEY_W: Callable(komendy, "_on_energia_button_up"),
	KEY_A: Callable(komendy, "_on_działa_button_up"),
	KEY_S: Callable(komendy, "_on_małe_bloki_button_up"),
	KEY_Z: Callable(komendy, "_on_duże_bloki_button_up"),
	
	KEY_1: Callable(komendy, "_on_struktura_1_button_up"),
	KEY_2: Callable(komendy, "_on_struktura_2_button_up"),
	KEY_3: Callable(komendy, "_on_struktura_3_button_up"),
	KEY_4: Callable(komendy, "_on_struktura_4_button_up"),
	KEY_5: Callable(komendy, "_on_struktura_5_button_up"),
	
	KEY_SPACE: Callable(mapa, "działanie_po_wciśnięcie_spacji"),
	KEY_I:	   Callable(mapa, "_on_następna_fala_button_up"),
}


func  _ready() -> void:
	if DisplayServer.window_get_mode() == tryb_pełnego_ekranu:
		tryb_okna.visible = true
	else:
		tryb_okna.visible = false
	
	pokazanie_rozdzielczości()
	_on_wybranie_rozdzielczości_button_up()
	
	Skrypt_Globalny.mapa = $"Mapa"
	Skrypt_Globalny.węzeł_pocisków = $"Mapa/Pociski"
	Skrypt_Globalny.węzeł_dźwięków = $"Mapa/Dźwięki"
	Skrypt_Globalny.grupy_energetyczne.clear()
	Skrypt_Globalny.grupy_energetyczne[0] = {"w": 0, "z": 0}
	
	for wiertnica in $Mapa/Wiertnice.get_children():
		wiertnica.wyłączenie()
	
	for huta in $Mapa/Huty_stali.get_children():
		huta.wyłączenie()
	
	for elektrownia in $Mapa/Elektrownie.get_children():
		elektrownia.wyłączenie()
	
	for działo in $"Mapa/Działa".get_children():
		działo.wyłączenie()
		Skrypt_Globalny.stworzenie_koła_zagięgu_struktury(koła_zagięgów_dział, działo)
	
	for punkt in $"Mapa/Punkty_energii".get_children():
		punkt.process_mode = Node.PROCESS_MODE_DISABLED
	
	for punkt in $"Mapa/Punkty_energii".get_children():
		punkt.process_mode = Node.PROCESS_MODE_INHERIT
		Skrypt_Globalny.stworzenie_koła_zagięgu_struktury(koła_zagięgu_punktów_energii, punkt)
		Skrypt_Globalny.zmiany_w_grupach_energetycznych(punkt, false)
	
	if get_tree().paused:
		get_tree().set_deferred("paused", false)


func _physics_process(_delta: float) -> void:
	if DisplayServer.window_get_mode() != tryb_pełnego_ekranu and obecna_rozdzielczość != DisplayServer.window_get_size():
		zmienianie_rozdzielczości()


func zmienianie_rozdzielczości() -> void:
	inna_rozdzielczość = DisplayServer.window_get_size()
	
	DisplayServer.window_set_size(inna_rozdzielczość)
	if inna_rozdzielczość.x < minimalna_rozdzielczość.x:
		inna_rozdzielczość.x = minimalna_rozdzielczość.x
	if inna_rozdzielczość.y < minimalna_rozdzielczość.y:
		inna_rozdzielczość.y = minimalna_rozdzielczość.y
	
	obecna_rozdzielczość = inna_rozdzielczość
	kotwica_menu.position = Vector2(inna_rozdzielczość / 2) - menu.size


func pokazanie_lub_ukrywanie_kół_zasięgu_punktów_energii() -> void:
	Skrypt_Globalny.są_widoczne_koła_zagięgu_punktów_energii = !Skrypt_Globalny.są_widoczne_koła_zagięgu_punktów_energii
	koła_zagięgu_punktów_energii.visible = Skrypt_Globalny.są_widoczne_koła_zagięgu_punktów_energii


func pokazanie_lub_ukrywanie_kół_zasięgów_dział() -> void:
	Skrypt_Globalny.są_widoczne_koła_zagięgu_dział = !Skrypt_Globalny.są_widoczne_koła_zagięgu_dział
	koła_zagięgów_dział.visible = Skrypt_Globalny.są_widoczne_koła_zagięgu_dział


func pokazanie_lub_ukrywanie_przycisku_resetu_gry() -> void:
	$Giu/Kotwica_menu/Menu/Reset_gry.visible = !$Giu/Kotwica_menu/Menu/Reset_gry.visible


func _input(zdarzenie: InputEvent) -> void:
	if zdarzenie is InputEventKey and zdarzenie.is_released():
		if zxc.has(zdarzenie.keycode):
			zxc[zdarzenie.keycode].call()


func pokazanie_rozdzielczości() -> void:
	rozdzielczość_Szerokość.text = str(rozdzielczości[indeks_rozdzielczości].x)
	rozdzielczość_Wysokość.text	 = str(rozdzielczości[indeks_rozdzielczości].y)


func działanie_po_zniszczeniu_rdzenia() -> void:
	$Mapa/Gracz/Dron.queue_free()
	$Mapa.wyjście_wrogów_jest_otwarte = false
	
	var losowanie_liczb := RandomNumberGenerator.new()
	
	for wróg in $Mapa/Wrogowie.get_children():
		wróg.set_physics_process(false)
		wróg.ciało.rdzeń_działa = false
		
		if not wróg.ciało.get_child(0).jest_patrzenie_na_cel:
			wróg.ciało.szybkość_obracania_się *= (1 - (2 * losowanie_liczb.randi_range(0, 1)))
			wróg.ciało.set_physics_process(true)
	
	$Giu/Kotwica_panelu_struktur/Budowanie_i_budynik/Komendy.visible = false
	$Giu/Kotwica_panelu_struktur/Budowanie_i_budynik.wyłączenie_trybu_budowania_lub_demontowania()
	$Giu/Kotwica_panelu_struktur/Budowanie_i_budynik.process_mode = Node.PROCESS_MODE_DISABLED
	$Giu/Kotwica_menu/Menu/Reset_gry.visible = true


func _on_menu_button_up() -> void:
	if menu.visible:
		_on_ukrycie_menu_button_up()
	else:
		menu.visible = true


func _on_ukrycie_menu_button_up() -> void:
	menu.visible = false
	pytanie_wyjścia_z_gry.visible = false


func _on_pomoc_przycisk_button_up() -> void:
	if pomoc1.visible == true:
		pomoc1.visible = false
	elif pomoc2.visible == true:
		pomoc2.visible = false
	else:
		pomoc1.visible = true


func _on_o_grze_przycisk_button_up() -> void:
	if o_grze1.visible == true:
		o_grze1.visible = false
	elif o_grze2.visible == true:
		o_grze2.visible = false
	else:
		o_grze1.visible = true


func _on_dźwięk_suwak_value_changed(wartość: float) -> void:
	if wartość <= 0.001:
		AudioServer.set_bus_mute(0, true)
	else:
		AudioServer.set_bus_mute(0, false)
		AudioServer.set_bus_volume_linear(0, wartość)


func _on_pełny_ekran_button_up() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	tryb_okna.visible = true
	zmienianie_rozdzielczości()


func _on_tryb_okna_button_up() -> void:
	DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
	tryb_okna.visible = false
	zmienianie_rozdzielczości()


func _on_poprzednia_rozdzielczość_button_up() -> void:
	indeks_rozdzielczości -= 1
	
	if indeks_rozdzielczości < 0:
		indeks_rozdzielczości = rozdzielczości.size() - 1
	
	pokazanie_rozdzielczości()


func _on_wybranie_rozdzielczości_button_up() -> void:
	if DisplayServer.window_get_size() != rozdzielczości[indeks_rozdzielczości]:
		DisplayServer.window_set_size(rozdzielczości[indeks_rozdzielczości])
		zmienianie_rozdzielczości()


func _on_następna_rozdzielczość_button_up() -> void:
	indeks_rozdzielczości += 1
	
	if indeks_rozdzielczości == rozdzielczości.size():
		indeks_rozdzielczości = 0
	
	pokazanie_rozdzielczości()


func _on_wyjście_z_gry_button_up() -> void:
	pytanie_wyjścia_z_gry.visible = !pytanie_wyjścia_z_gry.visible


func _on_ukrycie_wyjścia_button_up() -> void:
	pytanie_wyjścia_z_gry.visible = false


func _on_wyjść_z_gry_button_up() -> void:
	get_tree().quit()


func _on_ukrycie_pomoc_button_up() -> void:
	pomoc1.visible = false
	pomoc2.visible = false


func _on_następna_strona_pomoc_button_up() -> void:
	pomoc1.visible = false
	pomoc2.visible = true


func _on_poprzednia_strona_pomoc_button_up() -> void:
	pomoc1.visible = true
	pomoc2.visible = false


func _on_ukrycie_o_grze_button_up() -> void:
	o_grze1.visible = false
	o_grze2.visible = false


func _on_następna_strona_o_grze_button_up() -> void:
	o_grze1.visible = false
	o_grze2.visible = true


func _on_poprzednia_strona_o_grze_button_up() -> void:
	o_grze1.visible = true
	o_grze2.visible = false


func _on_reset_gry_button_up() -> void:
	get_tree().reload_current_scene()
