extends Control

const BG := Color("#17191f")
const PANEL := Color("#22252e")
const PANEL_DARK := Color("#1c1f26")
const BORDER := Color("#343945")
const TEXT := Color("#e8eaf0")
const MUTED := Color("#9299a8")
const ACCENT := Color("#8b78ff")

var workspace: String = "2D"
var layer_list: VBoxContainer
var canvas_host: PanelContainer
var status_label: Label
var layer_count: int = 2

func _ready() -> void:
	_build_interface()

func _build_interface() -> void:
	var root := VBoxContainer.new()
	root.add_theme_constant_override("separation", 0)
	add_child(root)
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	root.add_child(_build_header())
	var body := HBoxContainer.new()
	body.add_theme_constant_override("separation", 0)
	body.size_flags_vertical = Control.SIZE_EXPAND_FILL
	root.add_child(body)
	body.add_child(_build_tools_panel())

	canvas_host = PanelContainer.new()
	canvas_host.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	canvas_host.size_flags_vertical = Control.SIZE_EXPAND_FILL
	canvas_host.add_theme_stylebox_override("panel", _style(PANEL_DARK, BORDER, 0))
	body.add_child(canvas_host)
	body.add_child(_build_layers_panel())
	root.add_child(_build_timeline())

	status_label = Label.new()
	status_label.text = "  Ready  •  Unsaved project"
	status_label.add_theme_color_override("font_color", MUTED)
	status_label.add_theme_font_size_override("font_size", 12)
	status_label.custom_minimum_size.y = 25
	root.add_child(status_label)
	_show_workspace()

func _build_header() -> Control:
	var bar := HBoxContainer.new()
	bar.custom_minimum_size.y = 54
	bar.add_theme_constant_override("separation", 10)
	bar.add_theme_stylebox_override("panel", _style(PANEL, BORDER, 1))
	bar.add_theme_constant_override("margin_left", 14)
	bar.add_theme_constant_override("margin_right", 14)
	var brand := Label.new()
	brand.text = "PIXIDOT"
	brand.add_theme_color_override("font_color", TEXT)
	brand.add_theme_font_size_override("font_size", 19)
	bar.add_child(brand)
	var subtitle := Label.new()
	subtitle.text = "  CREATIVE STUDIO"
	subtitle.add_theme_color_override("font_color", MUTED)
	subtitle.add_theme_font_size_override("font_size", 10)
	bar.add_child(subtitle)
	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bar.add_child(spacer)
	bar.add_child(_make_button("2D  Pixel Art", func(): _set_workspace("2D")))
	bar.add_child(_make_button("3D  Voxel", func(): _set_workspace("3D")))
	bar.add_child(_make_button("Save", func(): _set_status("Project saving is planned for a future milestone.")))
	return bar

func _build_tools_panel() -> Control:
	var panel := VBoxContainer.new()
	panel.custom_minimum_size.x = 76
	panel.add_theme_stylebox_override("panel", _style(PANEL, BORDER, 1))
	panel.add_theme_constant_override("separation", 8)
	panel.add_theme_constant_override("margin_top", 12)
	panel.add_theme_constant_override("margin_left", 8)
	panel.add_theme_constant_override("margin_right", 8)
	panel.add_child(_small_heading("TOOLS"))
	for tool_name in ["Select", "Pencil", "Eraser", "Fill", "Picker", "Move"]:
		panel.add_child(_make_button(tool_name, func(): _set_status("%s tool selected (prototype)." % tool_name)))
	return panel

func _build_layers_panel() -> Control:
	var panel := VBoxContainer.new()
	panel.custom_minimum_size.x = 218
	panel.add_theme_stylebox_override("panel", _style(PANEL, BORDER, 1))
	panel.add_theme_constant_override("separation", 8)
	panel.add_theme_constant_override("margin_top", 12)
	panel.add_theme_constant_override("margin_left", 10)
	panel.add_theme_constant_override("margin_right", 10)
	var heading := HBoxContainer.new()
	heading.add_child(_small_heading("LAYERS"))
	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	heading.add_child(spacer)
	heading.add_child(_make_button("+", _add_layer))
	panel.add_child(heading)
	layer_list = VBoxContainer.new()
	layer_list.add_theme_constant_override("separation", 5)
	panel.add_child(layer_list)
	_add_layer_named("Linework")
	_add_layer_named("Background")
	return panel

