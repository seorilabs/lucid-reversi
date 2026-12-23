extends RefCounted
## 월식 대결의 시각 요소. 규칙이나 저장 상태를 소유하지 않는다.

const SKIN = preload("res://assets/eclipse/theme.tres")
const DISPLAY = preload("res://addons/seorilabs_game/fonts/Jua.ttf")
const Chip = preload("res://addons/seorilabs_game/ui_kit/currency_chip.tscn")
const Juice = preload("res://addons/seorilabs_game/ui_kit/juice.gd")
const NightSky = preload("res://assets/eclipse/sky.svg")
const Moon = preload("res://assets/eclipse/moon.svg")
const Duel = preload("res://assets/eclipse/duel.svg")
const Gear = preload("res://assets/eclipse/gear.svg")
const ButtonFace = preload("res://assets/eclipse/tool.svg")
const Selected = preload("res://assets/eclipse/chosen.svg")
const Gold = Color("f1cc87")
const Ivory = Color("fff3d4")
const Ink = Color("241b12")

static func make_theme(japanese_font: Font, japanese: bool) -> Theme:
	var theme := SKIN.duplicate() as Theme
	var body := SKIN.default_font.duplicate() as FontVariation
	body.set_fallbacks([japanese_font])
	theme.default_font = body
	var display: Font = japanese_font if japanese else DISPLAY
	for type in ["DisplayLabel", "TitleLabel", "PrimaryButton", "NumberLabel"]:
		theme.set_font("font", type, display)
	for type in ["Button", "CheckButton", "Label"]:
		theme.set_color("font_outline_color", type, Color(0.0, 0.0, 0.0, 0.58))
		theme.set_constant("outline_size", type, 1)
	for state in ["checked", "checked_disabled"]:
		theme.set_icon(state, "CheckButton", preload("res://assets/eclipse/on.svg"))
	for state in ["unchecked", "unchecked_disabled"]:
		theme.set_icon(state, "CheckButton", preload("res://assets/eclipse/off.svg"))
	return theme


static func art(texture: Texture2D, rect: Rect2) -> TextureRect:
	var image := TextureRect.new()
	image.mouse_filter = Control.MOUSE_FILTER_IGNORE
	image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	image.texture = texture
	image.position = rect.position
	image.size = rect.size
	return image


static func caption(text: String, rect: Rect2, pixels: int, color := Ivory) -> Label:
	var label := Label.new()
	label.text = text
	label.position = rect.position
	label.size = rect.size
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.add_theme_color_override("font_color", color)
	label.add_theme_font_size_override("font_size", pixels)
	return label


static func fit(label: Label, width: float, preferred: int) -> void:
	var parts := label.text.split("\n")
	label.add_theme_font_size_override("font_size", fitting_size(parts, width, preferred, label.get_theme_font("font")))


static func fit_button(button: Button, width: float, preferred: int, font: Font) -> void:
	button.add_theme_font_size_override("font_size", fitting_size([button.text], width, preferred, font))


static func fitting_size(parts: PackedStringArray, width: float, preferred: int, font: Font) -> int:
	var pixels := preferred
	for part in parts:
		while pixels > 14 and font.get_string_size(part, HORIZONTAL_ALIGNMENT_LEFT, -1, pixels).x > width:
			pixels -= 1
	return pixels


static func header(title: String, settings: Button, pixels: int) -> Control:
	var bar := Control.new()
	bar.custom_minimum_size = Vector2(696, 100)
	bar.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	var heading := caption(title, Rect2(104, 0, 488, 85), pixels)
	heading.name = "Heading"
	heading.clip_text = true
	heading.theme_type_variation = "DisplayLabel"
	heading.add_theme_constant_override("outline_size", 4)
	heading.add_theme_color_override("font_outline_color", Color("061719"))
	heading.add_theme_color_override("font_color", Ivory)
	bar.add_child(heading)
	settings.position = Vector2(588, 0)
	settings.custom_minimum_size = Vector2(100, 100)
	settings.size = settings.custom_minimum_size
	settings.tooltip_text = settings.text
	settings.text = ""
	settings.expand_icon = true
	settings.icon = Gear
	settings.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	settings.add_theme_constant_override("icon_max_width", 43)
	round_button(settings, false)
	bar.add_child(settings)
	settings.call_deferred("reset_size")
	return bar


