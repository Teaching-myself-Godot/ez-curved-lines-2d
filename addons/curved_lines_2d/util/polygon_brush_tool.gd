class_name  PolygonBrushTool extends Object

static var _current_brush_shape := PackedVector2Array()
static var _current_brush_stroke := PackedVector2Array()
static var _brush_start_pos := Vector2.ZERO
static var _last_brush_pos := Vector2.ZERO


static func update_brush(via_hotkey : bool, pen_pressure : float, on_sync_draw_settings : Callable) -> void:
	var current_brush_curve := Curve2D.new()
	var s := (
		(pen_pressure * (CurvedLines2D._get_maximum_pen_pressure_multiplier() - CurvedLines2D._get_minimum_pen_pressure_multiplier()) +
		CurvedLines2D._get_minimum_pen_pressure_multiplier()
	) if pen_pressure > 0.0 else 1.0)

	if CurvedLines2D._get_brush_shape() == CurvedLines2D.BrushShape.ELLIPSE:
		ScalableVectorShape2D.set_ellipse_points(current_brush_curve,
				Vector2(CurvedLines2D._get_brush_size_x(), CurvedLines2D._get_brush_size_y()) * s, Vector2.ZERO,
					deg_to_rad(CurvedLines2D._get_brush_rotation()))
	else:
		ScalableVectorShape2D.set_rect_points(current_brush_curve,
				CurvedLines2D._get_brush_size_x() * s, CurvedLines2D._get_brush_size_y() * s, 0.0, 0.0, Vector2.ZERO,
					deg_to_rad(CurvedLines2D._get_brush_rotation()))
	_current_brush_shape = current_brush_curve.tessellate(CurvedLines2D._get_default_max_stages(), CurvedLines2D._get_default_tolerance_degrees())
	if via_hotkey:
		on_sync_draw_settings.call()


static func draw(viewport_control : Control, editor_has_cursor : bool, mouse_pos, is_ctrl_or_cmd_pressed : bool,
		is_snapped_to_pixel : bool, snap_resolution : Vector2,
		draw_hint : Callable, draw_curve : Callable,
		svp_transform : Callable, vp_transform : Callable) -> void:
	if not editor_has_cursor:
		return
	var ctrl_hint := (
		"- Toggle brush shape between Rectangle and Ellipse (Ctrl/Cmd held)"
			if is_ctrl_or_cmd_pressed else
		"- Use Ctrl+mousewheel to toggle brush shape (Cmd on mac)"
	)
	var shift_hint := (
		"- Use mousewheel to resize brush (Shift held)"
			if Input.is_key_pressed(KEY_SHIFT) else
		"- Use Shift+mousewheel to resize brush"
	)
	var ctr_shift_hint := (
		"- Use mousewheel to rotate brush (Ctr+Shift held)"
			if Input.is_key_pressed(KEY_SHIFT) and is_ctrl_or_cmd_pressed else
		"- Use Ctrl+Shift+mousewheel to rotate brush"
	)
	var cmd_key_hints := (
			("\n" + ctrl_hint if not Input.is_key_pressed(KEY_SHIFT) else "") +
			("\n" + shift_hint if not is_ctrl_or_cmd_pressed else "") +
			("\n" + ctr_shift_hint)
	)
	var sel := EditorInterface.get_selection().get_selected_nodes().pop_back()
	var mul := svp_transform.call(
		sel if sel else EditorInterface.get_edited_scene_root()
	)
	var pts := Array(Geometry2DUtil.get_polygon_at_granularity(_current_brush_shape,
			_get_guarded_brush_fidelity()
	)).map(func(p): return vp_transform.call(p * Transform2D(mul.get_rotation(), mul.get_scale(), 0.0, Vector2.ZERO) + mouse_pos))
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		if not _current_brush_stroke.is_empty():
			var stroke_pts := Array(_current_brush_stroke).map(func(p): return vp_transform.call(p * mul))
			stroke_pts.append(stroke_pts[0])
			_draw_brush_stroke(viewport_control, stroke_pts)
			_draw_brush_stroke(viewport_control, pts)
		draw_hint.call(viewport_control, "- Release left mouse button finish drawing" + cmd_key_hints)
	else:
		if is_snapped_to_pixel:
			mouse_pos = mouse_pos.snapped(snap_resolution)

		_draw_brush_stroke(viewport_control, pts)
		draw_hint.call(viewport_control, "- Hold and drag left mouse button to draw a polygon with brush" +
				cmd_key_hints
		)

	if is_instance_valid(sel) and sel is ScalableVectorShape2D:
		draw_curve.call(viewport_control, sel)


