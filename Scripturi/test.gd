extends Node3D

@onready var poarta = $Poarta
@onready var end_zone = $EndZone

var butoane_apasate = 0

func _ready():
	end_zone.get_node("CollisionShape3D").disabled = true
	end_zone.visible = false
	
	await get_tree().process_frame
	
	var butoane = get_tree().get_nodes_in_group("buton_lvl1")
	for b in butoane:
		b.buton_apasat.connect(_on_buton_apasat)


# Checks if all required buttons in level 1 are pressed to open the gate
func _on_buton_apasat():
	butoane_apasate += 1
	if butoane_apasate >= 2:
		poarta.visible = false
		poarta.get_node("CollisionShape3D").disabled = true
		end_zone.visible = true
		end_zone.get_node("CollisionShape3D").disabled = false
