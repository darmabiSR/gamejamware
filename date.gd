extends MiniJeu

var mauvaise_reponses : Array[String] = ["j'ai un amant", "je suis en mission", "non rien", "j'ai invité Pantel", "je dois y aller", "je pense que tu es sus", "je te hais !", "j'ai oublié"]
@onready var textes : Array[Label] = [$racine/choix/PanelContainer/Label, $racine/choix/PanelContainer2/Label, $racine/choix/PanelContainer3/Label, $racine/choix/PanelContainer4/Label]
@onready var curseur = $racine/Panel

var choisi = false
var pos = [false, false]
var selected = false
var pos_correct : int

func _ready() -> void:
	pos_correct = randi_range(0,3)
	textes[pos_correct].text = "je t'aime !"
	var id_mauvaise_reponse = [randi() % mauvaise_reponses.size(), randi() % mauvaise_reponses.size(), randi() % mauvaise_reponses.size()]
	while id_mauvaise_reponse[1] == id_mauvaise_reponse[0]:
		id_mauvaise_reponse[1] = randi() % mauvaise_reponses.size()
	while (id_mauvaise_reponse[2] == id_mauvaise_reponse[0]) || (id_mauvaise_reponse[2] == id_mauvaise_reponse[1]):
		id_mauvaise_reponse[2] = randi() % mauvaise_reponses.size()
	var k = 0
	var pos_reponse = 0
	while k < 4:
		if k != pos_correct:
			textes[k].text = mauvaise_reponses[id_mauvaise_reponse[pos_reponse]]
			pos_reponse += 1
		k += 1

func _process(delta: float) -> void:
	if !choisi:
		if is_action_just_pressed() && selected:
			choisi = true
			gagne = (int(pos[0]) + 2 * int(pos[1]) == pos_correct)
			
		
		if is_droite_pressed():
			pos[0] = true
			selected = true
		if is_gauche_pressed():
			pos[0] = false
			selected = true
		if is_bas_pressed():
			pos[1] = true
			selected = true
		if is_haut_pressed():
			pos[1] = false
			selected = true
			
		if selected:
			if !pos[0]:
				curseur.global_position.x = textes[0].get_parent().global_position.x
			else:
				curseur.global_position.x = textes[1].get_parent().global_position.x
			if !pos[1]:
				curseur.global_position.y = textes[0].get_parent().global_position.y
			else:
				curseur.global_position.y = textes[2].get_parent().global_position.y


func get_phrase() -> String:
	return "date"
