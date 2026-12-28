@tool
extends KeyframeButtonCapableInspectorFormBase

var object : Node2D

func _enter_tree() -> void:
	if not is_instance_valid(object):
		return
	_initialize_keyframe_capabilities()
	if 'assigned_node_changed' in object:
		object.assigned_node_changed.connect(_on_svs_assignment_changed)
		_on_svs_assignment_changed()


func _on_svs_assignment_changed() -> void:
	if object is ScalableVectorShape2D and is_instance_valid(object.line):
		show()
	else:
		hide()


func hide_label() -> void:
	%Label.hide()


func _on_key_frame_capabilities_changed() -> void:
	if _is_key_frame_capable():
		%BatchInsertButton.disabled = false
	else:
		%BatchInsertButton.disabled = true


func _on_batch_insert_button_pressed() -> void:
	var line_2d : Line2D = object if object is Line2D else null
	if object is ScalableVectorShape2D and is_instance_valid(object.line):
		line_2d = object.line
	if not line_2d:
		return
	if not line_2d.width_curve:
		return
	var animation_name := animation_under_edit_button.get_item_text(animation_under_edit_button.get_selected_id())
	var animation_player := _find_animation_player(animation_name)
	var animation := _guarded_get_animation(animation_player)
	var path_to_node := _guarded_get_path_to_node(animation_player, line_2d)
	var track_position := _guarded_get_track_position()
	if not animation:
		return
	if path_to_node.is_empty():
		return
	var undo_redo := EditorInterface.get_editor_undo_redo()
	undo_redo.create_action("Batch insert width_curve keyframes for %s on animation %s" % [str(line_2d), str(animation)])
	for p_idx in range(line_2d.width_curve.point_count):
		_add_key_frame(undo_redo, animation, NodePath("%s:width_curve:point_%d/position" % [path_to_node, p_idx]),
				track_position, line_2d.width_curve.get_point_position(p_idx))
	undo_redo.commit_action()