func _build_timeline() -> Control:
	var panel := VBoxContainer.new()
	panel.custom_minimum_size.y = 142
	panel.add_theme_stylebox_override("panel", _style(PANEL, BORDER, 1))
	panel.add_theme_constant_override("separation", 8)
	panel.add_theme_constant_override("margin_left", 12)
	panel.add_theme_constant_override("margin_right", 12)
	panel.add_theme_constant_override("margin_top", 8)
	panel.add_theme_constant_override("margin_bottom", 8)
	var heading := HBoxContainer.new()
	heading.add_child(_small_heading("TIMELINE"))
	var spacer := Control.new()
	spacer.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	heading.add_child(spacer)
	heading.add_child(_make_button("+ Frame", func(): _set_status("Frame creation is planned for the animation milestone.")))
	panel.add_child(heading)
	var frames := HBoxContainer.new()
	frames.add_theme_constant_override("separation", 6)
	for i in range(1, 9):
		var frame := _make_button("%02d" % i, func(): _set_status("Frame %d selected." % i))
		frame.custom_minimum_size = Vector2(54, 38)
		frames.add_child(frame)
	panel.add_child(frames)
	return panel

func _show_workspace() -> void:
	for child in canvas_host.get_children():
		child.queue_free()
	var content := VBoxContainer.new()
	content.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	content.size_flags_vertical = Control.SIZE_EXPAND_FILL
	content.add_theme_constant_override("separation", 10)
	content.add_theme_constant_override("margin_left", 18)
	content.add_theme_constant_override("margin_right", 18)
	content.add_theme_constant_override("margin_top", 16)
	content.add_theme_constant_override("margin_bottom", 16)
	canvas_host.add_child(content)
	var title := Label.new()
	title.text = "2D PIXEL ART WORKSPACE" if workspace == "2D" else "3D VOXEL WORKSPACE"
	title.add_theme_color_override("font_color", TEXT)
	title.add_theme_font_size_override("font_size", 15)
	content.add_child(title)
	var preview := Panel.new()
	preview.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	preview.size_flags_vertical = Control.SIZE_EXPAND_FILL
	preview.add_theme_stylebox_override("panel", _style(Color("#252934"), BORDER, 1))
	content.add_child(preview)
	var message := Label.new()
	message.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	message.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	message.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	message.add_theme_color_override("font_color", TEXT)
	message.add_theme_font_size_override("font_size", 18)
	message.text = "PIXEL CANVAS\n\nYour drawing surface will live here." if workspace == "2D" else "VOXEL VIEWPORT\n\nYour 3D model workspace will live here."
	preview.add_child(message)
	var hint := Label.new()
	hint.text = "Prototype interface • Editing tools are being built in stages"
	hint.add_theme_color_override("font_color", MUTED)
	hint.add_theme_font_size_override("font_size", 11)
	content.add_child(hint)

func _set_workspace(mode: String) -> void:
	workspace = mode
	_show_workspace()
	_set_status("%s workspace selected." % mode)

func _add_layer() -> void:
	layer_count += 1
	_add_layer_named("Layer %d" % layer_count)
	_set_status("Added Layer %d." % layer_count)

func _add_layer_named(layer_name: String) -> void:
	var row := HBoxContainer.new()
	row.add_theme_constant_override("separation", 5)
	var visibility := CheckButton.new()
	visibility.button_pressed = true
	visibility.tooltip_text = "Toggle layer visibility"
	row.add_child(visibility)
	var name_label := Label.new()
	name_label.text = layer_name
	name_label.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	name_label.add_theme_color_override("font_color", TEXT)
	row.add_child(name_label)
	layer_list.add_child(row)

func _make_button(label_text: String, action: Callable) -> Button:
	var button := Button.new()
	button.text = label_text
	button.custom_minimum_size.y = 32
	button.add_theme_font_size_override("font_size", 12)
	button.add_theme_color_override("font_color", TEXT)
	button.add_theme_stylebox_override("normal", _style(Color("#303541"), BORDER, 5))
	button.add_theme_stylebox_override("hover", _style(Color("#41475a"), ACCENT, 5))
	button.add_theme_stylebox_override("pressed", _style(Color("#51477f"), ACCENT, 5))
	button.pressed.connect(action)
	return button

func _small_heading(value: String) -> Label:
	var label := Label.new()
	label.text = value
	label.add_theme_color_override("font_color", MUTED)
	label.add_theme_font_size_override("font_size", 11)
	return label

func _style(fill: Color, outline: Color, radius: int) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = fill
	style.border_color = outline
	style.set_border_width_all(1)
	style.set_corner_radius_all(radius)
	style.content_margin_left = 8
	style.content_margin_right = 8
	style.content_margin_top = 5
	style.content_margin_bottom = 5
	return style

func _set_status(message: String) -> void:
	if is_instance_valid(status_label):
		status_label.text = "  " + message
