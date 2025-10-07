extends ItemContainer

func hit():
	if not opened:
		$LidSprite.hide()
		var pos = $Spawnpositions.get_child(randi()%$Spawnpositions.get_child_count()).global_position
		open.emit(pos,current_direction)
		opened = true
