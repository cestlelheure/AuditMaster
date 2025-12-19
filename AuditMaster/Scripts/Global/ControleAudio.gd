extends HSlider

# --- CONTROLEUR DE VOLUME AUDIO ---
# Ce script permet de contrôler le volume de n'importe quel canal (Master, Musique, SFX).
# ARCHITECTURE : On a rendu ce script modulaire via un @export pour le réutiliser sur tous les sliders.

@export var audio_bus_name: String

# OPTIMISATION (CACHE D'ID) :
# On stocke l'identifiant numérique du bus audio.
# Pourquoi ? L'AudioServer est beaucoup plus rapide pour traiter un INT (ID) qu'une STRING (Nom).
var audio_bus_id

func _ready():
	# OPTIMISATION :
	# On fait la recherche du bus "by name" une seule fois au démarrage (O(n)).
	# Cela évite de refaire cette recherche coûteuse à chaque fois que le joueur bouge le slider.
	audio_bus_id = AudioServer.get_bus_index(audio_bus_name)

func _on_value_changed(new_value: float) -> void:
	# CONVERSION MATHÉMATIQUE :
	# Les sliders sont linéaires (0.0 à 1.0), mais l'oreille humaine perçoit le son de façon logarithmique.
	# On convertit donc la valeur linéaire en Décibels (dB) pour un rendu naturel.
	var db = linear_to_db(new_value)
	
	# Application du volume via l'ID mis en cache (accès rapide).
	AudioServer.set_bus_volume_db(audio_bus_id, db)
	print(new_value) # Debug pour calibrer les niveaux
