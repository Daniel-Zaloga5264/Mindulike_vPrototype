# mapa.gd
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

@onready var teren : Node2D = $Teren
@onready var wyjście_wrogów : Area2D = $"Teren/Wyjście_wrogów"
@onready var rdzeń : StaticBody2D = $"Elektrownie/Rdzeń"

@onready var licznik_czasu : Timer = $"../Giu/Kotwica_licznika/Licznik/Licznik_czasu"
@onready var start : TextureButton = $"../Giu/Kotwica_licznika/Licznik/Start"
@onready var pauza : TextureButton = $"../Giu/Kotwica_licznika/Licznik/Pauza"
@onready var liczba_czekających_wrogów_Metka : Label = $"../Giu/Kotwica_licznika/Licznik/Liczba_czekających_wrogów"
@onready var czas_Metka : Label = $"../Giu/Kotwica_licznika/Licznik/Czas"
@onready var fala_Metka : Label = $"../Giu/Kotwica_licznika/Licznik/Fala"
@onready var liczba_fal_Metka : Label = $"../Giu/Kotwica_licznika/Licznik/Liczba_fal"

var astar := AStarGrid2D.new()

var fale_i_liczba_wrogow : Array[int] = [1, 3, 5]

var wyjście_wrogów_jest_otwarte : bool = true
var czas : int = 0
var liczba_fal : int = 0
var fala : int = 0
var liczba_czekających_wrogów : int = 0
var można_przywołać_super_wroga : bool = false

var położenie_rdzenia := Vector2.ZERO

var wielki_atak = false

var ścieżka : PackedVector2Array = []

func _ready() -> void:
	var piasek: TileMapLayer = $Teren/Piasek
	var skały: TileMapLayer = $"Teren/Skały"
	
	astar.region = piasek.get_used_rect()
	astar.cell_size = piasek.tile_set.tile_size
	astar.diagonal_mode = AStarGrid2D.DIAGONAL_MODE_NEVER
	astar.update()
	
	for współrzędne_kafelka in skały.get_used_cells():
		astar.set_point_solid(współrzędne_kafelka)
	
	położenie_rdzenia = $"Elektrownie/Rdzeń".global_position
	
	var współrzędne_kafelków = astar.get_id_path(piasek.local_to_map(piasek.to_local(wyjście_wrogów.position)), piasek.local_to_map(piasek.to_local(położenie_rdzenia)))
	
	for współrzędne_kafelka in współrzędne_kafelków:
		ścieżka.append(piasek.to_global(piasek.map_to_local(współrzędne_kafelka)))
	
	czas = 15
	czas_Metka.text = str(czas)
	liczba_fal = fale_i_liczba_wrogow.size()
	fala = 0
	fala_Metka.text = str(fala)
	liczba_fal_Metka.text = str(liczba_fal)


func _physics_process(_delta: float) -> void:
	if wyjście_wrogów_jest_otwarte and !wyjście_wrogów.has_overlapping_bodies():
		if wielki_atak:
			wyjście_wrogów.przywołanie_wroga()
		elif liczba_czekających_wrogów:
			liczba_czekających_wrogów -= 1
			wyjście_wrogów.przywołanie_wroga()
			liczba_czekających_wrogów_Metka.text = str(liczba_czekających_wrogów)
		elif można_przywołać_super_wroga:
			wyjście_wrogów.przywołanie_super_wroga()
			wielki_atak = true


func przywołanie_kolejnej_fali_wrogów() -> void:
	if fala <= liczba_fal:
		if fala < liczba_fal:
			czas = 15
			czas_Metka.text = str(czas)
			liczba_czekających_wrogów += fale_i_liczba_wrogow[fala]
			liczba_czekających_wrogów_Metka.text = str(liczba_czekających_wrogów)
			fala += 1
			fala_Metka.text = str(fala)
			licznik_czasu.start()
		else:
			liczba_czekających_wrogów = 0
			czas_Metka.text = "-"
			liczba_czekających_wrogów_Metka.text = "-"
			fala_Metka.text = "-"
			liczba_fal_Metka.text = "-"
			można_przywołać_super_wroga = true
			licznik_czasu.stop()


func _on_licznik_czasu_timeout() -> void:
	czas -= 1
	czas_Metka.text = str(czas)
	
	if czas == 0:
		przywołanie_kolejnej_fali_wrogów()


func działanie_po_wciśnięcie_spacji() -> void:
	if pauza.visible:
		_on_pauza_button_up()
	else:
		_on_start_button_up()


func _on_start_button_up() -> void:
	get_tree().set_deferred("paused", false)
	pauza.visible = true


func _on_pauza_button_up() -> void:
	get_tree().set_deferred("paused", true)
	pauza.visible = false


func _on_następna_fala_button_up() -> void:
	przywołanie_kolejnej_fali_wrogów()
