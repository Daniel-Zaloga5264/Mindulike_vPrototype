# kamera.gd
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

extends Camera2D

@export var szybkość: float = 20.0

const dłogość_mapy	 : float = 800.0
const szerokość_mapy : float = 800.0

var można_poruszać_kamerę_myszką : bool = false

var minimalne_przybliżenie := Vector2(1, 1)
var maksymalne_przybliżenie := Vector2(4, 4)
var szybko_przybliżenia := Vector2(0.2, 0.2)
var obecne_przybliżenie := zoom


func _physics_process(_delta: float) -> void:
	zoom = lerp(zoom, obecne_przybliżenie, 0.2)
	AudioServer.set_bus_volume_db(1, (maksymalne_przybliżenie.x - zoom.x) * -12)
	position -= Input.get_vector("ui_right", "ui_left", "ui_down", "ui_up") * (szybkość / zoom.x)
	trzymanie_położenia_w_granicach_mapy()


func _input(zdarzenie: InputEvent) -> void:
	if zdarzenie is InputEventMouseButton:
		if zdarzenie.button_index == MOUSE_BUTTON_LEFT:
			można_poruszać_kamerę_myszką = zdarzenie.is_pressed()
			
			if można_poruszać_kamerę_myszką and get_viewport().gui_get_hovered_control():
				można_poruszać_kamerę_myszką = false
		
		if zdarzenie.button_index == MOUSE_BUTTON_WHEEL_UP:
			if obecne_przybliżenie > minimalne_przybliżenie:
				obecne_przybliżenie -= szybko_przybliżenia
		
		elif zdarzenie.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			if obecne_przybliżenie < maksymalne_przybliżenie:
				obecne_przybliżenie += szybko_przybliżenia
	
	elif zdarzenie is InputEventMouseMotion and można_poruszać_kamerę_myszką:
		position -= zdarzenie.screen_relative / zoom
		trzymanie_położenia_w_granicach_mapy()


func trzymanie_położenia_w_granicach_mapy() -> void:
	if position.x < 0.0:
		position.x = 0.0
	
	elif position.x > dłogość_mapy:
		position.x = dłogość_mapy
	
	if position.y < 0.0:
		position.y = 0.0
	
	elif position.y > szerokość_mapy:
		position.y = szerokość_mapy