static func round_button(button: Button, selected: bool) -> void:
	for state in ["normal", "hover", "pressed", "hover_pressed", "disabled"]:
		var shape := StyleBoxTexture.new()
		shape.texture = Selected if selected else ButtonFace
		shape.set_content_margin_all(0)
		if state == "disabled":
			shape.modulate_color = Color(0.62, 0.62, 0.62, 0.75)
		elif state == "pressed":
			shape.modulate_color = Color(0.80, 0.80, 0.80)
		button.add_theme_stylebox_override(state, shape)


static func scores(parent: Control, left: bool, pixels: int) -> Dictionary:
	var chip := Chip.instantiate()
	chip.show_add = false
	chip.name = "PlayerScore" if left else "OpponentScore"
	chip.add_theme_stylebox_override("panel", StyleBoxEmpty.new())
	chip.position = Vector2(26 if left else 413, 15)
	chip.size = Vector2(257, 96)
	parent.add_child(chip)
	var row: HBoxContainer = chip.get_node("Row")
	# 257px 안에 돌 92, 여백 10, 일본어 이름 70, 점수 70, 간격 5씩 세 곳을 둔다.
	row.add_theme_constant_override("separation", 5)
	var stone: TextureRect = row.get_node("Icon")
	stone.custom_minimum_size = Vector2(92, 92)
	var score: Label = row.get_node("Value")
	score.add_theme_constant_override("outline_size", 0)
	score.add_theme_font_size_override("font_size", pixels)
	score.add_theme_color_override("font_color", Ivory if left else Ink)
	score.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	score.custom_minimum_size.x = 70
	var info := caption("", Rect2(), 22, Ivory if left else Ink)
	info.add_theme_constant_override("outline_size", 0)
	info.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	# 돌의 황동 테두리는 텍스처보다 넓다. 두 글줄 모두 장식 안쪽에 남긴다.
	var inset := Control.new()
	inset.custom_minimum_size.x = 10
	inset.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_child(inset)
	row.add_child(info)
	if left:
		row.move_child(score, -1)
	else:
		row.move_child(info, 2)
		row.move_child(stone, -1)
	return {"score": score, "info": info, "stone": stone, "chip": chip}


static func tool(button: Button, texture: Texture2D, pixels: int) -> void:
	button.custom_minimum_size = Vector2(112, 144)
	button.size_flags_horizontal = Control.SIZE_SHRINK_CENTER
	button.add_theme_font_size_override("font_size", pixels)
	button.icon = texture
	button.icon_alignment = HORIZONTAL_ALIGNMENT_CENTER
	button.vertical_icon_alignment = VERTICAL_ALIGNMENT_TOP
	button.expand_icon = true
	button.add_theme_constant_override("icon_max_width", 48)
	button.add_theme_constant_override("v_separation", 21)
	button.add_theme_constant_override("outline_size", 1)
	for state in ["normal", "hover", "pressed", "hover_pressed", "disabled"]:
		var shape := StyleBoxEmpty.new()
		shape.content_margin_top = 21
		shape.content_margin_bottom = 1
		button.add_theme_stylebox_override(state, shape)
	var face := art(ButtonFace, Rect2(6, 0, 100, 100))
	face.name = "Face"
	face.show_behind_parent = true
	button.add_child(face)


static func select_tool(button: Button, active: bool) -> void:
	var face := button.get_node("Face") as TextureRect
	face.texture = Selected if active else ButtonFace
	button.add_theme_color_override("font_color", Gold if active else Ivory)


static func skin_button(button: Button, primary: bool) -> void:
	button.theme_type_variation = &"PrimaryButton" if primary else &""
	var color := Ink if primary else Ivory
	for key in ["font_color", "font_pressed_color", "font_hover_color", "font_focus_color", "font_hover_pressed_color"]:
		button.add_theme_color_override(key, color)
	button.add_theme_color_override("font_disabled_color", Color("b4b8b4"))
	button.add_theme_constant_override("outline_size", 0 if primary else 1)


static func frame() -> StyleBoxTexture:
	var box := StyleBoxTexture.new()
	box.texture = preload("res://assets/eclipse/board.svg")
	box.set_texture_margin_all(21)
	box.set_content_margin_all(0)
	return box