static func _draw_brush_stroke(viewport_control : Control, pts : Array) -> void:
	match CurvedLines2D._get_default_paint_order():
		CurvedLines2D.PaintOrder.MARKERS_STROKE_FILL, CurvedLines2D.PaintOrder.STROKE_FILL_MARKERS, CurvedLines2D.PaintOrder.STROKE_MARKERS_FILL:
			if CurvedLines2D._is_add_stroke_enabled():
				viewport_control.draw_polyline(pts,CurvedLines2D. _get_default_stroke_color(),CurvedLines2D. _get_default_stroke_width() * EditorInterface.get_editor_viewport_2d().get_final_transform().get_scale().x, true)
			if CurvedLines2D._is_add_fill_enabled() and CurvedLines2D._polygon_can_be_drawn(pts):
				viewport_control.draw_polygon(pts, [CurvedLines2D._get_default_fill_color()])
		CurvedLines2D.PaintOrder.MARKERS_FILL_STROKE, CurvedLines2D.PaintOrder.FILL_STROKE_MARKERS, CurvedLines2D.PaintOrder.FILL_MARKERS_STROKE, _:
			if CurvedLines2D._is_add_fill_enabled() and CurvedLines2D. _polygon_can_be_drawn(pts):
				viewport_control.draw_polygon(pts, [CurvedLines2D._get_default_fill_color()])
			if CurvedLines2D._is_add_stroke_enabled():
				viewport_control.draw_polyline(pts, CurvedLines2D._get_default_stroke_color(), CurvedLines2D._get_default_stroke_width() * EditorInterface.get_editor_viewport_2d().get_final_transform().get_scale().x, true)
	if not CurvedLines2D._is_add_fill_enabled() and not CurvedLines2D._is_add_stroke_enabled():
		viewport_control.draw_polyline(pts, Color.LIME, 1.0, true)



static func _set_curve_from_brush_stroke(svs : ScalableVectorShape2D, pts : PackedVector2Array, polyline_to_curve : Callable) -> void:
	svs.global_position = _brush_start_pos
	var poly := PackedVector2Array(Array(pts).map(func(p): return svs.to_local(p)))
	if poly.is_empty():
		return
	if CurvedLines2D._apply_curve_fitting():
		var fitness_prep := BasicFit.prepare_polyline_segments(poly, 0.5 * (CurvedLines2D._get_brush_size_x() + CurvedLines2D._get_brush_size_y()), 0.0)
		poly.append(poly[0])
		svs.curve = BasicFit.fit_curve_to_polyline(poly, fitness_prep)
	else:
		poly.append(poly[0])
		svs.curve = polyline_to_curve.call(poly)


