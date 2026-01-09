extends Control
var orchestration_node
var text = ""
var settings
const text_string_generator = preload("res://scenes/text_string_generator.gd")

func _ready() -> void:
	orchestration_node = self.get_parent().get_parent()
	update_text(true,512)

func update_text(shuffle = false, limit = 0):
	text = ""
	var tsg = text_string_generator.new()
	var array_of_strings = tsg.generate_text_string(limit)
	if shuffle:
		array_of_strings.shuffle()
	if limit > 0:
		array_of_strings = array_of_strings.slice(0,limit)
	var separator = "\n"
	text = separator.join(array_of_strings)
	$text_box.text = text

func _on_copy_pressed() -> void:
	DisplayServer.clipboard_set(text)

func _on_load_settings_pressed(settings_id=0) -> void:
	print('to do - load some settings')
	match settings_id:
		0:
			settings = {
				"link":            "https://www.shakker.ai/modelinfo/0f204323a06f40e18f8ffc5b1813df5a",
				"checkpoint":      "WAI_NSFW-illustrious_NSFW-illustrious-SDXL_v15.safetensors",
				"clip_skip":       "2",
				"sampling_method": "Euler a",
				"schedule_type":   "Automatic",
				"sampling_steps":  "10",
				"upscaler":        "RealESRGAN_x4plus_anime_6B",
				"hires_steps":     "30",
				"denoising_strength": "0.59",
				"upscale_by": "1.5",
				"hires_cfg_scale": "6",
			}
		1:
			settings = {
				"link":            "",
				"checkpoint":      "WAI_NSFW-illustrious_NSFW-illustrious-SDXL_16.safetensors",
				"clip_skip":       "2",
				"sampling_method": "Euler a",
				"schedule_type":   "Automatic",
				"sampling_steps":  "30",
				"upscaler":        "RealESRGAN_x4plus_anime_6B",
				"hires_steps":     "20",
				"denoising_strength": "0.4",
				"upscale_by": "1.18",
				"hires_cfg_scale": "6",
				"width": "1664",
				"height": "1024",
			}
		2:
			settings = {
				"link":            "",
				"checkpoint":      "WAI_NSFW-illustrious_NSFW-illustrious-SDXL_16.safetensors",
				"clip_skip":       "2",
				"sampling_method": "Euler a",
				"schedule_type":   "Automatic",
				"sampling_steps":  "30",
				"upscaler":        "RealESRGAN_x4plus_anime_6B",
				"hires_steps":     "20",
				"denoising_strength": "0.4",
				"upscale_by": "1.25",
				"hires_cfg_scale": "6",
				"width": "1536",
				"height": "1024",
			}
		_: print("¯\\_(ツ)_/¯")
	print(settings)
