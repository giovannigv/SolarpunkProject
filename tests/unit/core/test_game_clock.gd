extends GdUnitTestSuite
## Testes do relógio do jogo (velocidades e calendário).


func _clock() -> GameClock:
	return GameClock.new({"seconds_per_day": 2.0, "speeds": [0, 1, 3, 10], "start_speed": 1, "max_days_per_frame": 4})


func test_one_x_runs_one_day_every_two_seconds() -> void:
	var c := _clock()
	assert_int(c.advance(1.0)).is_equal(0)
	assert_int(c.advance(1.0)).is_equal(1)


func test_ten_x_runs_five_days_per_second_but_caps_per_frame() -> void:
	var c := _clock()
	c.set_speed_index(3)
	assert_int(c.advance(0.2)).is_equal(1)
	assert_int(c.advance(5.0)).is_equal(4)


func test_pause_stops_time_and_resumes_previous_speed() -> void:
	var c := _clock()
	c.set_speed_index(2)
	c.toggle_pause()
	assert_bool(c.is_paused()).is_true()
	assert_int(c.advance(10.0)).is_equal(0)
	c.toggle_pause()
	assert_float(c.speed()).is_equal(3.0)


func test_calendar() -> void:
	assert_int(GameClock.year_of(0, 120)).is_equal(1)
	assert_int(GameClock.day_of_year(0, 120)).is_equal(1)
	assert_int(GameClock.year_of(120, 120)).is_equal(2)
	assert_int(GameClock.day_of_year(239, 120)).is_equal(120)


func test_ticks_follow_speed_and_cap() -> void:
	var c := GameClock.new({"seconds_per_day": 2.0, "tick_seconds": 0.05, "speeds": [0, 1, 3, 10], "start_speed": 1, "max_days_per_frame": 4})
	assert_int(c.advance_ticks(0.1)).is_equal(2)
	c.set_speed_index(2)
	assert_int(c.advance_ticks(0.1)).is_equal(6)
	c.set_speed_index(3)
	assert_int(c.advance_ticks(100.0)).is_equal(160)
	c.toggle_pause()
	assert_int(c.advance_ticks(1.0)).is_equal(0)
