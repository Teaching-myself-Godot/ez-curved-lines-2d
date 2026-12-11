class_name UniformRotateHandler extends Object

static var _drag_start := Vector2.INF
static var _prev_uniform_rotate_angle := 0.0
static var _stashed_curve : Curve2D = null
static var _svs_under_edit : ScalableVectorShape2D = null

static func clear_settings(clear_pivot := false) -> void:
	commit_changes(_svs_under_edit)
	_drag_start = Vector2.INF
	_prev_uniform_rotate_angle = 0.0
	if clear_pivot:
		UniformTransformUtil.temp_pivot = Vector2.INF
	_stashed_curve = null
	_svs_under_edit = null
	UniformTransformUtil.temp_pivot_hint = Vector2.INF


static func commit_changes(svs : ScalableVectorShape2D) -> void:
	if not is_instance_valid(svs):
		return
	if _drag_start != Vector2.INF:
		_prev_uniform_rotate_angle = 0.0
		_drag_start = Vector2.INF
		if _stashed_curve != null:
			var undo_redo := EditorInterface.get_editor_undo_redo()
			undo_redo.create_action("Rotate points")
			undo_redo.add_do_property(svs, "curve", svs.curve.duplicate(true))
			undo_redo.add_undo_property(svs, "curve", _stashed_curve)
			undo_redo.commit_action(false)
			_stashed_curve = null
			_svs_under_edit = null


static func handle_input(event : InputEvent, svs : ScalableVectorShape2D, mouse_pos : Vector2,
			is_snapped_to_pixel : bool, snap_resolution : Vector2, vp_transform : Callable) -> bool:
	if event is InputEventMouseButton and (event as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
		if (event as InputEventMouseButton).pressed:
			if (event as InputEventMouseButton).alt_pressed:
				UniformTransformUtil.temp_pivot = mouse_pos.snapped(snap_resolution) if is_snapped_to_pixel else mouse_pos
			else:
				_drag_start = mouse_pos
				_prev_uniform_rotate_angle = 0.0
				UniformTransformUtil.temp_pivot = svs.to_global(svs.get_center(MultiSelectHandler.selection(svs))) if UniformTransformUtil.temp_pivot == Vector2.INF else UniformTransformUtil.temp_pivot
				_stashed_curve = svs.curve.duplicate(true)
				_svs_under_edit = svs
		else:
			commit_changes(_svs_under_edit)
		return true

	if event is InputEventMouseMotion:
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
			if _drag_start == Vector2.INF:
				_drag_start = mouse_pos
			if UniformTransformUtil.temp_pivot_is_hovered:
				UniformTransformUtil.temp_pivot = mouse_pos.snapped(snap_resolution) if is_snapped_to_pixel else mouse_pos
				return true

			if _stashed_curve == null:
				_stashed_curve = svs.curve.duplicate(true)
				_svs_under_edit = svs
			var use_temp_pivot : bool = (not event.is_command_or_control_pressed()) or svs.shape_type != ScalableVectorShape2D.ShapeType.PATH
			var rotation_origin = (
					UniformTransformUtil.temp_pivot
						if use_temp_pivot and not UniformTransformUtil.temp_pivot == Vector2.INF else
					svs.global_position
			)
			var rotation_target := mouse_pos
			var ang := rotation_origin.angle_to_point(rotation_target) - rotation_origin.angle_to_point(_drag_start)
			if (event as InputEventMouseMotion).shift_pressed:
				ang = snappedf(ang, deg_to_rad(CurvedLines2D._snap_degrees()))
			if ang != _prev_uniform_rotate_angle:
				var drag_delta := ang - _prev_uniform_rotate_angle
				if use_temp_pivot:
					svs.rotate_points_by(drag_delta, svs.to_local(rotation_origin), MultiSelectHandler.selection(svs))
				else:
					svs.rotate_points_by(drag_delta, Vector2.ZERO, MultiSelectHandler.selection(svs))

				_prev_uniform_rotate_angle = ang
		elif (event as InputEventMouseMotion).alt_pressed:
			UniformTransformUtil.temp_pivot_hint = mouse_pos.snapped(snap_resolution) if is_snapped_to_pixel else mouse_pos
		else:
			var piv := svs.to_global(svs.get_center(MultiSelectHandler.selection(svs)))
			if UniformTransformUtil.temp_pivot != Vector2.INF:
				piv = UniformTransformUtil.temp_pivot
			UniformTransformUtil.temp_pivot_is_hovered = vp_transform.call(mouse_pos).distance_to(vp_transform.call(piv)) < 10.0
			UniformTransformUtil.temp_pivot_hint = Vector2.INF
		return true
	return false


static func draw(viewport_control : Control, svs : ScalableVectorShape2D,
		draw_hint : Callable, lmb_down : bool, ctrl_pressed : bool,
		vp_transform : Callable, svp_transform : Transform2D, rotation_target : Vector2) -> void:
	if UniformTransformUtil.temp_pivot_is_hovered:
		draw_hint.call(viewport_control, "- Drag to move temporary pivot")
		return
	if lmb_down:
		var hint_text := "- Drag to rotate all points (left mouse button held)"
		if svs.shape_type == ScalableVectorShape2D.ShapeType.PATH:
			if ctrl_pressed:
				hint_text += "\n- Rotating around the origin (Ctrl held)"
			else:
				hint_text += "\n- Hold Ctrl to rotate around origin in stead of pivot"
		if Input.is_key_pressed(KEY_SHIFT):
			hint_text += "\n- Rotating in steps of %d° (Shift held)" % CurvedLines2D._snap_degrees()
		else:
			hint_text += "\n- Hold Shift to rotate in steps of %d°" % CurvedLines2D._snap_degrees()
		draw_hint.call(viewport_control, hint_text)
	else:
		var hint_text := "- Drag Left Mouse Button to rotate all points"
		if Input.is_key_pressed(KEY_ALT):
			hint_text += "\n- Left Click to change temporary pivot position (Alt held)"
		else:
			hint_text += "\n- Alt + Left Click to change temporary pivot position"
		draw_hint.call(viewport_control, hint_text +
				"\n- Press Q to return to normal editing")
	if lmb_down:
		var rotation_origin = UniformTransformUtil.temp_pivot if svs.shape_type == ScalableVectorShape2D.ShapeType.PATH else svs.global_position
		if (rotation_origin == Vector2.INF or ctrl_pressed or
				svs.shape_type != ScalableVectorShape2D.ShapeType.PATH
		):
			rotation_origin = svs.global_position if ScalableVectorShape2D.ShapeType.PATH else svs.to_global(svs.offset)
		if Input.is_key_pressed(KEY_SHIFT):
			var ang := snappedf(rotation_origin.angle_to_point(rotation_target), deg_to_rad(CurvedLines2D._snap_degrees()))
			var dst := rotation_origin.distance_to(rotation_target)
			rotation_target = rotation_origin + Vector2.RIGHT.rotated(ang) * dst
		viewport_control.draw_line(
			vp_transform.call(rotation_origin * svp_transform),
			vp_transform.call(rotation_target), svs.shape_hint_color, 1, true)