static func handle_input(event : InputEvent, mouse_pos : Vector2, pen_pressure : float, is_ctrl_or_cmd_pressed : bool,
		is_snapped_to_pixel : bool, snap_resolution : Vector2,
		on_sync_draw_settings : Callable, polyline_to_curve : Callable, create_freehand_shape : Callable,
		select_node_reversibly : Callable, svs_edit_buttons : Node, lock_vp_scroll : Callable,
		svp_mouse_pos : Callable, update_overlays : Callable) -> bool:
	var current_selection := EditorInterface.get_selection().get_selected_nodes().pop_back()
	var pos := svp_mouse_pos.call(
			mouse_pos,
			current_selection if current_selection else EditorInterface.get_edited_scene_root()
	)
	if is_snapped_to_pixel:
		pos = pos.snapped(snap_resolution)

	var should_update_overlays := false
	if event is InputEventMouseButton and (event as InputEventMouseButton).button_index == MOUSE_BUTTON_LEFT:
		update_overlays.call()
		if event.is_pressed():
			_brush_start_pos = pos
			_last_brush_pos = pos
			var new_stroke := PackedVector2Array(Array(_current_brush_shape.duplicate()).map(func(p): return p + pos))
			if pen_pressure > 0.0:
				update_brush(false, pen_pressure, on_sync_draw_settings)
		else:
			pen_pressure = 0.0
			update_brush(false, pen_pressure, on_sync_draw_settings)
			if is_instance_valid(current_selection):
				var svs := create_freehand_shape.call("BrushStroke")
				if _current_brush_stroke.is_empty():
					_current_brush_stroke = PackedVector2Array(Array(_current_brush_shape.duplicate()).map(func(p): return p + pos))
				_set_curve_from_brush_stroke(svs, _current_brush_stroke, polyline_to_curve)
				_current_brush_stroke.clear()
				if CurvedLines2D._get_keep_drawing_behavior() == CurvedLines2D.KeepDrawingBehavior.KEEP_DRAWING_ON_SAME_PARENT:
					select_node_reversibly.call(svs.get_parent())
				else:
					svs_edit_buttons.set_default_mode(true)
				update_overlays.call()
		return true
	else:
		if is_ctrl_or_cmd_pressed or Input.is_key_pressed(KEY_SHIFT):
			print("locking?")
			lock_vp_scroll.call()
		else:
			lock_vp_scroll.call(false)

	if (event is InputEventMouseButton and
		(event as InputEventMouseButton).button_index in [MOUSE_BUTTON_WHEEL_UP, MOUSE_BUTTON_WHEEL_DOWN] and
		(event as InputEventMouseButton).pressed
	):
		if is_ctrl_or_cmd_pressed and Input.is_key_pressed(KEY_SHIFT):
			var new_rotation := (
				CurvedLines2D._get_brush_rotation() + 1
						if event.button_index == MOUSE_BUTTON_WHEEL_UP else
				CurvedLines2D._get_brush_rotation() - 1
			)
			if new_rotation < 0:
				new_rotation = 359
			elif new_rotation > 360:
				new_rotation = 1
			ProjectSettings.set_setting(CurvedLines2D.SETTING_NAME_BRUSH_ROTATION, new_rotation)
			update_brush(true, pen_pressure, on_sync_draw_settings)
			update_overlays.call()
			return true
		elif is_ctrl_or_cmd_pressed:
			match CurvedLines2D._get_brush_shape():
				CurvedLines2D.BrushShape.ELLIPSE:
					ProjectSettings.set_setting(CurvedLines2D.SETTING_NAME_BRUSH_SHAPE, CurvedLines2D.BrushShape.RECTANGLE)
				CurvedLines2D.BrushShape.RECTANGLE:
					ProjectSettings.set_setting(CurvedLines2D.SETTING_NAME_BRUSH_SHAPE, CurvedLines2D.BrushShape.ELLIPSE)
			update_brush(true, pen_pressure, on_sync_draw_settings)
			update_overlays.call()
			return true
		elif Input.is_key_pressed(KEY_SHIFT):
			var new_x := CurvedLines2D._get_brush_size_x() + (1 if event.button_index == MOUSE_BUTTON_WHEEL_UP else -1)
			var new_y := CurvedLines2D._get_brush_size_y() + (1 if event.button_index == MOUSE_BUTTON_WHEEL_UP else -1)
			if new_x < 1:
				new_x = 1
			if new_y < 1:
				new_y = 1
			ProjectSettings.set_setting(CurvedLines2D.SETTING_NAME_BRUSH_SIZE_X, new_x)
			ProjectSettings.set_setting(CurvedLines2D.SETTING_NAME_BRUSH_SIZE_Y, new_y)
			update_brush(true, pen_pressure, on_sync_draw_settings)
			update_overlays.call()
			return true

	if event is InputEventMouseMotion:
		update_overlays.call()
		if pen_pressure > 0.0:
			update_brush(false, pen_pressure, on_sync_draw_settings)
		if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT) and pos.distance_to(_last_brush_pos) >= CurvedLines2D._get_freehand_draw_granularity():
			if _current_brush_stroke.is_empty():
				_current_brush_stroke = PackedVector2Array(Array(_current_brush_shape.duplicate()).map(func(p): return p + _last_brush_pos))
			var merge_target := Array(_current_brush_shape.duplicate()).map(func(p): return p + pos)
			var direction := _last_brush_pos.direction_to(pos)
			var extreme1 : Vector2 = Geometry2DUtil.get_closest_point_on_polyline(
					direction.rotated(deg_to_rad(-90.0)) * max(CurvedLines2D._get_brush_size_x(), CurvedLines2D._get_brush_size_y()),
					_current_brush_shape
			)
			var extreme2 := Geometry2DUtil.get_closest_point_on_polyline(
					direction.rotated(deg_to_rad(90.0)) * max(CurvedLines2D._get_brush_size_x(), CurvedLines2D._get_brush_size_y()),
					_current_brush_shape
			)
			var stroke_rect_poly := PackedVector2Array([
				extreme1 + _last_brush_pos,
				extreme2 + _last_brush_pos,
				extreme2 + pos,
				extreme1 + pos
			])
			_last_brush_pos = pos
			var res0 := Geometry2D.merge_polygons(_current_brush_stroke, stroke_rect_poly)
			var res := Geometry2D.merge_polygons(res0[0], merge_target)
			if res.size() > 0:
				var new_stroke := res[0]
				if is_instance_valid(current_selection) and current_selection is ScalableVectorShape2D:
					var svs := current_selection as ScalableVectorShape2D
					var intersect_target := Array(svs.tessellate()).map(func(p): return svs.to_global(p))
					if CurvedLines2D._get_brush_fill_in_parent_shape():
						var res1 := Geometry2D.intersect_polygons(res[0], intersect_target)
						if res1.size() == 1:
							new_stroke = res1[0]
				_current_brush_stroke = Geometry2DUtil.get_polygon_at_granularity(new_stroke,
						_get_guarded_brush_fidelity())
			return true
	return false


static func _get_guarded_brush_fidelity() -> float:
	return min(
		min(CurvedLines2D._get_brush_shape_fidelity(), float(CurvedLines2D._get_brush_size_x()) * (2.0/3.0)),
		float(CurvedLines2D._get_brush_size_y()) * (2.0/3.0)
	)

