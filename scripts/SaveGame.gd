extends Resource

var selected_character = ""
const SAVE_GAME_PATH: String = "user://save_game.tres"

func write_savegame() -> void:
    ResourceSaver.save(self, SAVE_GAME_PATH)

static func _load_savegame() -> Resource:
    if ResourceLoader.exists(SAVE_GAME_PATH):   
        return load(SAVE_GAME_PATH)
    return null 