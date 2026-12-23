extends Node

const ReversiEngine = preload("res://scripts/reversi_engine.gd")
const MainScene = preload("res://scenes/main.tscn")


class MusicSink:
	extends RefCounted
	var playing := false
	func play() -> void:
		playing = true
	func stop() -> void:
		playing = false


func _arg(key: String, fallback: String) -> String:
	for argument in OS.get_cmdline_user_args():
		if argument.begins_with(key + "="):
			return argument.trim_prefix(key + "=")
	return fallback


func _ready() -> void:
	call_deferred("_capture")


func _capture() -> void:
	var suffix := str(OS.get_process_id())
	var main = MainScene.instantiate()
	main._prefs_path = "user://prefs_ui_capture_%s.json" % suffix
	main._save_path = "user://save_ui_capture_%s.json" % suffix
	main.bgm_player = MusicSink.new()
	var canvas := SubViewport.new()
	var target := _arg("--size", "720x1280").split("x")
	canvas.size = Vector2i(int(target[0]), int(target[1]))
	canvas.size_2d_override = Vector2i(main.expanded_canvas_size(canvas.size).round())
	canvas.size_2d_override_stretch = true
	canvas.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	add_child(canvas)
	canvas.add_child(main)
	await get_tree().process_frame

	var fixture := ReversiEngine.create_new_game(
		ReversiEngine.BLACK,
		"MEDIUM",
		ReversiEngine.DEFAULT_BOARD_SIZE,
		20260918,
	)
	var first_move := ReversiEngine.play_move(fixture, 2, 3)
	if !bool(first_move.get("ok", false)):
		push_error("Could not prepare the first UI fixture move.")
		get_tree().quit(1)
		return
	var next_moves: Array = fixture.get("valid_moves", [])
	if next_moves.is_empty():
		push_error("Could not prepare the second UI fixture move.")
		get_tree().quit(1)
		return
	var next_move: Dictionary = next_moves[0]
	var second_move := ReversiEngine.play_move(
		fixture,
		int(next_move["x"]),
		int(next_move["y"]),
	)
	if !bool(second_move.get("ok", false)):
		push_error("Could not apply the second UI fixture move.")
		get_tree().quit(1)
		return

	var settings := ReversiEngine.default_settings()
	settings["locale"] = _arg("--locale", "ko")
	settings["font_scale"] = float(_arg("--scale", "1.0"))
	settings["high_contrast"] = OS.get_cmdline_user_args().has("--contrast")
	settings["opponent_mode"] = "ai"
	settings["sound"] = false
	settings["music"] = false
	settings["reduce_motion"] = true
	fixture["settings"] = settings
	main.state = fixture
	main.player_stone = ReversiEngine.BLACK
	main.preferences = ReversiEngine.normalize_preferences({
		"difficulty": "MEDIUM",
		"how_to_play_seen": true,
		"settings": settings,
	})
	main.ai_move_pending = false
	main.input_locked = false
	main._build_ui()
	main._render()
	if OS.get_cmdline_user_args().has("--settings"):
		main._show_settings_menu()
	if OS.get_cmdline_user_args().has("--confirm"):
		main._request_new_game(ReversiEngine.BLACK)
	await get_tree().process_frame
	await get_tree().process_frame
	await RenderingServer.frame_post_draw

	var safe := Rect2(Vector2.ZERO, Vector2(canvas.size_2d_override))
	var scale_factor := float(canvas.size.y) / canvas.size_2d_override.y
	for control in [main.settings_button, main.undo_button, main.hint_button, main.black_button, main.white_button, main.new_game_button]:
		var rect: Rect2 = control.get_global_rect()
		if !safe.encloses(rect) or minf(rect.size.x, rect.size.y) * scale_factor < 44.0:
			push_error("Unsafe touch bounds: %s %s" % [control.name, rect])
			get_tree().quit(1)
			return
	var output_path := _arg("--output", "user://eclipse.png")
	var image := canvas.get_texture().get_image()
	var error := image.save_png(output_path)
	if error != OK:
		push_error("Could not save UI runtime screenshot: %s" % error_string(error))
		get_tree().quit(1)
		return
	print(
		"UI_RUNTIME_RESULT path=%s size=%dx%d moves=%d score=3-3" % [
			output_path,
			image.get_width(),
			image.get_height(),
			fixture.get("move_history", []).size(),
		]
	)
	canvas.queue_free()
	await get_tree().process_frame
	await get_tree().process_frame
	get_tree().quit(0)
