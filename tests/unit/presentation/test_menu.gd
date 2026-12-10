extends GdUnitTestSuite
## B1: menu inicial, pausa e espaços de save.

var _backup := {}


func before_test() -> void:
	_backup.clear()
	for slot in range(1, SaveStore.SLOTS + 1):
		var path := SaveStore.slot_path(slot)
		if FileAccess.file_exists(path):
			_backup[slot] = FileAccess.get_file_as_string(path)
			DirAccess.remove_absolute(path)


func after_test() -> void:
	for slot in range(1, SaveStore.SLOTS + 1):
		var path := SaveStore.slot_path(slot)
		if FileAccess.file_exists(path):
			DirAccess.remove_absolute(path)
		if _backup.has(slot):
			var f := FileAccess.open(path, FileAccess.WRITE)
			f.store_string(_backup[slot])
			f.close()


func test_empty_slots() -> void:
	assert_int(SaveStore.latest_slot()).is_equal(0)
	assert_bool(SaveStore.slot_info(2).exists).is_false()


func test_slot_info_reads_day() -> void:
	var sim := TestFixtures.quiet_field_sim()
	sim.state.day = 130
	assert_bool(SaveStore.save(sim.state, 2)).is_true()
	var info := SaveStore.slot_info(2)
	assert_bool(info.exists).is_true()
	assert_int(info.day).is_equal(130)
	assert_int(SaveStore.latest_slot()).is_equal(2)
	assert_bool(SaveStore.load(2).ok).is_true()


func test_menu_pages() -> void:
	var menu: GameMenu = auto_free(GameMenu.new())
	add_child(menu)
	assert_bool(menu.is_open()).is_false()
	menu.show_page("title")
	assert_bool(menu.is_open()).is_true()
	menu.show_page("pause")
	menu.show_page("options")
	menu.back()
	assert_str(menu.page).is_equal("pause")
	var got := []
	menu.chosen.connect(func(a: String, n: int) -> void: got.append([a, n]))
	menu.back()
	assert_array(got).is_equal([["resume", 0]])
