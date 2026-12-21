extends Node3D

enum State { START, PLAYING, PAUSED, GAME_OVER }

const TUNNEL_DARKEST := Color(0.117647, 0.141176, 0.188235)
const TUNNEL_DARK := Color(0.219608, 0.262745, 0.341176)
const TUNNEL_FLOOR := Color(0.172549, 0.207843, 0.270588)
const OBSTACLE_ORANGE := Color(0.827451, 0.329412, 0.0)
const CHARCOAL := Color(0.109804, 0.133333, 0.176471)
const PLAYER_CORAL := Color(0.905882, 0.298039, 0.235294)
const BOMB_YELLOW := Color(0.945098, 0.768627, 0.058824)
const RING_CYAN := Color(0.203922, 0.596078, 0.858824)
const RING_EMERALD := Color(0.180392, 0.8, 0.443137)

const FLIGHT_X := 8.0
const FLIGHT_Y := 4.5
const SPAWN_Z := -110.0
const START_SPEED := 24.0
const MAX_SPEED := 42.0
const SPEED_ACCEL := 0.55
const ENERGY_DRAIN := 10.0
const SECTOR_SPEED_FLOOR_BONUS := 1.25
const SECTOR_SPEED_CAP_BONUS := 0.9
const SECTOR_SPEED_ACCEL_SCALE := 0.035
const ENERGY_DRAIN_SECTOR_SCALE := 0.07
const OBSTACLE_INTERVAL_SECTOR_SCALE := 0.11
const OBSTACLE_INTERVAL_FLOOR_FACTOR := 0.56
const OBSTACLE_MULTI_SPAWN_SECTOR := 3
const OBSTACLE_TRIPLE_SPAWN_SECTOR := 5
const RING_ENERGY := 20.0
const OBSTACLE_DAMAGE := 25.0
const HOVER_TIME := 1.5
const TELEMETRY_SAMPLE_INTERVAL := 0.1
const TELEMETRY_DOWNLOAD_HOVER_TIME := 1.5
const PAUSE_ENTRY_HOLD_TIME := 1.0
const PAUSE_SELECT_TIME := 1.5
const RINGS_PER_SECTOR := 15
const SECTOR_ENERGY_BONUS := 25.0
const SECTOR_BANNER_DURATION := 1.9
const RIVAL_RING_BOOST_TIME := 0.7
const RIVAL_RING_BOOST_FACTOR := 1.18
const RIVAL_OBSTACLE_SLOW_TIME := 1.6
const RIVAL_OBSTACLE_SLOW_FACTOR := 0.55
const RIVAL_RUBBER_DEADZONE := 4.0
const RIVAL_RUBBER_RANGE := 26.0
const RIVAL_RUBBER_BOOST_MAX := 0.16
const RIVAL_RUBBER_EASE_MAX := 0.11
const RIVAL_RUBBER_SMOOTH_RATE := 1.35
const RIVAL_REACTION_TIME_MIN := 0.18
const RIVAL_REACTION_TIME_MAX := 0.32
const RIVAL_REACTION_RAMP := 0.16
const RIVAL_OVERSTEER_INTERVAL_MIN := 3.6
const RIVAL_OVERSTEER_INTERVAL_MAX := 7.8
const RIVAL_OVERSTEER_TIME := 0.55
const RIVAL_OVERSTEER_OFFSET := 1.4
const RIVAL_OVERSTEER_LATERAL := 0.7
const RIVAL_STEER_ACCEL := 24.0
const RIVAL_OBSTACLE_HIT_MARGIN := 0.45
const RIVAL_MIN_VISIBLE_Z := -92.0
const RIVAL_MAX_VISIBLE_Z := 6.2
const RIVAL_LOOKAHEAD := 25.0
const RIVAL_HAZARD_MARGIN := 0.42
const RIVAL_HIT_WOBBLE_TIME := 0.72
const RIVAL_HIT_FLASH_TIME := 0.48
const RIVAL_MAX_ENERGY := 100.0
const RIVAL_RING_ENERGY := 15.0
const RIVAL_HAZARD_ENERGY_DAMAGE := 35.0
const ELIMINATION_BANNER_DURATION := 2.0
const FLIGHT_SENSITIVITY_MIN := 0.5
const FLIGHT_SENSITIVITY_MAX := 2.0
const FLIGHT_SENSITIVITY_STEP := 0.05
const DWELL_TIME_MIN := 0.5
const DWELL_TIME_MAX := 2.5
const DWELL_TIME_STEP := 0.1
const ACCESSIBILITY_HOLD_TIME := 0.6
const SETTINGS_SAVE_DELAY := 0.25
const LOW_ENERGY_THRESHOLD := 25.0
const LOW_ENERGY_PULSE_INTERVAL := 0.9
const AUDIO_MIX_RATE := 22050.0
const AUDIO_BUFFER_LENGTH := 0.25
const AUDIO_VOLUME_DB := -4.0
const AUDIO_MUTE_DB := -80.0
const MAX_AUDIO_CLIPS := 12
const MUSIC_MIX_RATE := 22050.0
const MUSIC_BUFFER_LENGTH := 0.4
const MUSIC_PLAYING_DB := -17.5
const MUSIC_AMBIENT_DB := -21.0
const MUSIC_PAUSED_DB := -25.0
const MUSIC_BPM := 136.0
const MUSIC_PAD_CHORD_TIME := 7.5
const RING_INNER_RADIUS := 1.7
const RING_OUTER_RADIUS := 2.15
const RING_PASS_RADIUS := 1.85
const RING_FLASH_TIME := 0.28
const OBSTACLE_SIZE := Vector3(1.1, 3.4, 1.1)
const OBSTACLE_HIT_X := 1.0
const OBSTACLE_HIT_Y := 1.8
const OBSTACLE_CROSS_Z := -0.25
const DESPAWN_Z := 0.55
const SHAKE_DURATION := 0.22
const MAX_COMBO := 5
const BASE_FOV := 75.0
const SPEED_FOV_BONUS := 9.0
const COMBO_FOV_BONUS := 6.0
const RETICLE_Z := -18.0
const SPARK_POOL_SIZE := 64
const STREAK_COUNT := 12
const STREAK_SPAN := 148.0
const STREAK_MAX_Z := -4.0
const GRID_COUNT := 23
const GRID_SPACING := 8.0
const GRID_SPAN := 184.0
const GRID_RECYCLE_Z := 30.0
const TRACK_START_Z := -150.0
const TRACK_WIDTH := 25.6
const TRACK_FLOOR_Y := -6.0
const TRACK_FLOOR_THICKNESS := 0.5
const MOVING_RING_SCORE := 100
const MOVING_RING_CHANCE := 0.38
const MOVING_RING_X_AMPLITUDE := 1.25
const MOVING_RING_Y_AMPLITUDE := 0.8
const MOVING_RING_SPEED_MIN := 1.05
const MOVING_RING_SPEED_MAX := 1.6
const POWERUP_MAGNET := 0
const POWERUP_SHIELD := 1
const POWERUP_OVERDRIVE := 2
const POWERUP_DURATION := 6.0
const POWERUP_SPAWN_START := 2.8
const POWERUP_SPAWN_INTERVAL_MIN := 7.0
const POWERUP_SPAWN_INTERVAL_MAX := 10.5
const POWERUP_PICKUP_RADIUS := 1.8
const POWERUP_RING_Z_LIMIT := -50.0
const MAGNET_RANGE_Z := 48.0
const MAGNET_PULL_SPEED := 2.8
const LASER_GATE_SCORE := 200
const LASER_GATE_SPAWN_START := 2.2
const LASER_GATE_INTERVAL_MIN := 6.2
const LASER_GATE_INTERVAL_MAX := 9.5
const LASER_SAFE_MARGIN := 0.35
const LASER_BEAM_START := 0.7
const LASER_BEAM_SPACING := 1.25
const LASER_X_SPAN := 40.0
const LASER_Y_SPAN := 24.0
const LASER_BEAM_THICKNESS := 0.22
const LASER_CORE_THICKNESS := 0.06
const LASER_LANE_CLEARANCE := 7.0
const BLADE_MIN_SECTOR := 2
const BLADE_HALF_LENGTH := 4.2
const BLADE_ARM_THICKNESS := 0.16
const BLADE_HUB_RADIUS := 0.52
const BLADE_PLAYER_MARGIN := 0.3
const BLADE_SPAWN_START := 1.2
const BLADE_INTERVAL_MIN := 4.6
const BLADE_INTERVAL_MAX := 6.8
const IRIS_MIN_SECTOR := 3
const IRIS_MIN_RADIUS := 1.38
const IRIS_MAX_RADIUS := 2.95
const IRIS_PULSE_SPEED_MIN := 1.6
const IRIS_PULSE_SPEED_MAX := 2.6
const IRIS_HALF_WIDTH := 9.4
const IRIS_HALF_HEIGHT := 5.4
const IRIS_CENTER_X_JITTER := 1.15
const IRIS_CENTER_Y_JITTER := 0.38
const IRIS_SPAWN_START := 1.5
const IRIS_INTERVAL_MIN := 7.2
const IRIS_INTERVAL_MAX := 10.2
const WELL_MIN_SECTOR := 4
const WELL_PULL_RADIUS := 6.8
const WELL_PULL_STRENGTH := 5.6
const WELL_Z_START := -15.0
const WELL_Z_END := 2.5
const WELL_SPAWN_START := 1.1
const WELL_INTERVAL_MIN := 7.8
const WELL_INTERVAL_MAX := 11.0
const HAZARD_INTERVAL_SECTOR_SCALE := 0.08
const HAZARD_INTERVAL_MIN_FACTOR := 0.58
const ARCADE_HAZARD_SPACING := 24.0
const ARCADE_HAZARD_START := 1.3
const ARCADE_HAZARD_INTERVAL_NEAR := 3.4
const ARCADE_HAZARD_INTERVAL_FAR := 2.5
const ARCADE_HAZARD_INTERVAL_SECTOR_SCALE := 0.045
const ARCADE_HAZARD_INTERVAL_MIN_FACTOR := 0.78
const HALF_BLOCKER_LEFT := 0
const HALF_BLOCKER_RIGHT := 1
const HALF_BLOCKER_TOP := 2
const HALF_BLOCKER_BOTTOM := 3
const HALF_BLOCKER_SAFE_MARGIN := 0.35
const HALF_BLOCKER_VISUAL_HEIGHT := 12.4
const HALF_BLOCKER_THICKNESS := 1.15
const SWEEPER_HALF_LENGTH := 5.0
const SWEEPER_BAR_WIDTH := 0.52
const SWEEPER_BAR_DEPTH := 0.72
const SWEEPER_ROTATION_SPEED := 0.6
const SWEEPER_PLAYER_MARGIN := 0.34
const SLIDING_GATE_PANEL_WIDTH := 6.0
const SLIDING_GATE_PANEL_HEIGHT := 12.4
const SLIDING_GATE_PANEL_DEPTH := 1.15
const SLIDING_GATE_MIN_HALF_GAP := 2.4
const SLIDING_GATE_MAX_HALF_GAP := 6.8
const SLIDING_GATE_SLIDE_SPEED := 1.05
const SLIDING_GATE_SAFE_MARGIN := 0.35
const STATUE_MIN_SECTOR := 2
const STATUE_SPAWN_START := 1.4
const STATUE_INTERVAL_MIN := 4.6
const STATUE_INTERVAL_MAX := 6.8
const STATUE_WARNING_TIME := 0.8
const STATUE_TRIGGER_DISTANCE_MIN := 25.0
const STATUE_TRIGGER_DISTANCE_MAX := 35.0
const STATUE_TRIGGER_DISTANCE := 30.0
const STATUE_X := 10.9
const STATUE_MAX_ACTIVE := 2
const BOMB_DAMAGE := 40.0
const BOMB_FLIGHT_TIME := 1.05
const BOMB_TARGET_AHEAD_Z := 12.0
const BOMB_ACTIVE_TIME := 1.2
const BOMB_BLAST_RADIUS := 2.8
const BOMB_ARC_HEIGHT := 3.2
const BOMB_HIT_RADIUS := 1.15
const BOMB_EXPLOSION_TIME := 0.42
const BOMB_SHAKE_POWER := 0.6
const HIGH_SCORE_PATH := "user://gyro_pulse.cfg"
const HORIZON_Z := -140.0
const SIDE_WALL_X := 12.8
const SIDE_WALL_RAIL_Y := 4.4

var state: int = State.START
var score := 0
var high_score := 0
var combo := 1
var energy := 100.0
var speed := START_SPEED
var run_time := 0.0
var flight_sensitivity := 1.0
var dwell_time := HOVER_TIME

var ship: Node3D
var ship_velocity := Vector3.ZERO
var engine_exhausts: Array = []
var engine_core_material: StandardMaterial3D
var engine_trail_materials: Array = []

var camera: Camera3D
var camera_base_pos := Vector3(0.0, 2.0, 7.5)
var shake_time := 0.0
var shake_power := 0.0

var rings: Array = []
var obstacles: Array = []
var ring_spawn_timer := 0.8
var obstacle_spawn_timer := 1.8

var powerups: Array = []
var powerup_bag: Array = []
var powerup_timers := [0.0, 0.0, 0.0]
var powerup_spawn_timer := POWERUP_SPAWN_START

var laser_gates: Array = []
var laser_gate_spawn_timer := LASER_GATE_SPAWN_START

var blade_crosses: Array = []
var blade_cross_timer := BLADE_SPAWN_START
var iris_gates: Array = []
var iris_spawn_timer := IRIS_SPAWN_START
var gravity_wells: Array = []
var well_spawn_timer := WELL_SPAWN_START

var half_tunnel_blockers: Array = []
var sweeper_beams: Array = []
var sliding_gates: Array = []
var obstacle_bag: Array = []
var arcade_obstacle_count := 0
var side_statues: Array = []
var bombs: Array = []
var bomb_explosions: Array = []
var statue_spawn_timer := STATUE_SPAWN_START

var arcade_unit_mesh: BoxMesh
var arcade_sphere_mesh: SphereMesh
var half_blocker_base_material: StandardMaterial3D
var half_blocker_warning_material: StandardMaterial3D
var half_blocker_frame_material: StandardMaterial3D
var half_blocker_safe_material: StandardMaterial3D
var sweeper_beam_material: StandardMaterial3D
var sweeper_core_material: StandardMaterial3D
var sweeper_cap_material: StandardMaterial3D
var sliding_gate_base_material: StandardMaterial3D
var sliding_gate_frame_material: StandardMaterial3D
var sliding_gate_warning_material: StandardMaterial3D
var sliding_gate_guide_material: StandardMaterial3D
var statue_stone_material: StandardMaterial3D
var statue_metal_material: StandardMaterial3D
var statue_eye_material: StandardMaterial3D
var bomb_body_material: StandardMaterial3D
var bomb_mesh: SphereMesh
var bomb_fuse_mesh: CylinderMesh
var bomb_band_mesh: TorusMesh
var track_floor_material: StandardMaterial3D
var track_seam_material: StandardMaterial3D
var track_lane_material: StandardMaterial3D
var track_curb_yellow_material: StandardMaterial3D
var track_curb_dark_material: StandardMaterial3D
var track_wall_material: StandardMaterial3D
var track_panel_material: StandardMaterial3D
var track_pillar_material: StandardMaterial3D
var track_beam_material: StandardMaterial3D
var track_light_material: StandardMaterial3D

var grid_root: Node3D
var grid_segments: Array = []
var sector_floor_material: StandardMaterial3D
var sector_ceiling_material: StandardMaterial3D
var side_rail_materials: Array = []
var horizon_root: Node3D
var horizon_sun_material: StandardMaterial3D
var horizon_halo_materials: Array = []
var world_environment: WorldEnvironment
var sector_palettes: Array = []
var sector := 1
var sector_rings := 0
var sector_banner_time := 0.0
var sector_banner_label: Label
var elimination_banner_label: Label
var elimination_banner_time := 0.0
var elimination_banner_queue: Array[String] = []

var reticle: Node3D
var reticle_material: StandardMaterial3D
var reticle_align := 0.0

var spark_pool: Array = []
var spark_mesh: BoxMesh
var spark_materials: Array = []
var spark_next_index := 0

var speed_streaks: Array = []
var streak_mesh: BoxMesh
var streak_materials: Array = []

var player_progress := 0.0
var rival_root: Node3D
var rivals: Array = []

var rng := RandomNumberGenerator.new()

var hud: CanvasLayer
var score_panel: Panel
var score_style: StyleBoxFlat
var score_label: Label
var high_label: Label
var combo_panel: Panel
var combo_style: StyleBoxFlat
var combo_label: Label
var energy_panel: Panel
var energy_panel_style: StyleBoxFlat
var energy_label: Label
var energy_bar_bg: Panel
var energy_fill: ColorRect
var telemetry_label: Label
var telemetry_download_button: Panel
var telemetry_download_fill: ColorRect
var telemetry_download_label: Label
var telemetry_download_hold := 0.0
var telemetry_download_latched := false
var center_overlay: CenterContainer
var hover_panel: Panel
var hover_style: StyleBoxFlat
var hover_fill: ColorRect
var hover_label: Label
var status_label: Label
var hit_flash: ColorRect
var hit_flash_alpha := 0.0
var hover_progress := 0.0
var rank_label: Label
var sector_label: Label
var pause_entry_panel: Panel
var pause_entry_style: StyleBoxFlat
var pause_entry_fill: ColorRect
var pause_entry_label: Label
var pause_entry_hold := 0.0
var pause_overlay: Control
var pause_buttons: Array = []
var audio_label: Label
var accessibility_panel: Panel
var accessibility_style: StyleBoxFlat
var sensitivity_slider: HSlider
var sensitivity_label: Label
var dwell_slider: HSlider
var dwell_label: Label
var accessibility_end_zones: Array = []
var accessibility_dragging := false
var settings_dirty := false
var settings_save_timer := 0.0

var powerup_rows: Array = []

var telemetry_enabled := false
var telemetry_ui_revealed := false
var telemetry_rows: Array = []
var telemetry_exported := false
var telemetry_sample_accumulator := 0.0
var telemetry_error_sum := 0.0

var pillar_mesh: BoxMesh
var pillar_edge_vertical_mesh: BoxMesh
var pillar_edge_x_mesh: BoxMesh
var pillar_edge_z_mesh: BoxMesh
var pillar_warning_mesh: BoxMesh
var pillar_dark_material: StandardMaterial3D
var pillar_edge_material: StandardMaterial3D
var pillar_warning_material: StandardMaterial3D

var powerup_mesh: SphereMesh
var powerup_materials: Array = []
var laser_unit_mesh: BoxMesh
var laser_beam_material: StandardMaterial3D
var laser_core_material: StandardMaterial3D

var blade_bar_mesh: BoxMesh
var blade_core_mesh: BoxMesh
var blade_hub_mesh: SphereMesh
var blade_material: StandardMaterial3D
var blade_core_material: StandardMaterial3D
var iris_unit_mesh: BoxMesh
var iris_rim_mesh: TorusMesh
var iris_inner_rim_mesh: TorusMesh
var iris_wall_material: StandardMaterial3D
var iris_rim_material: StandardMaterial3D
var iris_core_material: StandardMaterial3D
var well_core_mesh: SphereMesh
var well_halo_mesh: SphereMesh
var well_ring_meshes: Array = []
var well_core_material: StandardMaterial3D
var well_halo_material: StandardMaterial3D
var well_ring_materials: Array = []

var synth_player: AudioStreamPlayer
var audio_generator: AudioStreamGenerator
var audio_playback: AudioStreamGeneratorPlayback
var audio_clips: Array = []
var audio_templates: Dictionary = {}
var muted := false
var low_energy_pulse_timer := 0.0
var hover_whoosh_cooldown := 0.0
var hover_was_inside := false
var ui_tick_cooldown := 0.0

var music_player: AudioStreamPlayer
var music_generator: AudioStreamGenerator
var music_playback: AudioStreamGeneratorPlayback
var music_time := 0.0
var music_mode := 0
var music_bass_phase := 0.0
var music_arp_phase := 0.0
var music_noise_state := 87654321
var music_noise_low := 0.0
var music_pad_phases := [0.0, 0.0, 0.0, 0.0]
var ring_pentatonic_ratios := [1.0, 1.12246, 1.25992, 1.49831, 1.68179]
var music_bass_roots := [55.0, 43.65, 65.41, 49.0]
var music_bass_pattern := [1.0, 1.0, 2.0, 1.0, 1.0, 1.5, 2.0, 1.0]
var music_arp_notes := [
	[440.0, 523.25, 659.25, 880.0, 659.25, 523.25, 659.25, 880.0],
	[349.23, 440.0, 523.25, 698.46, 523.25, 440.0, 523.25, 698.46],
	[523.25, 659.25, 783.99, 1046.5, 783.99, 659.25, 783.99, 1046.5],
	[392.0, 493.88, 587.33, 783.99, 587.33, 493.88, 587.33, 783.99]
]
var music_pad_notes := [
	[110.0, 164.81, 220.0, 261.63],
	[87.31, 130.81, 174.61, 220.0],
	[130.81, 196.0, 261.63, 329.63],
	[98.0, 146.83, 196.0, 246.94]
]


func _ready() -> void:
	rng.randomize()
	_load_high_score()
	_load_settings()
	_build_sector_palettes()
	_create_shared_resources()
	_build_environment()
	_build_grid()
	_build_horizon()
	_build_ship()
	_build_rivals()
	_build_spark_pool()
	_build_speed_streaks()
	_apply_sector_palette(0)
	_build_camera()
	_build_reticle()
	_build_hud()
	_build_audio()
	_set_state(State.START)
	_update_hud()


func _process(delta: float) -> void:
	var dt := minf(delta, 0.05)
	hover_whoosh_cooldown = maxf(0.0, hover_whoosh_cooldown - dt)
	ui_tick_cooldown = maxf(0.0, ui_tick_cooldown - dt)
	if state == State.PAUSED:
		_update_pause_menu(dt)
		_update_settings_save(dt)
		_fill_music_audio()
		_fill_synth_audio()
		_update_hud()
		return
	_update_ship(dt)
	_update_camera(dt)
	_update_grid(dt)
	_update_flame()
	if state == State.PLAYING:
		if _update_pause_entry(dt):
			_update_hud()
			return
		_update_play(dt)
		if telemetry_enabled:
			_record_telemetry(dt)
		if energy <= 0.0:
			_game_over()
	else:
		_update_hover(dt)
	_update_reticle(dt)
	_update_sparks(dt)
	_update_bomb_explosions(dt)
	_update_speed_streaks(dt)
	_update_flash(dt)
	_update_accessibility_hover(dt)
	_update_telemetry_download_button(dt)
	_update_settings_save(dt)
	_fill_music_audio()
	_fill_synth_audio()
	_update_hud()


func _exit_tree() -> void:
	if settings_dirty:
		_save_high_score()
	audio_clips.clear()
	audio_playback = null
	if synth_player != null:
		synth_player.stop()
	music_playback = null
	if music_player != null:
		music_player.stop()


func _input(event: InputEvent) -> void:
	if event is InputEventKey:
		var key_event := event as InputEventKey
		if key_event.pressed and not key_event.echo:
			if key_event.keycode == KEY_ESCAPE or key_event.keycode == KEY_P:
				if state == State.PLAYING:
					_pause_game()
				elif state == State.PAUSED:
					_resume_game()
			elif key_event.keycode == KEY_T:
				telemetry_enabled = not telemetry_enabled
				telemetry_ui_revealed = true
				if telemetry_enabled:
					telemetry_sample_accumulator = 0.0
				_update_telemetry_label()
			elif key_event.keycode == KEY_M:
				_toggle_mute()


func _create_shared_resources() -> void:
	pillar_mesh = BoxMesh.new()
	pillar_mesh.size = OBSTACLE_SIZE
	var edge_thickness := 0.12
	pillar_edge_vertical_mesh = BoxMesh.new()
	pillar_edge_vertical_mesh.size = Vector3(edge_thickness, OBSTACLE_SIZE.y, edge_thickness)
	pillar_edge_x_mesh = BoxMesh.new()
	pillar_edge_x_mesh.size = Vector3(OBSTACLE_SIZE.x + edge_thickness, edge_thickness, edge_thickness)
	pillar_edge_z_mesh = BoxMesh.new()
	pillar_edge_z_mesh.size = Vector3(edge_thickness, edge_thickness, OBSTACLE_SIZE.z + edge_thickness)
	pillar_warning_mesh = BoxMesh.new()
	pillar_warning_mesh.size = Vector3(OBSTACLE_SIZE.x + 0.16, 0.18, OBSTACLE_SIZE.z + 0.16)

	pillar_edge_material = _make_flat_material(OBSTACLE_ORANGE)
	pillar_warning_material = _make_flat_material(OBSTACLE_ORANGE)

	pillar_dark_material = StandardMaterial3D.new()
	pillar_dark_material.albedo_color = CHARCOAL
	pillar_dark_material.metallic = 0.12
	pillar_dark_material.roughness = 0.86

	powerup_mesh = SphereMesh.new()
	powerup_mesh.radius = 0.52
	powerup_mesh.height = 1.08
	powerup_mesh.radial_segments = 4
	powerup_mesh.rings = 2
	for kind in range(3):
		powerup_materials.append(_make_flat_material(_powerup_color(kind)))

	laser_unit_mesh = BoxMesh.new()
	laser_unit_mesh.size = Vector3.ONE
	laser_beam_material = _make_flat_material(OBSTACLE_ORANGE)
	laser_core_material = _make_flat_material(CHARCOAL)

	blade_bar_mesh = BoxMesh.new()
	blade_bar_mesh.size = Vector3(BLADE_HALF_LENGTH * 2.0, 0.18, 0.22)
	blade_core_mesh = BoxMesh.new()
	blade_core_mesh.size = Vector3(BLADE_HALF_LENGTH * 2.0 * 0.96, 0.07, 0.27)
	blade_hub_mesh = SphereMesh.new()
	blade_hub_mesh.radius = 0.46
	blade_hub_mesh.height = 0.92
	blade_hub_mesh.radial_segments = 16
	blade_hub_mesh.rings = 8
	blade_material = _make_flat_material(OBSTACLE_ORANGE)
	blade_core_material = _make_flat_material(CHARCOAL)

	iris_unit_mesh = BoxMesh.new()
	iris_unit_mesh.size = Vector3.ONE
	iris_rim_mesh = TorusMesh.new()
	iris_rim_mesh.inner_radius = 0.86
	iris_rim_mesh.outer_radius = 1.0
	iris_rim_mesh.rings = 48
	iris_rim_mesh.ring_segments = 8
	iris_inner_rim_mesh = TorusMesh.new()
	iris_inner_rim_mesh.inner_radius = 0.93
	iris_inner_rim_mesh.outer_radius = 1.0
	iris_inner_rim_mesh.rings = 48
	iris_inner_rim_mesh.ring_segments = 6
	iris_wall_material = StandardMaterial3D.new()
	iris_wall_material.albedo_color = CHARCOAL
	iris_wall_material.metallic = 0.12
	iris_wall_material.roughness = 0.86
	iris_rim_material = _make_flat_material(OBSTACLE_ORANGE)
	iris_core_material = _make_flat_material(OBSTACLE_ORANGE)

	well_core_mesh = SphereMesh.new()
	well_core_mesh.radius = 1.15
	well_core_mesh.height = 2.3
	well_core_mesh.radial_segments = 20
	well_core_mesh.rings = 10
	well_halo_mesh = SphereMesh.new()
	well_halo_mesh.radius = 1.7
	well_halo_mesh.height = 3.4
	well_halo_mesh.radial_segments = 20
	well_halo_mesh.rings = 10
	well_core_material = StandardMaterial3D.new()
	well_core_material.albedo_color = Color(0.184314, 0.223529, 0.294118)
	well_core_material.metallic = 0.1
	well_core_material.roughness = 0.88
	well_halo_material = _make_flat_transparent_material(Color(0.290196, 0.352941, 0.458824), 0.2)
	well_ring_meshes = []
	well_ring_materials = []
	var ring_radii := [1.36, 1.76, 2.16]
	var ring_colors := [Color(0.290196, 0.352941, 0.458824), Color(0.356863, 0.431373, 0.54902), Color(0.243137, 0.301961, 0.4)]
	for i in range(ring_radii.size()):
		var torus := TorusMesh.new()
		torus.inner_radius = float(ring_radii[i])
		torus.outer_radius = float(ring_radii[i]) + 0.11
		torus.rings = 36
		torus.ring_segments = 6
		well_ring_meshes.append(torus)
		well_ring_materials.append(_make_flat_material(ring_colors[i]))

	arcade_unit_mesh = BoxMesh.new()
	arcade_unit_mesh.size = Vector3.ONE
	arcade_sphere_mesh = SphereMesh.new()
	arcade_sphere_mesh.radius = 0.5
	arcade_sphere_mesh.height = 1.0
	arcade_sphere_mesh.radial_segments = 16
	arcade_sphere_mesh.rings = 8

	half_blocker_base_material = StandardMaterial3D.new()
	half_blocker_base_material.albedo_color = CHARCOAL
	half_blocker_base_material.metallic = 0.1
	half_blocker_base_material.roughness = 0.86
	half_blocker_warning_material = _make_flat_material(OBSTACLE_ORANGE)
	half_blocker_frame_material = _make_flat_material(OBSTACLE_ORANGE)
	half_blocker_safe_material = _make_flat_material(RING_EMERALD)
	half_blocker_warning_material.disable_fog = true
	half_blocker_frame_material.disable_fog = true
	half_blocker_safe_material.disable_fog = true

	sweeper_beam_material = _make_flat_material(OBSTACLE_ORANGE)
	sweeper_core_material = _make_flat_material(CHARCOAL)
	sweeper_cap_material = _make_flat_material(OBSTACLE_ORANGE)
	sweeper_beam_material.disable_fog = true
	sweeper_core_material.disable_fog = true
	sweeper_cap_material.disable_fog = true

	sliding_gate_base_material = StandardMaterial3D.new()
	sliding_gate_base_material.albedo_color = CHARCOAL
	sliding_gate_base_material.metallic = 0.1
	sliding_gate_base_material.roughness = 0.86
	sliding_gate_frame_material = _make_flat_material(OBSTACLE_ORANGE)
	sliding_gate_warning_material = _make_flat_material(OBSTACLE_ORANGE)
	sliding_gate_guide_material = _make_flat_material(RING_EMERALD)
	sliding_gate_frame_material.disable_fog = true
	sliding_gate_warning_material.disable_fog = true
	sliding_gate_guide_material.disable_fog = true

	statue_stone_material = StandardMaterial3D.new()
	statue_stone_material.albedo_color = Color(0.419608, 0.447059, 0.498039)
	statue_stone_material.roughness = 0.96
	statue_stone_material.metallic = 0.0
	statue_metal_material = StandardMaterial3D.new()
	statue_metal_material.albedo_color = CHARCOAL
	statue_metal_material.metallic = 0.12
	statue_metal_material.roughness = 0.84
	statue_eye_material = _make_flat_material(BOMB_YELLOW)

	bomb_body_material = StandardMaterial3D.new()
	bomb_body_material.albedo_color = BOMB_YELLOW
	bomb_body_material.metallic = 0.0
	bomb_body_material.roughness = 0.9
	bomb_mesh = SphereMesh.new()
	bomb_mesh.radius = 0.62
	bomb_mesh.height = 1.24
	bomb_mesh.radial_segments = 20
	bomb_mesh.rings = 10
	bomb_fuse_mesh = CylinderMesh.new()
	bomb_fuse_mesh.top_radius = 0.07
	bomb_fuse_mesh.bottom_radius = 0.07
	bomb_fuse_mesh.height = 0.7
	bomb_fuse_mesh.radial_segments = 8
	bomb_fuse_mesh.rings = 1
	bomb_band_mesh = TorusMesh.new()
	bomb_band_mesh.inner_radius = 0.55
	bomb_band_mesh.outer_radius = 0.66
	bomb_band_mesh.rings = 16
	bomb_band_mesh.ring_segments = 6


func _make_flat_material(color: Color, _energy: float = 0.0) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(color.r, color.g, color.b, 1.0)
	material.metallic = 0.0
	material.roughness = 0.95
	return material


func _build_sector_palettes() -> void:
	sector_palettes = [
		{
			"floor": TUNNEL_FLOOR,
			"ceiling": TUNNEL_DARK,
			"fog": TUNNEL_DARKEST,
			"streaks": [Color(0.4, 0.459, 0.549), Color(0.325, 0.373, 0.451), Color(0.361, 0.42, 0.51)],
			"banner": RING_CYAN
		},
		{
			"floor": TUNNEL_FLOOR,
			"ceiling": TUNNEL_DARK,
			"fog": TUNNEL_DARKEST,
			"streaks": [Color(0.4, 0.459, 0.549), Color(0.325, 0.373, 0.451), Color(0.361, 0.42, 0.51)],
			"banner": RING_EMERALD
		},
		{
			"floor": TUNNEL_FLOOR,
			"ceiling": TUNNEL_DARK,
			"fog": TUNNEL_DARKEST,
			"streaks": [Color(0.4, 0.459, 0.549), Color(0.325, 0.373, 0.451), Color(0.361, 0.42, 0.51)],
			"banner": BOMB_YELLOW
		},
		{
			"floor": TUNNEL_FLOOR,
			"ceiling": TUNNEL_DARK,
			"fog": TUNNEL_DARKEST,
			"streaks": [Color(0.4, 0.459, 0.549), Color(0.325, 0.373, 0.451), Color(0.361, 0.42, 0.51)],
			"banner": PLAYER_CORAL
		}
	]


func _apply_sector_palette(palette_index: int) -> void:
	if sector_palettes.is_empty():
		return
	var palette: Dictionary = sector_palettes[posmod(palette_index, sector_palettes.size())]
	var floor_color: Color = palette["floor"]
	var ceiling_color: Color = palette["ceiling"]
	if sector_floor_material != null:
		_apply_flat_color(sector_floor_material, floor_color)
	if sector_ceiling_material != null:
		_apply_flat_color(sector_ceiling_material, ceiling_color)
	if world_environment != null and world_environment.environment != null:
		var environment := world_environment.environment
		environment.fog_light_color = palette["fog"]
	var streak_colors: Array = palette["streaks"]
	for i in range(streak_materials.size()):
		var streak_color: Color = streak_colors[i % streak_colors.size()]
		_apply_flat_translucent_color(streak_materials[i], streak_color, 0.0, 0.16)
	for i in range(side_rail_materials.size()):
		var rail_color := CHARCOAL if i == 0 else Color(0.278431, 0.329412, 0.419608)
		_apply_flat_color(side_rail_materials[i], rail_color)
	if sector_banner_label != null:
		var banner_color: Color = palette["banner"]
		sector_banner_label.add_theme_color_override("font_color", banner_color)


func _apply_flat_color(material: StandardMaterial3D, color: Color, _energy: float = 0.0) -> void:
	material.albedo_color = Color(color.r, color.g, color.b, material.albedo_color.a)


func _apply_flat_translucent_color(material: StandardMaterial3D, color: Color, _energy: float = 0.0, alpha: float = 1.0) -> void:
	material.albedo_color = Color(color.r, color.g, color.b, alpha)


func _powerup_name(kind: int) -> String:
	match kind:
		POWERUP_MAGNET:
			return "MAGNET"
		POWERUP_SHIELD:
			return "SHIELD"
		_:
			return "OVERDRIVE"


func _powerup_color(kind: int) -> Color:
	match kind:
		POWERUP_MAGNET:
			return RING_CYAN
		POWERUP_SHIELD:
			return RING_EMERALD
		_:
			return PLAYER_CORAL


func _build_environment() -> void:
	var sky_material := ProceduralSkyMaterial.new()
	sky_material.sky_top_color = TUNNEL_DARKEST
	sky_material.sky_horizon_color = TUNNEL_DARKEST
	sky_material.ground_bottom_color = TUNNEL_DARKEST
	sky_material.ground_horizon_color = TUNNEL_DARKEST
	sky_material.sky_curve = 0.2
	sky_material.sun_angle_max = 12.0
	sky_material.sky_energy_multiplier = 1.0
	var sky := Sky.new()
	sky.sky_material = sky_material

	var environment := Environment.new()
	environment.background_mode = Environment.BG_COLOR
	environment.background_color = TUNNEL_DARKEST
	environment.sky = sky
	environment.ambient_light_source = Environment.AMBIENT_SOURCE_COLOR
	environment.ambient_light_color = Color(0.62, 0.68, 0.78)
	environment.ambient_light_energy = 0.55
	environment.tonemap_mode = Environment.TONE_MAPPER_FILMIC
	environment.tonemap_exposure = 0.9
	environment.glow_enabled = false
	environment.fog_enabled = true
	environment.fog_light_color = TUNNEL_DARKEST
	environment.fog_density = 0.0015
	environment.fog_sky_affect = 0.0

	world_environment = WorldEnvironment.new()
	world_environment.name = "FlatMatteTunnelEnvironment"
	world_environment.environment = environment
	add_child(world_environment)

	var key_light := DirectionalLight3D.new()
	key_light.name = "SoftKeyLight"
	key_light.rotation_degrees = Vector3(-54.0, -35.0, 0.0)
	key_light.light_color = Color(0.94, 0.96, 1.0)
	key_light.light_energy = 0.85
	key_light.shadow_enabled = true
	key_light.shadow_bias = 0.035
	key_light.shadow_normal_bias = 1.0
	key_light.directional_shadow_max_distance = 150.0
	add_child(key_light)

	var fill_light := DirectionalLight3D.new()
	fill_light.name = "SlateFillLight"
	fill_light.rotation_degrees = Vector3(-24.0, 145.0, 0.0)
	fill_light.light_color = Color(0.74, 0.8, 0.9)
	fill_light.light_energy = 0.25
	fill_light.shadow_enabled = false
	add_child(fill_light)


func _build_grid() -> void:
	grid_root = Node3D.new()
	grid_root.name = "LabRunway"
	add_child(grid_root)
	grid_segments.clear()
	side_rail_materials.clear()

	track_floor_material = StandardMaterial3D.new()
	track_floor_material.albedo_color = TUNNEL_FLOOR
	track_floor_material.roughness = 0.96
	track_floor_material.metallic = 0.0

	track_seam_material = StandardMaterial3D.new()
	track_seam_material.albedo_color = CHARCOAL
	track_seam_material.roughness = 0.94
	track_seam_material.metallic = 0.0

	track_lane_material = _make_flat_material(CHARCOAL)
	track_curb_yellow_material = _make_flat_material(OBSTACLE_ORANGE)
	track_curb_dark_material = StandardMaterial3D.new()
	track_curb_dark_material.albedo_color = CHARCOAL
	track_curb_dark_material.roughness = 0.94
	track_curb_dark_material.metallic = 0.0

	track_wall_material = StandardMaterial3D.new()
	track_wall_material.albedo_color = TUNNEL_DARK
	track_wall_material.roughness = 0.96
	track_wall_material.metallic = 0.0

	track_panel_material = StandardMaterial3D.new()
	track_panel_material.albedo_color = CHARCOAL
	track_panel_material.roughness = 0.92
	track_panel_material.metallic = 0.0

	track_pillar_material = StandardMaterial3D.new()
	track_pillar_material.albedo_color = CHARCOAL
	track_pillar_material.roughness = 0.94
	track_pillar_material.metallic = 0.0

	track_beam_material = StandardMaterial3D.new()
	track_beam_material.albedo_color = CHARCOAL
	track_beam_material.roughness = 0.94
	track_beam_material.metallic = 0.0

	track_light_material = _make_flat_material(Color(0.541176, 0.596078, 0.682353))

	sector_floor_material = _make_flat_material(TUNNEL_FLOOR)
	sector_ceiling_material = _make_flat_material(TUNNEL_DARK)
	var low_rail_material := _make_flat_material(CHARCOAL)
	var high_rail_material := _make_flat_material(Color(0.278431, 0.329412, 0.419608))
	side_rail_materials.append(low_rail_material)
	side_rail_materials.append(high_rail_material)

	var lane_boundary_x := TRACK_WIDTH / 6.0
	for i in range(GRID_COUNT):
		var module := Node3D.new()
		module.name = "TrackModule%02d" % i
		module.position = Vector3(0.0, 0.0, TRACK_START_Z + float(i) * GRID_SPACING)
		grid_root.add_child(module)
		grid_segments.append(module)

		_add_arcade_box(
			module,
			Vector3(TRACK_WIDTH, TRACK_FLOOR_THICKNESS, GRID_SPACING + 0.04),
			Vector3(0.0, TRACK_FLOOR_Y - TRACK_FLOOR_THICKNESS * 0.5, 0.0),
			track_floor_material,
			"RunwayFloor"
		)
		_add_arcade_box(
			module,
			Vector3(TRACK_WIDTH, 0.035, 0.14),
			Vector3(0.0, TRACK_FLOOR_Y + 0.02, GRID_SPACING * 0.5),
			track_seam_material,
			"FloorSeam"
		)

		for stripe_sign in [-1.0, 1.0]:
			_add_arcade_box(
				module,
				Vector3(0.2, 0.04, GRID_SPACING - 0.9),
				Vector3(float(stripe_sign) * lane_boundary_x, TRACK_FLOOR_Y + 0.04, 0.0),
				track_lane_material,
				"LaneStripe"
			)
			_add_arcade_box(
				module,
				Vector3(0.26, 0.05, GRID_SPACING - 0.5),
				Vector3(float(stripe_sign) * 10.55, TRACK_FLOOR_Y + 0.045, 0.0),
				sector_floor_material,
				"LaneEdgeGlow"
			)

		for curb_sign in [-1.0, 1.0]:
			for j in range(5):
				var curb_material := track_curb_yellow_material if (i * 5 + j) % 2 == 0 else track_curb_dark_material
				_add_arcade_box(
					module,
					Vector3(0.82, 0.4, 1.45),
					Vector3(float(curb_sign) * (SIDE_WALL_X - 0.48), TRACK_FLOOR_Y + 0.2, -3.2 + float(j) * 1.6),
					curb_material,
					"HazardCurb"
				)

		for wall_sign in [-1.0, 1.0]:
			var sign_x := float(wall_sign)
			_add_arcade_box(
				module,
				Vector3(0.62, 12.2, GRID_SPACING),
				Vector3(sign_x * (SIDE_WALL_X + 0.32), 0.0, 0.0),
				track_wall_material,
				"LabWall"
			)
			_add_arcade_box(
				module,
				Vector3(0.1, 11.8, 0.28),
				Vector3(sign_x * (SIDE_WALL_X + 0.01), 0.0, 0.0),
				track_panel_material,
				"WallPanelJoint"
			)
			_add_arcade_box(
				module,
				Vector3(0.1, 0.22, GRID_SPACING - 0.5),
				Vector3(sign_x * (SIDE_WALL_X - 0.03), -4.5, 0.0),
				side_rail_materials[0],
				"WallRailLow"
			)
			_add_arcade_box(
				module,
				Vector3(0.1, 0.22, GRID_SPACING - 0.5),
				Vector3(sign_x * (SIDE_WALL_X - 0.03), 3.6, 0.0),
				side_rail_materials[1],
				"WallRailHigh"
			)
			_add_arcade_box(
				module,
				Vector3(0.09, 0.42, GRID_SPACING - 0.3),
				Vector3(sign_x * (SIDE_WALL_X - 0.04), -5.62, 0.0),
				track_curb_yellow_material,
				"WallBaseHazard"
			)

		if i % 2 == 0:
			for pillar_sign in [-1.0, 1.0]:
				var pillar_sign_x := float(pillar_sign)
				var pillar_x := pillar_sign_x * (SIDE_WALL_X + 0.3)
				_add_arcade_box(
					module,
					Vector3(1.1, 12.6, 1.2),
					Vector3(pillar_x, 0.0, 0.0),
					track_pillar_material,
					"LabPillar"
				)
				_add_arcade_box(
					module,
					Vector3(0.12, 10.8, 0.22),
					Vector3(pillar_sign_x * (SIDE_WALL_X - 0.52), 0.0, 0.0),
					side_rail_materials[1],
					"PillarAccent"
				)
				_add_arcade_box(
					module,
					Vector3(1.14, 0.5, 1.24),
					Vector3(pillar_x, -5.0, 0.0),
					track_curb_yellow_material,
					"PillarHazardBand"
				)
			_add_arcade_box(
				module,
				Vector3(TRACK_WIDTH + 2.2, 0.55, 0.68),
				Vector3(0.0, 5.95, 0.0),
				track_beam_material,
				"OverheadBeam"
			)
			for light_x in [-8.0, 0.0, 8.0]:
				_add_arcade_box(
					module,
					Vector3(2.4, 0.18, 0.42),
					Vector3(float(light_x), 5.56, 0.0),
					track_light_material,
					"BeamLight"
				)


func _make_flat_transparent_material(color: Color, alpha: float, _energy: float = 0.0) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	material.cull_mode = BaseMaterial3D.CULL_DISABLED
	material.disable_fog = true
	material.albedo_color = Color(color.r, color.g, color.b, alpha)
	material.roughness = 1.0
	return material


func _build_horizon() -> void:
	horizon_root = Node3D.new()
	horizon_root.name = "RunwayHorizonMist"
	add_child(horizon_root)
	horizon_halo_materials.clear()
	horizon_sun_material = null


func _build_ship() -> void:
	ship = Node3D.new()
	ship.name = "PlayerShip"
	add_child(ship)

	var hull_material := StandardMaterial3D.new()
	hull_material.albedo_color = Color(0.96, 0.97, 0.98)
	hull_material.metallic = 0.0
	hull_material.roughness = 0.9

	var accent_material := _make_flat_material(PLAYER_CORAL)
	var coral_material := _make_flat_material(PLAYER_CORAL)

	var body := MeshInstance3D.new()
	body.name = "Fuselage"
	var prism := PrismMesh.new()
	prism.size = Vector3(0.66, 2.5, 0.3)
	prism.left_to_right = 0.5
	body.mesh = prism
	body.material_override = hull_material
	body.rotation_degrees.x = -90.0
	ship.add_child(body)

	var nose := MeshInstance3D.new()
	nose.name = "NoseCone"
	var nose_mesh := CylinderMesh.new()
	nose_mesh.top_radius = 0.012
	nose_mesh.bottom_radius = 0.2
	nose_mesh.height = 1.0
	nose_mesh.radial_segments = 12
	nose.mesh = nose_mesh
	nose.material_override = hull_material
	nose.rotation_degrees.x = -90.0
	nose.position = Vector3(0.0, 0.0, -1.56)
	ship.add_child(nose)

	var wing_right_mesh := PrismMesh.new()
	wing_right_mesh.size = Vector3(1.95, 1.55, 0.075)
	wing_right_mesh.left_to_right = 0.0
	var wing_right := MeshInstance3D.new()
	wing_right.name = "WingRight"
	wing_right.mesh = wing_right_mesh
	wing_right.material_override = hull_material
	wing_right.rotation_degrees.x = -90.0
	wing_right.position = Vector3(0.95, -0.03, 0.12)
	ship.add_child(wing_right)

	var wing_left_mesh := PrismMesh.new()
	wing_left_mesh.size = Vector3(1.95, 1.55, 0.075)
	wing_left_mesh.left_to_right = 1.0
	var wing_left := MeshInstance3D.new()
	wing_left.name = "WingLeft"
	wing_left.mesh = wing_left_mesh
	wing_left.material_override = hull_material
	wing_left.rotation_degrees.x = -90.0
	wing_left.position = Vector3(-0.95, -0.03, 0.12)
	ship.add_child(wing_left)

	var trim_mesh := BoxMesh.new()
	trim_mesh.size = Vector3(2.02, 0.035, 0.075)
	var trim_right := MeshInstance3D.new()
	trim_right.name = "WingTrimRight"
	trim_right.mesh = trim_mesh
	trim_right.material_override = accent_material
	trim_right.position = Vector3(0.95, 0.018, 0.12)
	trim_right.rotation_degrees.y = -38.5
	ship.add_child(trim_right)

	var trim_left := MeshInstance3D.new()
	trim_left.name = "WingTrimLeft"
	trim_left.mesh = trim_mesh
	trim_left.material_override = accent_material
	trim_left.position = Vector3(-0.95, 0.018, 0.12)
	trim_left.rotation_degrees.y = 38.5
	ship.add_child(trim_left)

	var tip_mesh := BoxMesh.new()
	tip_mesh.size = Vector3(0.14, 0.075, 0.34)
	var tip_light_mesh := SphereMesh.new()
	tip_light_mesh.radius = 0.065
	tip_light_mesh.height = 0.13
	tip_light_mesh.radial_segments = 8
	tip_light_mesh.rings = 4
	for sx in [-1.0, 1.0]:
		var tip := MeshInstance3D.new()
		tip.name = "Wingtip"
		tip.mesh = tip_mesh
		tip.material_override = hull_material
		tip.position = Vector3(sx * 1.82, -0.02, 0.82)
		ship.add_child(tip)
		var tip_light := MeshInstance3D.new()
		tip_light.name = "WingtipLight"
		tip_light.mesh = tip_light_mesh
		tip_light.material_override = coral_material
		tip_light.position = Vector3(sx * 1.82, 0.02, 0.98)
		ship.add_child(tip_light)

	var canopy_material := StandardMaterial3D.new()
	canopy_material.albedo_color = Color(0.06, 0.075, 0.1)
	canopy_material.metallic = 0.0
	canopy_material.roughness = 0.86

	var canopy := MeshInstance3D.new()
	canopy.name = "Canopy"
	var canopy_mesh := SphereMesh.new()
	canopy_mesh.radius = 0.2
	canopy_mesh.height = 0.24
	canopy_mesh.radial_segments = 18
	canopy_mesh.rings = 8
	canopy.mesh = canopy_mesh
	canopy.material_override = canopy_material
	canopy.position = Vector3(0.0, 0.17, -0.34)
	canopy.scale = Vector3(0.78, 0.52, 1.62)
	ship.add_child(canopy)

	var frame_material := _make_flat_material(CHARCOAL)
	var frame_mesh := BoxMesh.new()
	frame_mesh.size = Vector3(0.035, 0.035, 0.88)
	for sx in [-1.0, 1.0]:
		var frame := MeshInstance3D.new()
		frame.name = "CanopyFrame"
		frame.mesh = frame_mesh
		frame.material_override = frame_material
		frame.position = Vector3(sx * 0.14, 0.26, -0.34)
		ship.add_child(frame)

	var engine_dark_material := StandardMaterial3D.new()
	engine_dark_material.albedo_color = CHARCOAL
	engine_dark_material.metallic = 0.1
	engine_dark_material.roughness = 0.86

	engine_core_material = _make_flat_material(PLAYER_CORAL)
	engine_trail_materials.clear()
	var trail_mesh := BoxMesh.new()
	trail_mesh.size = Vector3.ONE
	var trail_alpha := [0.62, 0.46, 0.3, 0.18]
	for i in range(4):
		var trail_color := PLAYER_CORAL.lerp(Color(0.96, 0.56, 0.49), float(i) / 3.0)
		var trail_material := _make_flat_transparent_material(trail_color, float(trail_alpha[i]))
		engine_trail_materials.append(trail_material)

	var nozzle_mesh := CylinderMesh.new()
	nozzle_mesh.top_radius = 0.16
	nozzle_mesh.bottom_radius = 0.125
	nozzle_mesh.height = 0.46
	nozzle_mesh.radial_segments = 12
	var flame_mesh := CylinderMesh.new()
	flame_mesh.top_radius = 0.015
	flame_mesh.bottom_radius = 0.13
	flame_mesh.height = 1.0
	flame_mesh.radial_segments = 10
	var core_mesh := CylinderMesh.new()
	core_mesh.top_radius = 0.11
	core_mesh.bottom_radius = 0.11
	core_mesh.height = 0.14
	core_mesh.radial_segments = 12

	engine_exhausts.clear()
	for sx in [-0.46, 0.46]:
		var nozzle := MeshInstance3D.new()
		nozzle.name = "EngineNozzle"
		nozzle.mesh = nozzle_mesh
		nozzle.material_override = engine_dark_material
		nozzle.rotation_degrees.x = 90.0
		nozzle.position = Vector3(sx, 0.0, 1.02)
		ship.add_child(nozzle)

		var core := MeshInstance3D.new()
		core.name = "EngineCore"
		core.mesh = core_mesh
		core.material_override = engine_core_material
		core.rotation_degrees.x = 90.0
		core.position = Vector3(sx, 0.0, 1.25)
		ship.add_child(core)

		var flame := MeshInstance3D.new()
		flame.name = "EngineFlame"
		flame.mesh = flame_mesh
		flame.material_override = engine_core_material
		flame.rotation_degrees.x = 90.0
		flame.position = Vector3(sx, 0.0, 1.78)
		ship.add_child(flame)

		var segments: Array = []
		for stream in [-1.0, 1.0]:
			for i in range(4):
				var segment := MeshInstance3D.new()
				segment.name = "ExhaustTrail"
				segment.mesh = trail_mesh
				segment.material_override = engine_trail_materials[i]
				var stagger := 1.36 + float(i) * 0.34
				segment.position = Vector3(sx + stream * 0.075, 0.0, stagger)
				var width := 0.085 - float(i) * 0.012
				segment.scale = Vector3(width, 0.045, 0.34)
				ship.add_child(segment)
				segments.append(segment)
		engine_exhausts.append({
			"flame": flame,
			"core": core,
			"segments": segments
		})



func _make_rival_hull_material(_accent: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.82, 0.85, 0.89)
	material.metallic = 0.0
	material.roughness = 0.92
	return material


func _make_rival_canopy_material(_accent: Color) -> StandardMaterial3D:
	var material := StandardMaterial3D.new()
	material.albedo_color = Color(0.06, 0.075, 0.1)
	material.metallic = 0.0
	material.roughness = 0.9
	return material


func _add_rival_mesh(
	parent: Node3D,
	mesh: Mesh,
	material: Material,
	mesh_position: Vector3,
	rotation_deg: Vector3 = Vector3.ZERO
) -> MeshInstance3D:
	var part := MeshInstance3D.new()
	part.mesh = mesh
	part.material_override = material
	part.position = mesh_position
	part.rotation_degrees = rotation_deg
	parent.add_child(part)
	return part


func _make_rival_flame(parent: Node3D, glow_material: Material, flame_position: Vector3, radius: float, length: float) -> MeshInstance3D:
	var flame_mesh := CylinderMesh.new()
	flame_mesh.top_radius = 0.015
	flame_mesh.bottom_radius = radius
	flame_mesh.height = length
	flame_mesh.radial_segments = 10
	var flame := MeshInstance3D.new()
	flame.name = "RivalFlame"
	flame.mesh = flame_mesh
	flame.material_override = glow_material
	flame.rotation_degrees.x = 90.0
	flame.position = flame_position
	parent.add_child(flame)
	return flame


func _make_rival_trail_material(glow_color: Color) -> StandardMaterial3D:
	return _make_flat_transparent_material(glow_color, 0.18)


func _add_rival_trails(
	parent: Node3D,
	trail_mesh: BoxMesh,
	trail_material: StandardMaterial3D,
	flame_position: Vector3,
	radius: float,
	trails: Array
) -> void:
	for i in range(3):
		var segment := MeshInstance3D.new()
		segment.name = "RivalThrusterTrail"
		segment.mesh = trail_mesh
		segment.material_override = trail_material
		var base_width := radius * (1.7 - 0.3 * float(i))
		var base_length := 0.54 - 0.07 * float(i)
		var base_pos := flame_position + Vector3(0.0, 0.0, 0.56 + 0.5 * float(i))
		segment.position = base_pos
		segment.scale = Vector3(base_width, base_width * 0.46, base_length)
		parent.add_child(segment)
		trails.append({
			"node": segment,
			"base_pos": base_pos,
			"base_width": base_width,
			"base_length": base_length,
			"index": i
		})


func _create_rival_ship(rival_index: int, accent: Color, glow_color: Color) -> Dictionary:
	var ship := Node3D.new()
	var hull := _make_rival_hull_material(accent)
	var canopy_material := _make_rival_canopy_material(accent)
	var neon := _make_flat_material(accent)
	var glow := _make_flat_material(glow_color)
	var trail_material := _make_rival_trail_material(glow_color)
	var trail_mesh := BoxMesh.new()
	trail_mesh.size = Vector3.ONE
	var flames: Array = []
	var trails: Array = []

	var fuselage_mesh := PrismMesh.new()
	fuselage_mesh.size = Vector3(0.58, 1.95, 0.27)
	fuselage_mesh.left_to_right = 0.5
	_add_rival_mesh(ship, fuselage_mesh, hull, Vector3(0.0, 0.0, 0.12), Vector3(-90.0, 0.0, 0.0))

	var nose_mesh := CylinderMesh.new()
	nose_mesh.top_radius = 0.015
	nose_mesh.bottom_radius = 0.135
	nose_mesh.height = 0.95
	nose_mesh.radial_segments = 10
	_add_rival_mesh(ship, nose_mesh, hull, Vector3(0.0, 0.0, -1.05), Vector3(-90.0, 0.0, 0.0))

	var canopy_mesh := SphereMesh.new()
	canopy_mesh.radius = 0.17
	canopy_mesh.height = 0.2
	canopy_mesh.radial_segments = 14
	canopy_mesh.rings = 8
	var canopy := _add_rival_mesh(ship, canopy_mesh, canopy_material, Vector3(0.0, 0.14, -0.14))
	canopy.scale = Vector3(0.8, 0.55, 1.55)

	if rival_index == 0:
		ship.name = "RivalShipAce"
		ship.scale = Vector3.ONE * 1.12
		var wing_mesh := BoxMesh.new()
		wing_mesh.size = Vector3(0.95, 0.055, 0.62)
		_add_rival_mesh(ship, wing_mesh, hull, Vector3(-0.58, -0.02, 0.28), Vector3(0.0, 24.0, 0.0))
		_add_rival_mesh(ship, wing_mesh, hull, Vector3(0.58, -0.02, 0.28), Vector3(0.0, -24.0, 0.0))

		var strip_mesh := BoxMesh.new()
		strip_mesh.size = Vector3(0.07, 0.035, 0.46)
		_add_rival_mesh(ship, strip_mesh, neon, Vector3(-0.62, 0.02, 0.2), Vector3(0.0, 24.0, 0.0))
		_add_rival_mesh(ship, strip_mesh, neon, Vector3(0.62, 0.02, 0.2), Vector3(0.0, -24.0, 0.0))

		var fin_mesh := BoxMesh.new()
		fin_mesh.size = Vector3(0.055, 0.32, 0.42)
		_add_rival_mesh(ship, fin_mesh, neon, Vector3(-0.32, 0.18, 0.72), Vector3(-14.0, -12.0, 18.0))
		_add_rival_mesh(ship, fin_mesh, neon, Vector3(0.32, 0.18, 0.72), Vector3(-14.0, 12.0, -18.0))

		var engine_mesh := CylinderMesh.new()
		engine_mesh.top_radius = 0.17
		engine_mesh.bottom_radius = 0.15
		engine_mesh.height = 0.36
		engine_mesh.radial_segments = 12
		_add_rival_mesh(ship, engine_mesh, glow, Vector3(0.0, 0.0, 1.06), Vector3(90.0, 0.0, 0.0))
		flames.append(_make_rival_flame(ship, glow, Vector3(0.0, 0.0, 1.55), 0.16, 0.85))
		_add_rival_trails(ship, trail_mesh, trail_material, Vector3(0.0, 0.0, 1.55), 0.16, trails)
	elif rival_index == 1:
		ship.name = "RivalShipCruiser"
		ship.scale = Vector3.ONE * 0.92
		var main_wing_mesh := BoxMesh.new()
		main_wing_mesh.size = Vector3(2.3, 0.065, 0.62)
		_add_rival_mesh(ship, main_wing_mesh, hull, Vector3(0.0, -0.02, 0.22))

		var outer_wing_mesh := BoxMesh.new()
		outer_wing_mesh.size = Vector3(0.9, 0.055, 0.48)
		_add_rival_mesh(ship, outer_wing_mesh, hull, Vector3(-1.28, -0.02, 0.34), Vector3(0.0, 14.0, 0.0))
		_add_rival_mesh(ship, outer_wing_mesh, hull, Vector3(1.28, -0.02, 0.34), Vector3(0.0, -14.0, 0.0))

		var canard_mesh := BoxMesh.new()
		canard_mesh.size = Vector3(0.72, 0.05, 0.24)
		_add_rival_mesh(ship, canard_mesh, neon, Vector3(-0.52, 0.0, -0.62), Vector3(0.0, -20.0, 0.0))
		_add_rival_mesh(ship, canard_mesh, neon, Vector3(0.52, 0.0, -0.62), Vector3(0.0, 20.0, 0.0))

		var strip_mesh := BoxMesh.new()
		strip_mesh.size = Vector3(0.68, 0.035, 0.48)
		_add_rival_mesh(ship, strip_mesh, glow, Vector3(-1.12, 0.018, 0.26), Vector3(0.0, 14.0, 0.0))
		_add_rival_mesh(ship, strip_mesh, glow, Vector3(1.12, 0.018, 0.26), Vector3(0.0, -14.0, 0.0))

		var fin_mesh := BoxMesh.new()
		fin_mesh.size = Vector3(0.055, 0.42, 0.48)
		_add_rival_mesh(ship, fin_mesh, neon, Vector3(-0.58, 0.2, 0.72), Vector3(-12.0, 0.0, 18.0))
		_add_rival_mesh(ship, fin_mesh, neon, Vector3(0.58, 0.2, 0.72), Vector3(-12.0, 0.0, -18.0))

		var engine_mesh := CylinderMesh.new()
		engine_mesh.top_radius = 0.15
		engine_mesh.bottom_radius = 0.13
		engine_mesh.height = 0.5
		engine_mesh.radial_segments = 12
		for sx in [-0.45, 0.45]:
			_add_rival_mesh(ship, engine_mesh, glow, Vector3(sx, 0.0, 0.92), Vector3(90.0, 0.0, 0.0))
			flames.append(_make_rival_flame(ship, glow, Vector3(sx, 0.0, 1.35), 0.15, 0.8))
			_add_rival_trails(ship, trail_mesh, trail_material, Vector3(sx, 0.0, 1.35), 0.15, trails)
	else:
		ship.name = "RivalShipDash"
		ship.scale = Vector3.ONE * 1.08
		var side_hull_mesh := PrismMesh.new()
		side_hull_mesh.size = Vector3(0.32, 2.05, 0.23)
		side_hull_mesh.left_to_right = 0.5
		_add_rival_mesh(ship, side_hull_mesh, hull, Vector3(-0.34, 0.0, 0.05), Vector3(-90.0, 0.0, 0.0))
		_add_rival_mesh(ship, side_hull_mesh, hull, Vector3(0.34, 0.0, 0.05), Vector3(-90.0, 0.0, 0.0))

		var side_nose_mesh := CylinderMesh.new()
		side_nose_mesh.top_radius = 0.012
		side_nose_mesh.bottom_radius = 0.09
		side_nose_mesh.height = 0.8
		side_nose_mesh.radial_segments = 8
		_add_rival_mesh(ship, side_nose_mesh, hull, Vector3(-0.34, 0.0, -1.0), Vector3(-90.0, 0.0, 0.0))
		_add_rival_mesh(ship, side_nose_mesh, hull, Vector3(0.34, 0.0, -1.0), Vector3(-90.0, 0.0, 0.0))

		var pod_mesh := BoxMesh.new()
		pod_mesh.size = Vector3(0.48, 0.26, 0.95)
		_add_rival_mesh(ship, pod_mesh, hull, Vector3(0.0, 0.03, 0.05))

		var bridge_mesh := BoxMesh.new()
		bridge_mesh.size = Vector3(0.98, 0.06, 0.42)
		_add_rival_mesh(ship, bridge_mesh, hull, Vector3(0.0, 0.02, 0.36))

		var wing_mesh := BoxMesh.new()
		wing_mesh.size = Vector3(0.9, 0.055, 0.42)
		_add_rival_mesh(ship, wing_mesh, hull, Vector3(-0.94, 0.0, 0.48), Vector3(0.0, 22.0, 0.0))
		_add_rival_mesh(ship, wing_mesh, hull, Vector3(0.94, 0.0, 0.48), Vector3(0.0, -22.0, 0.0))

		var hull_strip_mesh := BoxMesh.new()
		hull_strip_mesh.size = Vector3(0.055, 0.035, 1.12)
		_add_rival_mesh(ship, hull_strip_mesh, glow, Vector3(-0.51, 0.06, 0.0))
		_add_rival_mesh(ship, hull_strip_mesh, glow, Vector3(0.51, 0.06, 0.0))

		var bridge_strip_mesh := BoxMesh.new()
		bridge_strip_mesh.size = Vector3(0.72, 0.035, 0.07)
		_add_rival_mesh(ship, bridge_strip_mesh, neon, Vector3(0.0, 0.06, 0.17))

		var fin_mesh := BoxMesh.new()
		fin_mesh.size = Vector3(0.055, 0.38, 0.4)
		_add_rival_mesh(ship, fin_mesh, neon, Vector3(-1.32, 0.16, 0.55), Vector3(0.0, 0.0, 16.0))
		_add_rival_mesh(ship, fin_mesh, neon, Vector3(1.32, 0.16, 0.55), Vector3(0.0, 0.0, -16.0))

		var engine_mesh := CylinderMesh.new()
		engine_mesh.top_radius = 0.13
		engine_mesh.bottom_radius = 0.11
		engine_mesh.height = 0.42
		engine_mesh.radial_segments = 10
		for sx in [-0.34, 0.34]:
			_add_rival_mesh(ship, engine_mesh, glow, Vector3(sx, 0.0, 1.03), Vector3(90.0, 0.0, 0.0))
			flames.append(_make_rival_flame(ship, glow, Vector3(sx, 0.0, 1.48), 0.13, 0.78))
			_add_rival_trails(ship, trail_mesh, trail_material, Vector3(sx, 0.0, 1.48), 0.13, trails)
		_add_rival_mesh(ship, engine_mesh, glow, Vector3(0.0, 0.03, 0.62), Vector3(90.0, 0.0, 0.0))
		flames.append(_make_rival_flame(ship, glow, Vector3(0.0, 0.03, 1.02), 0.11, 0.62))
		_add_rival_trails(ship, trail_mesh, trail_material, Vector3(0.0, 0.03, 1.02), 0.11, trails)

	var canopy_mesh_instance := canopy
	canopy_mesh_instance.name = "Canopy"

	return {
		"node": ship,
		"flames": flames,
		"trails": trails,
		"trail_material": trail_material,
		"neon_material": neon,
		"glow_material": glow
	}


func _build_rivals() -> void:
	rival_root = Node3D.new()
	rival_root.name = "RivalRacers"
	rival_root.visible = false
	add_child(rival_root)

	var configs: Array = [
		{
			"name": "ACE",
			"pos": Vector2(-3.3, 1.05),
			"home_lead": 7.0,
			"steer_speed": 6.4,
			"wobble": Vector2(1.2, 0.85),
			"wobble_freq": Vector2(2.8, 2.2),
			"phase": 0.35,
			"pace_factor": 0.97,
			"burst_interval": 4.5,
			"burst_duration": 1.25,
			"burst_factor": 1.22,
			"burst_delay": 2.2,
			"color": RING_CYAN,
			"glow": RING_CYAN
		},
		{
			"name": "CRUISER",
			"pos": Vector2(2.9, -0.85),
			"home_lead": 11.0,
			"steer_speed": 4.9,
			"wobble": Vector2(1.5, 1.15),
			"wobble_freq": Vector2(2.3, 1.8),
			"phase": 1.65,
			"pace_factor": 1.03,
			"burst_interval": 0.0,
			"burst_duration": 0.0,
			"burst_factor": 1.0,
			"burst_delay": 0.0,
			"color": RING_EMERALD,
			"glow": RING_EMERALD
		},
		{
			"name": "DASH",
			"pos": Vector2(0.35, 0.9),
			"home_lead": 15.0,
			"steer_speed": 7.4,
			"wobble": Vector2(1.05, 0.85),
			"wobble_freq": Vector2(3.4, 2.8),
			"phase": 2.85,
			"pace_factor": 0.92,
			"burst_interval": 3.0,
			"burst_duration": 0.8,
			"burst_factor": 1.32,
			"burst_delay": 1.2,
			"color": OBSTACLE_ORANGE,
			"glow": OBSTACLE_ORANGE
		}
	]

	for i in range(configs.size()):
		var config: Dictionary = configs[i]
		var accent: Color = config["color"]
		var glow_color: Color = config["glow"]
		var ship_parts := _create_rival_ship(i, accent, glow_color)
		var ship_node: Node3D = ship_parts["node"]
		rival_root.add_child(ship_node)
		var start_pos: Vector2 = config["pos"]
		var home_lead := float(config["home_lead"])
		rivals.append({
			"name": String(config["name"]),
			"node": ship_node,
			"flames": ship_parts["flames"],
			"trails": ship_parts["trails"],
			"trail_material": ship_parts["trail_material"],
			"accent_material": ship_parts["neon_material"],
			"glow_material": ship_parts["glow_material"],
			"accent": accent,
			"start_pos": start_pos,
			"pos": start_pos,
			"home_lead": home_lead,
			"steer_speed": float(config["steer_speed"]),
			"wobble": config["wobble"],
			"wobble_freq": config["wobble_freq"],
			"phase": float(config["phase"]),
			"pace_factor": float(config["pace_factor"]),
			"burst_interval": float(config["burst_interval"]),
			"burst_duration": float(config["burst_duration"]),
			"burst_factor": float(config["burst_factor"]),
			"burst_delay": float(config["burst_delay"]),
			"burst_timer": 0.0,
			"burst_cooldown": float(config["burst_delay"]),
			"hit_flash_timer": 0.0,
			"hit_wobble_timer": 0.0,
			"reaction_delay": rng.randf_range(RIVAL_REACTION_TIME_MIN, RIVAL_REACTION_TIME_MAX),
			"hazard_seen": {},
			"rubber_band": 0.0,
			"steer_velocity": Vector2.ZERO,
			"oversteer_timer": 0.0,
			"oversteer_cooldown": rng.randf_range(2.4, 6.0),
			"oversteer_sign": 1.0,
			"progress": home_lead,
			"z": -home_lead,
			"energy": RIVAL_MAX_ENERGY,
			"eliminated": false,
			"boost_timer": 0.0,
			"slow_timer": 0.0,
			"current_speed": 0.0,
			"rings_passed": 0,
			"rings_missed": 0,
			"obstacles_hit": 0,
			"tag": null
		})
	_reset_rivals()


func _reset_rivals() -> void:
	player_progress = 0.0
	for entry in rivals:
		var start_pos: Vector2 = entry["start_pos"]
		var home_lead := float(entry["home_lead"])
		entry["pos"] = start_pos
		entry["progress"] = home_lead
		entry["z"] = -home_lead
		entry["energy"] = RIVAL_MAX_ENERGY
		entry["eliminated"] = false
		entry["boost_timer"] = 0.0
		entry["slow_timer"] = 0.0
		entry["burst_timer"] = 0.0
		entry["burst_cooldown"] = float(entry["burst_delay"])
		entry["hit_flash_timer"] = 0.0
		entry["hit_wobble_timer"] = 0.0
		entry["hazard_seen"] = {}
		entry["rubber_band"] = 0.0
		entry["steer_velocity"] = Vector2.ZERO
		entry["oversteer_timer"] = 0.0
		entry["oversteer_cooldown"] = rng.randf_range(2.4, 6.0)
		entry["oversteer_sign"] = 1.0
		entry["current_speed"] = 0.0
		entry["rings_passed"] = 0
		entry["rings_missed"] = 0
		entry["obstacles_hit"] = 0
		var ship_node: Node3D = entry["node"]
		ship_node.position = Vector3(start_pos.x, start_pos.y, -home_lead)
		ship_node.rotation = Vector3.ZERO
		ship_node.visible = true
		var tag: Control = entry["tag"]
		if tag != null:
			tag.visible = false
		var flames: Array = entry["flames"]
		for flame in flames:
			var flame_node: MeshInstance3D = flame
			flame_node.scale = Vector3.ONE
		var trails: Array = entry["trails"]
		for trail_data in trails:
			var trail_node: MeshInstance3D = trail_data["node"]
			var width := float(trail_data["base_width"])
			trail_node.scale = Vector3(width, width * 0.46, float(trail_data["base_length"]))


func _build_camera() -> void:
	camera = Camera3D.new()
	camera.name = "ChaseCamera"
	camera.position = camera_base_pos
	camera.fov = BASE_FOV
	camera.near = 0.08
	camera.far = 400.0
	add_child(camera)
	camera.current = true
	camera.look_at(Vector3(0.0, 0.5, -10.0), Vector3.UP)


func _build_spark_pool() -> void:
	var spark_root := Node3D.new()
	spark_root.name = "SparkBursts"
	add_child(spark_root)

	spark_mesh = BoxMesh.new()
	spark_mesh.size = Vector3(0.095, 0.095, 0.095)

	var colors: Array[Color] = [
		RING_CYAN,
		BOMB_YELLOW,
		PLAYER_CORAL,
		RING_EMERALD,
		OBSTACLE_ORANGE
	]
	for color in colors:
		spark_materials.append(_make_flat_material(color))

	for i in range(SPARK_POOL_SIZE):
		var node := MeshInstance3D.new()
		node.name = "Spark%03d" % i
		node.mesh = spark_mesh
		node.visible = false
		spark_root.add_child(node)
		spark_pool.append({
			"node": node,
			"velocity": Vector3.ZERO,
			"spin": Vector3.ZERO,
			"life": 0.0,
			"max_life": 0.0,
			"scale": 1.0
		})


func _spawn_sparks(world_position: Vector3, palette: Array, count: int, power: float) -> void:
	if spark_pool.is_empty() or palette.is_empty():
		return
	for i in range(count):
		var data: Dictionary = spark_pool[spark_next_index]
		spark_next_index = (spark_next_index + 1) % spark_pool.size()
		var node: MeshInstance3D = data["node"]
		var angle := rng.randf_range(0.0, TAU)
		var radius := rng.randf_range(0.35, RING_PASS_RADIUS)
		var lateral_speed := rng.randf_range(1.5, 4.2) * power
		var depth_speed := rng.randf_range(-2.0, 2.6) * power
		var life := rng.randf_range(0.24, 0.48)
		var splash_scale := rng.randf_range(0.6, 1.15)
		var direction := Vector3(cos(angle), sin(angle), 0.0)
		node.material_override = palette[rng.randi_range(0, palette.size() - 1)]
		node.position = world_position + direction * radius + Vector3(0.0, 0.0, rng.randf_range(-0.25, 0.25))
		node.rotation = Vector3(rng.randf_range(0.0, TAU), rng.randf_range(0.0, TAU), rng.randf_range(0.0, TAU))
		node.scale = Vector3.ONE * splash_scale
		node.visible = true
		data["velocity"] = direction * lateral_speed + Vector3(0.0, rng.randf_range(0.4, 1.8), depth_speed)
		data["spin"] = Vector3(rng.randf_range(-8.0, 8.0), rng.randf_range(-8.0, 8.0), rng.randf_range(-6.0, 6.0))
		data["life"] = life
		data["max_life"] = life
		data["scale"] = splash_scale


func _update_sparks(delta: float) -> void:
	var drift_speed := 13.0
	if state == State.PLAYING:
		drift_speed = speed
	elif state == State.GAME_OVER:
		drift_speed = 5.0
	var drag := exp(-2.0 * delta)
	for data in spark_pool:
		var life: float = data["life"]
		if life <= 0.0:
			continue
		life -= delta
		var node: MeshInstance3D = data["node"]
		if life <= 0.0:
			data["life"] = 0.0
			node.visible = false
			continue
		data["life"] = life
		var velocity: Vector3 = data["velocity"]
		velocity.x *= drag
		velocity.y *= drag
		velocity.z *= drag
		data["velocity"] = velocity
		node.position += (velocity + Vector3(0.0, 0.0, drift_speed * 0.85)) * delta
		var spin: Vector3 = data["spin"]
		node.rotation += spin * delta
		var fade := clampf(life / float(data["max_life"]), 0.0, 1.0)
		node.scale = Vector3.ONE * float(data["scale"]) * (0.15 + 0.85 * fade)


func _clear_sparks() -> void:
	for data in spark_pool:
		data["life"] = 0.0
		var node: MeshInstance3D = data["node"]
		node.visible = false


func _build_speed_streaks() -> void:
	var streak_root := Node3D.new()
	streak_root.name = "SpeedStreaks"
	add_child(streak_root)

	streak_mesh = BoxMesh.new()
	streak_mesh.size = Vector3(0.038, 0.038, 1.0)

	streak_materials.clear()
	var colors: Array[Color] = [
		Color(0.4, 0.459, 0.549),
		Color(0.325, 0.373, 0.451),
		Color(0.361, 0.42, 0.51)
	]
	for color in colors:
		streak_materials.append(_make_flat_transparent_material(color, 0.12))

	for i in range(STREAK_COUNT):
		var node := MeshInstance3D.new()
		node.name = "Streak%02d" % i
		node.mesh = streak_mesh
		node.material_override = streak_materials[i % streak_materials.size()]
		streak_root.add_child(node)
		var data := {
			"node": node,
			"length": 4.0,
			"thickness": 1.0,
			"factor": 1.2
		}
		speed_streaks.append(data)
		_randomize_streak(data, rng.randf_range(STREAK_MAX_Z - STREAK_SPAN, STREAK_MAX_Z))


func _randomize_streak(data: Dictionary, start_z: float) -> void:
	var node: MeshInstance3D = data["node"]
	var wall_lane := rng.randf() < 0.72
	var x := 0.0
	var y := 0.0
	if wall_lane:
		x = (-1.0 if rng.randf() < 0.5 else 1.0) * rng.randf_range(9.2, 12.2)
		y = rng.randf_range(-4.6, 4.6)
	else:
		x = rng.randf_range(-9.4, 9.4)
		y = (-1.0 if rng.randf() < 0.5 else 1.0) * rng.randf_range(5.15, 5.7)
	node.position = Vector3(x, y, start_z)
	node.rotation = Vector3.ZERO
	data["length"] = rng.randf_range(2.5, 6.0)
	data["thickness"] = rng.randf_range(0.45, 0.9)
	data["factor"] = rng.randf_range(0.9, 1.25)


func _update_speed_streaks(delta: float) -> void:
	var travel_speed := 13.0
	if state == State.PLAYING:
		travel_speed = speed
	elif state == State.GAME_OVER:
		travel_speed = 5.0
	var speed_ratio := 0.0
	if state == State.PLAYING:
		speed_ratio = clampf((speed - START_SPEED) / (MAX_SPEED - START_SPEED), 0.0, 1.0)
	for data in speed_streaks:
		var node: MeshInstance3D = data["node"]
		node.position.z += travel_speed * float(data["factor"]) * delta
		if node.position.z > STREAK_MAX_Z:
			_randomize_streak(data, node.position.z - STREAK_SPAN)
		var thickness: float = data["thickness"]
		var length: float = data["length"]
		node.scale = Vector3(thickness, thickness, length * (0.62 + 0.82 * speed_ratio))


func _build_reticle() -> void:
	reticle = Node3D.new()
	reticle.name = "AimReticle"
	reticle.position = Vector3(0.0, 0.0, RETICLE_Z)
	reticle.visible = false
	add_child(reticle)

	reticle_material = StandardMaterial3D.new()
	reticle_material.shading_mode = BaseMaterial3D.SHADING_MODE_UNSHADED
	reticle_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	reticle_material.no_depth_test = true
	reticle_material.cull_mode = BaseMaterial3D.CULL_DISABLED
	reticle_material.roughness = 1.0
	_apply_reticle_color(Color(RING_CYAN.r, RING_CYAN.g, RING_CYAN.b, 0.74))

	var ring_mesh := TorusMesh.new()
	ring_mesh.inner_radius = 0.56
	ring_mesh.outer_radius = 0.67
	ring_mesh.rings = 36
	ring_mesh.ring_segments = 10
	var ring := MeshInstance3D.new()
	ring.name = "Ring"
	ring.mesh = ring_mesh
	ring.material_override = reticle_material
	ring.rotation_degrees.x = 90.0
	reticle.add_child(ring)

	var vertical_mesh := BoxMesh.new()
	vertical_mesh.size = Vector3(0.06, 0.27, 0.04)
	for sy in [-1.0, 1.0]:
		var tick := MeshInstance3D.new()
		tick.mesh = vertical_mesh
		tick.material_override = reticle_material
		tick.position = Vector3(0.0, sy * 0.93, 0.0)
		reticle.add_child(tick)

	var horizontal_mesh := BoxMesh.new()
	horizontal_mesh.size = Vector3(0.27, 0.06, 0.04)
	for sx in [-1.0, 1.0]:
		var tick := MeshInstance3D.new()
		tick.mesh = horizontal_mesh
		tick.material_override = reticle_material
		tick.position = Vector3(sx * 0.93, 0.0, 0.0)
		reticle.add_child(tick)

	var dot_mesh := SphereMesh.new()
	dot_mesh.radius = 0.075
	dot_mesh.height = 0.15
	dot_mesh.radial_segments = 12
	dot_mesh.rings = 6
	var dot := MeshInstance3D.new()
	dot.name = "CenterDot"
	dot.mesh = dot_mesh
	dot.material_override = reticle_material
	reticle.add_child(dot)


func _apply_reticle_color(color: Color) -> void:
	reticle_material.albedo_color = color


func _update_reticle(delta: float) -> void:
	if reticle == null:
		return
	reticle.visible = state == State.PLAYING
	if not reticle.visible:
		reticle_align = 0.0
		return
	reticle.position = Vector3(ship.position.x, ship.position.y, RETICLE_Z)
	var aligned := false
	var next_ring := _get_next_ring_data()
	if not next_ring.is_empty():
		var ring_node: Node3D = next_ring["node"]
		var offset := Vector2(ring_node.position.x - ship.position.x, ring_node.position.y - ship.position.y)
		aligned = offset.length() <= RING_PASS_RADIUS
	reticle_align = lerpf(reticle_align, 1.0 if aligned else 0.0, 1.0 - exp(-15.0 * delta))
	var start_color := Color(RING_CYAN.r, RING_CYAN.g, RING_CYAN.b, 0.72)
	var align_color := Color(RING_EMERALD.r, RING_EMERALD.g, RING_EMERALD.b, 0.98)
	_apply_reticle_color(start_color.lerp(align_color, reticle_align))
	reticle.scale = Vector3.ONE * lerpf(1.0, 1.06, reticle_align)


func _make_label(text: String, font_size: int, color: Color) -> Label:
	var label := Label.new()
	label.text = text
	label.mouse_filter = Control.MOUSE_FILTER_IGNORE
	label.add_theme_font_size_override("font_size", font_size)
	label.add_theme_color_override("font_color", color)
	label.add_theme_color_override("font_outline_color", Color(0.0, 0.0, 0.0, 0.95))
	label.add_theme_constant_override("outline_size", 4)
	return label


func _make_flat_style(
	_accent: Color,
	radius: int,
	border_width: int,
	bg_alpha: float = 0.72,
	_shadow_size: int = 0
) -> StyleBoxFlat:
	var style := StyleBoxFlat.new()
	style.bg_color = Color(0.117647, 0.141176, 0.188235, clampf(bg_alpha + 0.24, 0.88, 0.98))
	style.border_color = Color(0.219608, 0.262745, 0.341176)
	style.border_width_left = border_width
	style.border_width_top = border_width
	style.border_width_right = border_width
	style.border_width_bottom = border_width
	style.corner_radius_top_left = radius
	style.corner_radius_top_right = radius
	style.corner_radius_bottom_left = radius
	style.corner_radius_bottom_right = radius
	style.corner_detail = 8
	style.shadow_size = 0
	style.shadow_color = Color(0.0, 0.0, 0.0, 0.0)
	style.shadow_offset = Vector2.ZERO
	style.anti_aliasing = true
	return style


func _build_hud() -> void:
	hud = CanvasLayer.new()
	hud.name = "HUD"
	hud.layer = 10
	add_child(hud)

	var root := Control.new()
	root.name = "HUDRoot"
	root.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hud.add_child(root)
	root.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	score_panel = Panel.new()
	score_panel.name = "ScorePanel"
	score_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	score_panel.position = Vector2(24.0, 16.0)
	score_panel.size = Vector2(376.0, 164.0)
	score_style = _make_flat_style(Color(0.203922, 0.596078, 0.858824), 16, 2, 0.9)
	score_panel.add_theme_stylebox_override("panel", score_style)
	root.add_child(score_panel)

	var score_margin := MarginContainer.new()
	score_margin.name = "ScoreMargin"
	score_margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	score_margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	score_margin.add_theme_constant_override("margin_left", 18)
	score_margin.add_theme_constant_override("margin_top", 12)
	score_margin.add_theme_constant_override("margin_right", 18)
	score_margin.add_theme_constant_override("margin_bottom", 12)
	score_panel.add_child(score_margin)

	var top_left := VBoxContainer.new()
	top_left.name = "ScoreBox"
	top_left.mouse_filter = Control.MOUSE_FILTER_IGNORE
	top_left.add_theme_constant_override("separation", 2)
	score_margin.add_child(top_left)

	score_label = _make_label("SCORE  000000", 32, Color(0.96, 0.97, 0.98))
	high_label = _make_label("HIGH   000000", 20, RING_CYAN)
	top_left.add_child(score_label)
	top_left.add_child(high_label)

	rank_label = _make_label("RANK  4th / 4", 22, BOMB_YELLOW)
	rank_label.name = "RankLabel"
	top_left.add_child(rank_label)

	sector_label = _make_label("SECTOR 01  RINGS 00/%d" % RINGS_PER_SECTOR, 17, RING_EMERALD)
	sector_label.name = "SectorLabel"
	top_left.add_child(sector_label)

	telemetry_label = _make_label("DATA LOG: OFF  [T]", 18, PLAYER_CORAL)
	telemetry_label.name = "TelemetryLabel"
	telemetry_label.visible = false
	telemetry_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	telemetry_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	root.add_child(telemetry_label)
	telemetry_label.anchor_left = 1.0
	telemetry_label.anchor_top = 0.0
	telemetry_label.anchor_right = 1.0
	telemetry_label.anchor_bottom = 0.0
	telemetry_label.offset_left = -490.0
	telemetry_label.offset_top = 24.0
	telemetry_label.offset_right = -32.0
	telemetry_label.offset_bottom = 58.0

	audio_label = _make_label("AUDIO: ON  [M]", 16, RING_EMERALD)
	audio_label.name = "AudioLabel"
	audio_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
	audio_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	root.add_child(audio_label)
	audio_label.anchor_left = 1.0
	audio_label.anchor_top = 0.0
	audio_label.anchor_right = 1.0
	audio_label.anchor_bottom = 0.0
	audio_label.offset_left = -300.0
	audio_label.offset_top = 60.0
	audio_label.offset_right = -32.0
	audio_label.offset_bottom = 90.0

	pause_entry_panel = Panel.new()
	pause_entry_panel.name = "PauseEntryPanel"
	pause_entry_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pause_entry_panel.clip_contents = true
	pause_entry_panel.visible = false
	root.add_child(pause_entry_panel)
	pause_entry_panel.anchor_left = 1.0
	pause_entry_panel.anchor_top = 0.0
	pause_entry_panel.anchor_right = 1.0
	pause_entry_panel.anchor_bottom = 0.0
	pause_entry_panel.offset_left = -152.0
	pause_entry_panel.offset_top = 100.0
	pause_entry_panel.offset_right = -32.0
	pause_entry_panel.offset_bottom = 136.0

	pause_entry_style = _make_flat_style(RING_EMERALD, 12, 2, 0.9)
	pause_entry_panel.add_theme_stylebox_override("panel", pause_entry_style)

	pause_entry_fill = ColorRect.new()
	pause_entry_fill.name = "PauseHoldFill"
	pause_entry_fill.position = Vector2(2.0, 2.0)
	pause_entry_fill.size = Vector2.ZERO
	pause_entry_fill.color = Color(RING_EMERALD.r, RING_EMERALD.g, RING_EMERALD.b, 0.24)
	pause_entry_fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pause_entry_panel.add_child(pause_entry_fill)

	pause_entry_label = _make_label("PAUSE", 17, Color(0.96, 0.97, 0.98))
	pause_entry_label.name = "PauseEntryLabel"
	pause_entry_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	pause_entry_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	pause_entry_panel.add_child(pause_entry_label)
	pause_entry_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	combo_panel = Panel.new()
	combo_panel.name = "ComboPanel"
	combo_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	combo_style = _make_flat_style(RING_CYAN, 18, 2, 0.9)
	combo_panel.add_theme_stylebox_override("panel", combo_style)
	root.add_child(combo_panel)
	combo_panel.anchor_left = 0.5
	combo_panel.anchor_top = 0.0
	combo_panel.anchor_right = 0.5
	combo_panel.anchor_bottom = 0.0
	combo_panel.offset_left = -180.0
	combo_panel.offset_top = 14.0
	combo_panel.offset_right = 180.0
	combo_panel.offset_bottom = 84.0

	combo_label = _make_label("COMBO  x1", 34, Color(0.96, 0.97, 0.98))
	combo_label.name = "ComboLabel"
	combo_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	combo_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	combo_panel.add_child(combo_label)
	combo_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	sector_banner_label = _make_label("SECTOR 2", 54, RING_CYAN)
	sector_banner_label.name = "SectorBannerLabel"
	sector_banner_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	sector_banner_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	sector_banner_label.visible = false
	root.add_child(sector_banner_label)
	sector_banner_label.anchor_left = 0.5
	sector_banner_label.anchor_top = 0.0
	sector_banner_label.anchor_right = 0.5
	sector_banner_label.anchor_bottom = 0.0
	sector_banner_label.offset_left = -320.0
	sector_banner_label.offset_top = 98.0
	sector_banner_label.offset_right = 320.0
	sector_banner_label.offset_bottom = 174.0

	elimination_banner_label = _make_label("CPU-X ELIMINATED!", 44, OBSTACLE_ORANGE)
	elimination_banner_label.name = "EliminationBannerLabel"
	elimination_banner_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	elimination_banner_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	elimination_banner_label.visible = false
	root.add_child(elimination_banner_label)
	elimination_banner_label.anchor_left = 0.5
	elimination_banner_label.anchor_top = 0.0
	elimination_banner_label.anchor_right = 0.5
	elimination_banner_label.anchor_bottom = 0.0
	elimination_banner_label.offset_left = -420.0
	elimination_banner_label.offset_top = 176.0
	elimination_banner_label.offset_right = 420.0
	elimination_banner_label.offset_bottom = 238.0

	energy_panel = Panel.new()
	energy_panel.name = "EnergyPanel"
	energy_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(energy_panel)
	energy_panel.anchor_left = 0.0
	energy_panel.anchor_top = 1.0
	energy_panel.anchor_right = 0.0
	energy_panel.anchor_bottom = 1.0
	energy_panel.offset_left = 24.0
	energy_panel.offset_top = -132.0
	energy_panel.offset_right = 420.0
	energy_panel.offset_bottom = -24.0
	energy_panel_style = _make_flat_style(RING_EMERALD, 16, 2, 0.9)
	energy_panel.add_theme_stylebox_override("panel", energy_panel_style)

	var energy_margin := MarginContainer.new()
	energy_margin.name = "EnergyMargin"
	energy_margin.mouse_filter = Control.MOUSE_FILTER_IGNORE
	energy_margin.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	energy_margin.add_theme_constant_override("margin_left", 16)
	energy_margin.add_theme_constant_override("margin_top", 12)
	energy_margin.add_theme_constant_override("margin_right", 16)
	energy_margin.add_theme_constant_override("margin_bottom", 12)
	energy_panel.add_child(energy_margin)

	var energy_box := VBoxContainer.new()
	energy_box.name = "EnergyBox"
	energy_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	energy_box.add_theme_constant_override("separation", 6)
	energy_margin.add_child(energy_box)

	energy_label = _make_label("ENERGY  100%", 20, Color(0.96, 0.97, 0.98))
	energy_box.add_child(energy_label)

	energy_bar_bg = Panel.new()
	energy_bar_bg.name = "EnergyBarBackground"
	energy_bar_bg.custom_minimum_size = Vector2(364.0, 22.0)
	energy_bar_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
	var energy_style := _make_flat_style(CHARCOAL, 7, 1, 0.9)
	energy_bar_bg.add_theme_stylebox_override("panel", energy_style)
	energy_box.add_child(energy_bar_bg)

	energy_fill = ColorRect.new()
	energy_fill.name = "EnergyFill"
	energy_fill.position = Vector2(2.0, 2.0)
	energy_fill.size = Vector2(360.0, 18.0)
	energy_fill.color = RING_EMERALD
	energy_fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	energy_bar_bg.add_child(energy_fill)

	_build_powerup_hud(root)
	_build_accessibility_controls(root)

	for entry in rivals:
		var tag_color: Color = entry["accent"]
		var tag := Control.new()
		tag.name = "%sTag" % String(entry["name"]).replace("-", "")
		tag.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tag.custom_minimum_size = Vector2(140.0, 44.0)
		tag.size = Vector2(140.0, 44.0)
		tag.visible = false
		root.add_child(tag)
		var name_label := _make_label(String(entry["name"]), 17, tag_color)
		name_label.name = "NameLabel"
		name_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
		name_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
		name_label.position = Vector2(0.0, 0.0)
		name_label.size = Vector2(140.0, 24.0)
		tag.add_child(name_label)
		var bar_bg := ColorRect.new()
		bar_bg.name = "EnergyBarBg"
		bar_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
		bar_bg.color = Color(CHARCOAL.r, CHARCOAL.g, CHARCOAL.b, 0.94)
		bar_bg.position = Vector2(18.0, 29.0)
		bar_bg.size = Vector2(104.0, 9.0)
		tag.add_child(bar_bg)
		var bar_fill := ColorRect.new()
		bar_fill.name = "EnergyBarFill"
		bar_fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
		bar_fill.color = tag_color
		bar_fill.position = Vector2(1.0, 1.0)
		bar_fill.size = Vector2(102.0, 7.0)
		bar_bg.add_child(bar_fill)
		entry["tag"] = tag
		entry["tag_name_label"] = name_label
		entry["energy_bar_bg"] = bar_bg
		entry["energy_bar_fill"] = bar_fill

	center_overlay = CenterContainer.new()
	center_overlay.name = "CenterOverlay"
	center_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(center_overlay)
	center_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var center_column := VBoxContainer.new()
	center_column.name = "CenterColumn"
	center_column.alignment = BoxContainer.ALIGNMENT_CENTER
	center_column.add_theme_constant_override("separation", 16)
	center_column.mouse_filter = Control.MOUSE_FILTER_IGNORE
	center_overlay.add_child(center_column)

	status_label = _make_label("GYRO RUN", 46, BOMB_YELLOW)
	status_label.name = "StatusLabel"
	status_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	center_column.add_child(status_label)

	hover_panel = Panel.new()
	hover_panel.name = "HoverPanel"
	hover_panel.custom_minimum_size = Vector2(460.0, 94.0)
	hover_panel.clip_contents = true
	hover_panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hover_style = _make_flat_style(RING_EMERALD, 18, 2, 0.9)
	hover_panel.add_theme_stylebox_override("panel", hover_style)
	center_column.add_child(hover_panel)

	hover_fill = ColorRect.new()
	hover_fill.name = "HoverFill"
	hover_fill.position = Vector2(2.0, 2.0)
	hover_fill.size = Vector2(0.0, 90.0)
	hover_fill.color = Color(RING_EMERALD.r, RING_EMERALD.g, RING_EMERALD.b, 0.2)
	hover_fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	hover_panel.add_child(hover_fill)

	hover_label = _make_label("HOVER TO START", 28, Color(0.96, 0.97, 0.98))
	hover_label.name = "HoverLabel"
	hover_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hover_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	hover_panel.add_child(hover_label)
	hover_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	telemetry_download_button = Panel.new()
	telemetry_download_button.name = "DownloadDataLogButton"
	telemetry_download_button.custom_minimum_size = Vector2(360.0, 64.0)
	telemetry_download_button.mouse_filter = Control.MOUSE_FILTER_STOP
	telemetry_download_button.mouse_default_cursor_shape = Control.CURSOR_POINTING_HAND
	telemetry_download_button.tooltip_text = "Click or hover for 1.5s to download the data log CSV"
	telemetry_download_button.clip_contents = true
	telemetry_download_button.visible = false
	var download_style := _make_flat_style(RING_CYAN, 16, 2, 0.9)
	telemetry_download_button.add_theme_stylebox_override("panel", download_style)
	center_column.add_child(telemetry_download_button)

	telemetry_download_fill = ColorRect.new()
	telemetry_download_fill.name = "HoverFill"
	telemetry_download_fill.position = Vector2(2.0, 2.0)
	telemetry_download_fill.size = Vector2.ZERO
	telemetry_download_fill.color = Color(RING_CYAN.r, RING_CYAN.g, RING_CYAN.b, 0.16)
	telemetry_download_fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	telemetry_download_button.add_child(telemetry_download_fill)

	telemetry_download_label = _make_label("DOWNLOAD DATA LOG", 24, RING_CYAN)
	telemetry_download_label.name = "Label"
	telemetry_download_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	telemetry_download_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	telemetry_download_button.add_child(telemetry_download_label)
	telemetry_download_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	telemetry_download_button.gui_input.connect(_on_telemetry_download_button_gui_input)

	hit_flash = ColorRect.new()
	hit_flash.name = "HitFlash"
	hit_flash.color = Color(PLAYER_CORAL.r, PLAYER_CORAL.g, PLAYER_CORAL.b, 0.0)
	hit_flash.mouse_filter = Control.MOUSE_FILTER_IGNORE
	root.add_child(hit_flash)
	hit_flash.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_build_pause_overlay(root)


func _build_pause_overlay(root: Control) -> void:
	pause_overlay = Control.new()
	pause_overlay.name = "PauseOverlay"
	pause_overlay.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pause_overlay.visible = false
	root.add_child(pause_overlay)
	pause_overlay.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var dim := ColorRect.new()
	dim.name = "PauseDim"
	dim.color = Color(TUNNEL_DARKEST.r, TUNNEL_DARKEST.g, TUNNEL_DARKEST.b, 0.82)
	dim.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pause_overlay.add_child(dim)
	dim.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var center := CenterContainer.new()
	center.name = "PauseCenter"
	center.mouse_filter = Control.MOUSE_FILTER_IGNORE
	pause_overlay.add_child(center)
	center.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	var column := VBoxContainer.new()
	column.name = "PauseColumn"
	column.alignment = BoxContainer.ALIGNMENT_CENTER
	column.add_theme_constant_override("separation", 18)
	column.mouse_filter = Control.MOUSE_FILTER_IGNORE
	center.add_child(column)

	var title := _make_label("PAUSED", 54, Color(0.96, 0.97, 0.98))
	title.name = "PauseTitle"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(title)

	var hint := _make_label("HOVER 1.5s TO SELECT", 18, RING_CYAN)
	hint.name = "PauseHint"
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	column.add_child(hint)

	var row := HBoxContainer.new()
	row.name = "PauseButtons"
	row.alignment = BoxContainer.ALIGNMENT_CENTER
	row.add_theme_constant_override("separation", 24)
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	column.add_child(row)

	pause_buttons.clear()
	_add_pause_button(row, "RESUME", "resume", RING_EMERALD)
	_add_pause_button(row, "QUIT", "quit", PLAYER_CORAL)


func _add_pause_button(parent: HBoxContainer, text: String, action: String, color: Color) -> void:
	var panel := Panel.new()
	panel.name = "%sButton" % text.capitalize()
	panel.custom_minimum_size = Vector2(232.0, 86.0)
	panel.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.clip_contents = true

	var style := _make_flat_style(color, 16, 2, 0.9)
	panel.add_theme_stylebox_override("panel", style)
	parent.add_child(panel)

	var fill := ColorRect.new()
	fill.name = "HoldFill"
	fill.position = Vector2(2.0, 2.0)
	fill.size = Vector2.ZERO
	fill.color = Color(color.r, color.g, color.b, 0.22)
	fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_child(fill)

	var label := _make_label(text, 28, color)
	label.name = "Label"
	label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	panel.add_child(label)
	label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)

	pause_buttons.append({
		"action": action,
		"panel": panel,
		"fill": fill,
		"style": style,
		"color": color,
		"hold": 0.0
	})


func _build_powerup_hud(root: Control) -> void:
	var powerup_box := VBoxContainer.new()
	powerup_box.name = "PowerupBox"
	powerup_box.mouse_filter = Control.MOUSE_FILTER_IGNORE
	powerup_box.alignment = BoxContainer.ALIGNMENT_END
	powerup_box.add_theme_constant_override("separation", 4)
	root.add_child(powerup_box)
	powerup_box.anchor_left = 1.0
	powerup_box.anchor_top = 1.0
	powerup_box.anchor_right = 1.0
	powerup_box.anchor_bottom = 1.0
	powerup_box.offset_left = -268.0
	powerup_box.offset_top = -178.0
	powerup_box.offset_right = -32.0
	powerup_box.offset_bottom = -28.0

	var bar_width := 236.0
	var bar_height := 12.0
	for kind in range(3):
		var color := _powerup_color(kind)
		var row := VBoxContainer.new()
		row.name = "%sRow" % _powerup_name(kind)
		row.visible = false
		row.mouse_filter = Control.MOUSE_FILTER_IGNORE
		row.add_theme_constant_override("separation", 1)
		powerup_box.add_child(row)

		var label := _make_label(_powerup_name(kind), 16, color)
		label.name = "Label"
		label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
		row.add_child(label)

		var bar_bg := Panel.new()
		bar_bg.name = "Bar"
		bar_bg.custom_minimum_size = Vector2(bar_width, bar_height)
		bar_bg.mouse_filter = Control.MOUSE_FILTER_IGNORE
		var bar_style := _make_flat_style(CHARCOAL, 7, 1, 0.9)
		bar_bg.add_theme_stylebox_override("panel", bar_style)
		row.add_child(bar_bg)

		var fill := ColorRect.new()
		fill.name = "Fill"
		fill.position = Vector2(1.0, 1.0)
		fill.size = Vector2(bar_width - 2.0, bar_height - 2.0)
		fill.color = color
		fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
		bar_bg.add_child(fill)

		powerup_rows.append({
			"row": row,
			"label": label,
			"bg": bar_bg,
			"fill": fill,
			"kind": kind,
			"fill_width": bar_width - 2.0,
			"fill_height": bar_height - 2.0
		})


func _build_accessibility_controls(root: Control) -> void:
	accessibility_panel = Panel.new()
	accessibility_panel.name = "AccessibilityPanel"
	accessibility_panel.mouse_filter = Control.MOUSE_FILTER_STOP
	accessibility_panel.tooltip_text = "Drag a slider, or hover over - / + for 0.6 seconds"
	root.add_child(accessibility_panel)
	accessibility_panel.anchor_left = 0.5
	accessibility_panel.anchor_top = 1.0
	accessibility_panel.anchor_right = 0.5
	accessibility_panel.anchor_bottom = 1.0
	accessibility_panel.offset_left = -310.0
	accessibility_panel.offset_top = -272.0
	accessibility_panel.offset_right = 310.0
	accessibility_panel.offset_bottom = -140.0

	accessibility_style = _make_flat_style(RING_CYAN, 16, 2, 0.9)
	accessibility_panel.add_theme_stylebox_override("panel", accessibility_style)

	var content := VBoxContainer.new()
	content.name = "AccessibilityContent"
	content.mouse_filter = Control.MOUSE_FILTER_IGNORE
	content.position = Vector2(14.0, 8.0)
	content.size = Vector2(592.0, 116.0)
	content.add_theme_constant_override("separation", 4)
	accessibility_panel.add_child(content)

	var sensitivity_row := _build_accessibility_row(
		content,
		"sensitivity",
		RING_CYAN,
		FLIGHT_SENSITIVITY_MIN,
		FLIGHT_SENSITIVITY_MAX,
		FLIGHT_SENSITIVITY_STEP,
		flight_sensitivity
	)
	sensitivity_slider = sensitivity_row["slider"]
	sensitivity_label = sensitivity_row["label"]
	sensitivity_slider.value_changed.connect(_on_sensitivity_slider_changed)

	var dwell_row := _build_accessibility_row(
		content,
		"dwell",
		RING_EMERALD,
		DWELL_TIME_MIN,
		DWELL_TIME_MAX,
		DWELL_TIME_STEP,
		dwell_time
	)
	dwell_slider = dwell_row["slider"]
	dwell_label = dwell_row["label"]
	dwell_slider.value_changed.connect(_on_dwell_slider_changed)


func _build_accessibility_row(
	parent: VBoxContainer,
	setting_name: String,
	color: Color,
	min_value: float,
	max_value: float,
	step: float,
	initial_value: float
) -> Dictionary:
	var row := VBoxContainer.new()
	row.name = "%sRow" % setting_name.capitalize()
	row.mouse_filter = Control.MOUSE_FILTER_IGNORE
	row.add_theme_constant_override("separation", 1)
	parent.add_child(row)

	var label := _make_label(_format_accessibility_value(setting_name, initial_value), 16, color)
	label.name = "Label"
	row.add_child(label)

	var controls := HBoxContainer.new()
	controls.name = "Controls"
	controls.mouse_filter = Control.MOUSE_FILTER_IGNORE
	controls.add_theme_constant_override("separation", 8)
	row.add_child(controls)

	var minus_data := _make_accessibility_end("-", color, "Hold for 0.6s to decrease")
	var minus_panel: Panel = minus_data["panel"]
	controls.add_child(minus_panel)
	accessibility_end_zones.append({
		"setting": setting_name,
		"direction": -1.0,
		"panel": minus_panel,
		"fill": minus_data["fill"],
		"style": minus_data["style"],
		"color": color,
		"hold": 0.0
	})

	var slider := HSlider.new()
	slider.name = "%sSlider" % setting_name.capitalize()
	slider.min_value = min_value
	slider.max_value = max_value
	slider.step = step
	slider.value = initial_value
	slider.custom_minimum_size = Vector2(0.0, 30.0)
	slider.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	slider.size_flags_vertical = Control.SIZE_SHRINK_CENTER
	slider.scrollable = false
	_style_accessibility_slider(slider, color)
	slider.drag_started.connect(_on_accessibility_drag_started)
	slider.drag_ended.connect(_on_accessibility_drag_ended)
	controls.add_child(slider)

	var plus_data := _make_accessibility_end("+", color, "Hold for 0.6s to increase")
	var plus_panel: Panel = plus_data["panel"]
	controls.add_child(plus_panel)
	accessibility_end_zones.append({
		"setting": setting_name,
		"direction": 1.0,
		"panel": plus_panel,
		"fill": plus_data["fill"],
		"style": plus_data["style"],
		"color": color,
		"hold": 0.0
	})
	return {"slider": slider, "label": label}


func _make_accessibility_end(symbol: String, color: Color, tooltip: String) -> Dictionary:
	var panel := Panel.new()
	panel.name = "MinusEnd" if symbol == "-" else "PlusEnd"
	panel.custom_minimum_size = Vector2(42.0, 30.0)
	panel.mouse_filter = Control.MOUSE_FILTER_STOP
	panel.tooltip_text = tooltip

	var style := _make_flat_style(CHARCOAL, 8, 1, 0.9)
	panel.add_theme_stylebox_override("panel", style)

	var fill := ColorRect.new()
	fill.name = "HoldFill"
	fill.position = Vector2(2.0, 2.0)
	fill.size = Vector2(0.0, 26.0)
	fill.color = Color(color.r, color.g, color.b, 0.42)
	fill.visible = false
	fill.mouse_filter = Control.MOUSE_FILTER_IGNORE
	panel.add_child(fill)

	var symbol_label := _make_label(symbol, 22, color)
	symbol_label.name = "Symbol"
	symbol_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	symbol_label.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
	panel.add_child(symbol_label)
	symbol_label.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	return {"panel": panel, "fill": fill, "style": style}


func _style_accessibility_slider(slider: HSlider, color: Color) -> void:
	var track := _make_flat_style(CHARCOAL, 8, 1, 0.9)
	track.content_margin_top = 6.0
	track.content_margin_bottom = 6.0

	var filled := StyleBoxFlat.new()
	filled.bg_color = Color(color.r, color.g, color.b, 0.92)
	filled.corner_radius_top_left = 8
	filled.corner_radius_top_right = 8
	filled.corner_radius_bottom_left = 8
	filled.corner_radius_bottom_right = 8
	filled.corner_detail = 8
	filled.content_margin_top = 6.0
	filled.content_margin_bottom = 6.0
	filled.shadow_size = 0
	filled.shadow_color = Color(0.0, 0.0, 0.0, 0.0)
	filled.shadow_offset = Vector2.ZERO

	slider.add_theme_stylebox_override("slider", track)
	slider.add_theme_stylebox_override("grabber_area", filled)
	slider.add_theme_stylebox_override("grabber_area_highlight", filled)
	slider.add_theme_icon_override("grabber", _make_slider_grabber_texture(color))
	slider.add_theme_icon_override("grabber_highlight", _make_slider_grabber_texture(color.lightened(0.28)))


func _make_slider_grabber_texture(color: Color) -> ImageTexture:
	var size := 24
	var image := Image.create(size, size, false, Image.FORMAT_RGBA8)
	var center := Vector2(size * 0.5, size * 0.5)
	var radius := 9.0
	for y in range(size):
		for x in range(size):
			var distance := Vector2(float(x) + 0.5, float(y) + 0.5).distance_to(center)
			var alpha := clampf(radius - distance + 0.5, 0.0, 1.0)
			image.set_pixel(x, y, Color(color.r, color.g, color.b, alpha))
	return ImageTexture.create_from_image(image)


func _format_accessibility_value(setting_name: String, value: float) -> String:
	if setting_name == "sensitivity":
		return "FLIGHT SENSITIVITY  %.2fx" % value
	return "DWELL TO START  %.1fs" % value


func _update_accessibility_labels() -> void:
	if sensitivity_label != null:
		sensitivity_label.text = _format_accessibility_value("sensitivity", flight_sensitivity)
	if dwell_label != null:
		dwell_label.text = _format_accessibility_value("dwell", dwell_time)


func _set_flight_sensitivity(value: float) -> void:
	var next := clampf(
		roundf(value / FLIGHT_SENSITIVITY_STEP) * FLIGHT_SENSITIVITY_STEP,
		FLIGHT_SENSITIVITY_MIN,
		FLIGHT_SENSITIVITY_MAX
	)
	if is_equal_approx(next, flight_sensitivity):
		return
	flight_sensitivity = next
	if sensitivity_slider != null:
		sensitivity_slider.set_value_no_signal(flight_sensitivity)
	_update_accessibility_labels()
	_mark_settings_dirty()


func _set_dwell_time(value: float) -> void:
	var next := clampf(
		roundf(value / DWELL_TIME_STEP) * DWELL_TIME_STEP,
		DWELL_TIME_MIN,
		DWELL_TIME_MAX
	)
	if is_equal_approx(next, dwell_time):
		return
	dwell_time = next
	if dwell_slider != null:
		dwell_slider.set_value_no_signal(dwell_time)
	_update_accessibility_labels()
	_mark_settings_dirty()


func _mark_settings_dirty() -> void:
	settings_dirty = true
	settings_save_timer = SETTINGS_SAVE_DELAY


func _update_settings_save(delta: float) -> void:
	if not settings_dirty:
		return
	settings_save_timer -= delta
	if settings_save_timer <= 0.0:
		_save_high_score()


func _on_sensitivity_slider_changed(value: float) -> void:
	_set_flight_sensitivity(value)
	_play_ui_tick(1.06)


func _on_dwell_slider_changed(value: float) -> void:
	_set_dwell_time(value)
	_play_ui_tick(0.96)


func _on_accessibility_drag_started() -> void:
	accessibility_dragging = true


func _on_accessibility_drag_ended(_value_changed: bool) -> void:
	accessibility_dragging = false
	if settings_dirty:
		_save_high_score()


func _adjust_accessibility_setting(setting_name: String, direction: float) -> void:
	if setting_name == "sensitivity":
		_set_flight_sensitivity(flight_sensitivity + direction * FLIGHT_SENSITIVITY_STEP)
		_play_ui_tick(1.06)
	else:
		_set_dwell_time(dwell_time + direction * DWELL_TIME_STEP)
		_play_ui_tick(0.96)


func _update_accessibility_hover(delta: float) -> void:
	if accessibility_panel == null:
		return
	_apply_accessibility_hover_at(delta, get_viewport().get_mouse_position())


func _apply_accessibility_hover_at(delta: float, mouse_pos: Vector2) -> void:
	var active := (
		accessibility_panel != null
		and accessibility_panel.visible
		and (state == State.START or state == State.GAME_OVER)
		and not accessibility_dragging
	)
	for entry in accessibility_end_zones:
		var panel: Panel = entry["panel"]
		var fill: ColorRect = entry["fill"]
		var hold := float(entry["hold"])
		var hovered := active and panel.get_global_rect().has_point(mouse_pos)
		if hovered:
			hold += delta
			if hold >= ACCESSIBILITY_HOLD_TIME:
				hold = 0.0
				_adjust_accessibility_setting(String(entry["setting"]), float(entry["direction"]))
		else:
			hold = 0.0
		entry["hold"] = hold
		var ratio := clampf(hold / ACCESSIBILITY_HOLD_TIME, 0.0, 1.0)
		fill.size = Vector2(maxf(0.0, panel.size.x - 4.0) * ratio, maxf(0.0, panel.size.y - 4.0))
		fill.visible = ratio > 0.0


func _reset_accessibility_hover_state() -> void:
	for entry in accessibility_end_zones:
		entry["hold"] = 0.0
		var fill: ColorRect = entry["fill"]
		fill.size = Vector2.ZERO
		fill.visible = false


func _build_audio() -> void:
	audio_templates.clear()
	audio_templates["ring"] = _synthesize_ring_clip()
	audio_templates["powerup"] = _synthesize_powerup_clip()
	audio_templates["pulse"] = _synthesize_low_pulse_clip()
	audio_templates["impact"] = _synthesize_impact_clip()
	audio_templates["bomb"] = _synthesize_bomb_clip()
	audio_templates["hover"] = _synthesize_hover_clip()
	audio_generator = AudioStreamGenerator.new()
	audio_generator.mix_rate = AUDIO_MIX_RATE
	audio_generator.buffer_length = AUDIO_BUFFER_LENGTH
	synth_player = AudioStreamPlayer.new()
	synth_player.name = "ProceduralSynth"
	synth_player.stream = audio_generator
	synth_player.volume_db = AUDIO_VOLUME_DB
	add_child(synth_player)
	synth_player.play()
	audio_playback = synth_player.get_stream_playback() as AudioStreamGeneratorPlayback

	music_generator = AudioStreamGenerator.new()
	music_generator.mix_rate = MUSIC_MIX_RATE
	music_generator.buffer_length = MUSIC_BUFFER_LENGTH
	music_player = AudioStreamPlayer.new()
	music_player.name = "ArcadeRunnerMusic"
	music_player.stream = music_generator
	music_player.volume_db = MUSIC_AMBIENT_DB
	add_child(music_player)
	music_player.play()
	music_playback = music_player.get_stream_playback() as AudioStreamGeneratorPlayback
	_fill_music_audio()
	_update_audio_label()


func _synthesize_ring_clip() -> PackedVector2Array:
	var duration := 0.58
	var frames := int(duration * AUDIO_MIX_RATE)
	var clip := PackedVector2Array()
	clip.resize(frames)
	var base_f := 392.0
	var fifth_f := 587.33
	var octave_f := 783.99
	var delay_two := 0.045
	var delay_tail := 0.10
	for i in range(frames):
		var t := float(i) / AUDIO_MIX_RATE
		var release := clampf((duration - t) / 0.09, 0.0, 1.0)
		var attack := clampf(t / 0.004, 0.0, 1.0)
		var main_env := attack * exp(-t * 8.6)
		var p1 := TAU * base_f * t
		var pluck := sin(p1) * 0.5 + sin(p1 * 2.0) * 0.22 + sin(p1 * 3.0) * 0.11 + sin(p1 * 4.0) * 0.045
		var t2 := maxf(0.0, t - delay_two)
		var second_env := 0.0
		if t >= delay_two:
			second_env = clampf((t - delay_two) / 0.004, 0.0, 1.0) * exp(-(t - delay_two) * 8.0)
		var p2 := TAU * fifth_f * t2
		var second := sin(p2) * 0.46 + sin(p2 * 2.0) * 0.2 + sin(p2 * 3.0) * 0.09
		var tail_env := 0.0
		if t >= delay_tail:
			tail_env = clampf((t - delay_tail) / 0.016, 0.0, 1.0) * exp(-(t - delay_tail) * 5.4)
		var shimmer := sin(TAU * octave_f * 2.0 * t + 2.4 * sin(TAU * 11.0 * t)) * 0.13
		shimmer += sin(TAU * octave_f * 3.0 * t + 3.0 * sin(TAU * 13.0 * t)) * 0.075
		shimmer += sin(TAU * octave_f * 4.0 * t) * 0.035 * exp(-t * 7.0)
		var tail := shimmer * tail_env * (0.82 + 0.18 * sin(t * 56.0))
		var sample := (pluck * main_env * 0.56 + second * second_env * 0.46 + tail * 0.62) * release * 0.46
		var pan := 0.14 * sin(t * 26.0 + 0.4)
		clip[i] = Vector2(sample * (1.0 - pan), sample * (1.0 + pan))
	return clip


func _synthesize_powerup_clip() -> PackedVector2Array:
	var duration := 0.76
	var frames := int(duration * AUDIO_MIX_RATE)
	var clip := PackedVector2Array()
	clip.resize(frames)
	var notes := [523.25, 659.25, 783.99, 1046.5, 1318.51, 1567.98]
	var note_time := 0.085
	var arp_end := note_time * float(notes.size())
	for i in range(frames):
		var t := float(i) / AUDIO_MIX_RATE
		var sample := 0.0
		var pan := 0.0
		var release := clampf((duration - t) / 0.1, 0.0, 1.0)
		if t < arp_end:
			var note_index := mini(int(t / note_time), notes.size() - 1)
			var local_t := t - float(note_index) * note_time
			var frequency: float = notes[note_index]
			var phase := TAU * frequency * local_t
			var attack := clampf(local_t / 0.005, 0.0, 1.0)
			var note_env := attack * exp(-local_t * 6.0)
			var gate := 1.0
			if note_index < notes.size() - 1:
				gate = clampf((note_time - local_t) / 0.018, 0.0, 1.0)
			var wave := sin(phase) * 0.58 + sin(phase * 2.0) * 0.27 + sin(phase * 3.0) * 0.1 + sin(phase * 4.0) * 0.045
			sample = wave * note_env * gate * 0.36
			pan = 0.28 * sin(float(note_index) * 1.05 + t * 12.0)
		var tail_t := maxf(0.0, t - arp_end + 0.08)
		var tail_env := 0.0
		if t > arp_end - 0.06:
			tail_env = clampf((t - (arp_end - 0.06)) / 0.03, 0.0, 1.0) * exp(-tail_t * 7.0)
		var tail := sin(TAU * 2093.0 * t + 2.2 * sin(TAU * 9.0 * t)) * 0.12
		tail += sin(TAU * 2637.02 * t + 2.8 * sin(TAU * 11.0 * t)) * 0.08
		tail += sin(TAU * 3135.96 * t) * 0.04
		sample += tail * tail_env * 0.52
		sample *= release
		pan *= 0.72
		clip[i] = Vector2(sample * (1.0 - pan), sample * (1.0 + pan))
	return clip


func _synthesize_low_pulse_clip() -> PackedVector2Array:
	var duration := 0.26
	var frames := int(duration * AUDIO_MIX_RATE)
	var clip := PackedVector2Array()
	clip.resize(frames)
	var f0 := 210.0
	var f1 := 145.0
	var slide := 0.20
	for i in range(frames):
		var t := float(i) / AUDIO_MIX_RATE
		var attack := clampf(t / 0.012, 0.0, 1.0)
		var release := clampf((duration - t) / 0.035, 0.0, 1.0)
		var env := attack * release * exp(-t * 7.5)
		var phase := 0.0
		if t < slide:
			phase = TAU * (f0 * t + (f1 - f0) * t * t / (2.0 * slide))
		else:
			phase = TAU * (f0 * slide + (f1 - f0) * slide * 0.5 + f1 * (t - slide))
		var wave := sin(phase) * 0.65 + sin(phase * 2.0) * 0.22 + sin(phase * 0.5) * 0.13
		var sample := wave * env * 0.30
		var pan := 0.05 * sin(t * 11.0)
		clip[i] = Vector2(sample * (1.0 - pan), sample * (1.0 + pan))
	return clip


func _synthesize_impact_clip() -> PackedVector2Array:
	var duration := 0.56
	var frames := int(duration * AUDIO_MIX_RATE)
	var clip := PackedVector2Array()
	clip.resize(frames)
	var f0 := 118.0
	var f1 := 33.0
	var slide := 0.34
	var noise_state := 1357924681
	var low_noise := 0.0
	for i in range(frames):
		var t := float(i) / AUDIO_MIX_RATE
		var attack := clampf(t / 0.004, 0.0, 1.0)
		var release := clampf((duration - t) / 0.08, 0.0, 1.0)
		var boom_env := attack * release * exp(-t * 5.4)
		var phase := 0.0
		if t < slide:
			phase = TAU * (f0 * t + (f1 - f0) * t * t / (2.0 * slide))
		else:
			phase = TAU * (f0 * slide + (f1 - f0) * slide * 0.5 + f1 * (t - slide))
		var sub := sin(phase) * 0.72 + sin(phase * 2.0) * 0.16 + sin(phase * 0.5) * 0.12
		noise_state = (noise_state * 1664525 + 1013904223) & 0x7fffffff
		var white := float(noise_state) / 1073741823.5 - 1.0
		low_noise += (white - low_noise) * 0.18
		var high_noise := white - low_noise
		var burst_env := clampf(t / 0.003, 0.0, 1.0) * exp(-t * 9.0) * release
		var band := low_noise * 0.55 + high_noise * 0.95
		var burst := band * burst_env * (0.65 + 0.35 * sin(TAU * 68.0 * t))
		var click := sin(TAU * 1850.0 * t) * exp(-t * 75.0) * 0.28 * release
		var sample := (sub * boom_env * 0.72 + burst * 0.42 + click) * 0.72
		var pan := 0.035 * sin(t * 15.0)
		clip[i] = Vector2(sample * (1.0 - pan), sample * (1.0 + pan))
	return clip


func _synthesize_bomb_clip() -> PackedVector2Array:
	var duration := 0.92
	var frames := int(duration * AUDIO_MIX_RATE)
	var clip := PackedVector2Array()
	clip.resize(frames)
	var f0 := 78.0
	var f1 := 25.0
	var slide := 0.5
	var noise_state := 246813579
	var low_noise := 0.0
	for i in range(frames):
		var t := float(i) / AUDIO_MIX_RATE
		var attack := clampf(t / 0.003, 0.0, 1.0)
		var release := clampf((duration - t) / 0.14, 0.0, 1.0)
		var boom_env := attack * release * exp(-t * 3.7)
		var phase := 0.0
		if t < slide:
			phase = TAU * (f0 * t + (f1 - f0) * t * t / (2.0 * slide))
		else:
			phase = TAU * (f0 * slide + (f1 - f0) * slide * 0.5 + f1 * (t - slide))
		var sub := sin(phase) * 0.78 + sin(phase * 2.0) * 0.18 + sin(phase * 0.5) * 0.12
		noise_state = (noise_state * 1664525 + 1013904223) & 0x7fffffff
		var white := float(noise_state) / 1073741823.5 - 1.0
		low_noise += (white - low_noise) * 0.11
		var high_noise := white - low_noise
		var crack_env := clampf(t / 0.0015, 0.0, 1.0) * exp(-t * 17.0) * release
		var crack := high_noise * crack_env * 0.55 + sin(TAU * 1900.0 * t) * exp(-t * 62.0) * 0.18 * release
		var burst_env := clampf((t - 0.012) / 0.028, 0.0, 1.0) * exp(-maxf(0.0, t - 0.012) * 7.2) * release
		var burst := (low_noise * 0.62 + high_noise * 0.72) * burst_env
		var hiss_env := clampf((t - 0.05) / 0.12, 0.0, 1.0) * exp(-maxf(0.0, t - 0.05) * 5.4) * release
		var sizzle := (high_noise * 0.34 + white * 0.16) * hiss_env
		var sample := (sub * boom_env * 0.78 + burst * 0.46 + crack * 0.5 + sizzle * 0.2) * 0.9
		var pan := 0.12 * sin(t * 22.0)
		clip[i] = Vector2(sample * (1.0 - pan), sample * (1.0 + pan))
	return clip


func _synthesize_hover_clip() -> PackedVector2Array:
	var duration := 0.24
	var frames := int(duration * AUDIO_MIX_RATE)
	var clip := PackedVector2Array()
	clip.resize(frames)
	var noise_state := 987654321
	var low_noise := 0.0
	for i in range(frames):
		var t := float(i) / AUDIO_MIX_RATE
		var release := clampf((duration - t) / 0.07, 0.0, 1.0)
		var tick_env := clampf(t / 0.005, 0.0, 1.0) * exp(-t * 24.0)
		var tick_phase := TAU * (640.0 * t + 260.0 * t * t)
		var tick := sin(tick_phase) * 0.42 + sin(tick_phase * 2.0) * 0.12
		noise_state = (noise_state * 1103515245 + 12345) & 0x7fffffff
		var white := float(noise_state) / 1073741823.5 - 1.0
		low_noise += (white - low_noise) * 0.16
		var high_noise := white - low_noise
		var whoosh_env := clampf(t / 0.026, 0.0, 1.0) * exp(-maxf(0.0, t - 0.022) * 11.0)
		var whoosh := (white * 0.22 + high_noise * 0.55 + low_noise * 0.6) * whoosh_env * 0.42
		var sample := tick * tick_env * release * 0.5 + whoosh
		var pan := 0.1 * sin(t * 30.0)
		clip[i] = Vector2(sample * (1.0 - pan), sample * (1.0 + pan))
	return clip


func _play_audio_clip(kind: String, pitch: float = 1.0, gain: float = 1.0) -> void:
	if muted or not audio_templates.has(kind):
		return
	if audio_clips.size() >= MAX_AUDIO_CLIPS:
		audio_clips.remove_at(0)
	audio_clips.append({
		"samples": audio_templates[kind],
		"position": 0.0,
		"pitch": clampf(pitch, 0.5, 2.5),
		"gain": gain,
		"done": false
	})


func _play_ui_tick(pitch: float = 1.0) -> void:
	if ui_tick_cooldown > 0.0:
		return
	ui_tick_cooldown = 0.045
	_play_audio_clip("hover", pitch, 0.68)


func _update_low_energy_audio(delta: float) -> void:
	if energy > 0.0 and energy < LOW_ENERGY_THRESHOLD:
		low_energy_pulse_timer -= delta
		if low_energy_pulse_timer <= 0.0:
			low_energy_pulse_timer = LOW_ENERGY_PULSE_INTERVAL
			var urgency := clampf((LOW_ENERGY_THRESHOLD - energy) / LOW_ENERGY_THRESHOLD, 0.0, 1.0)
			_play_audio_clip("pulse", 1.0 + urgency * 0.16, 0.9)
	else:
		low_energy_pulse_timer = 0.0


func _fill_synth_audio() -> void:
	if audio_playback == null or muted:
		return
	var frames := audio_playback.get_frames_available()
	if frames <= 0:
		return
	for _frame in range(frames):
		var left := 0.0
		var right := 0.0
		for i in range(audio_clips.size()):
			var voice: Dictionary = audio_clips[i]
			if voice["done"]:
				continue
			var samples: PackedVector2Array = voice["samples"]
			var position := float(voice["position"])
			var index := int(position)
			if index >= samples.size():
				voice["done"] = true
				continue
			var sample := samples[index]
			var voice_gain := float(voice["gain"])
			left += sample.x * voice_gain
			right += sample.y * voice_gain
			voice["position"] = position + float(voice["pitch"])
		audio_playback.push_frame(Vector2(_soft_limit(left), _soft_limit(right)))
	for i in range(audio_clips.size() - 1, -1, -1):
		var done_voice: Dictionary = audio_clips[i]
		if done_voice["done"]:
			audio_clips.remove_at(i)


func _apply_music_state(previous_state: int = -1) -> void:
	if music_player == null:
		return
	if state == State.PLAYING:
		if previous_state != State.PAUSED and previous_state != State.PLAYING:
			music_time = 0.0
			music_bass_phase = 0.0
			music_arp_phase = 0.0
		music_mode = 1
		music_player.volume_db = MUSIC_PLAYING_DB
	elif state == State.PAUSED:
		music_mode = 0
		music_player.volume_db = MUSIC_PAUSED_DB
	else:
		music_mode = 0
		music_player.volume_db = MUSIC_AMBIENT_DB


func _fill_music_audio() -> void:
	if music_playback == null or muted:
		return
	var frames := music_playback.get_frames_available()
	if frames <= 0:
		return
	var dt := 1.0 / MUSIC_MIX_RATE
	var step_time := 60.0 / MUSIC_BPM / 4.0
	var chord_time := step_time * 16.0
	for _frame in range(frames):
		var t := music_time
		var left := 0.0
		var right := 0.0
		music_noise_state = (music_noise_state * 1664525 + 1013904223) & 0x7fffffff
		var white := float(music_noise_state) / 1073741823.5 - 1.0
		music_noise_low += (white - music_noise_low) * 0.12
		var high_noise := white - music_noise_low
		if music_mode == 1:
			var step_pos: float = t / step_time
			var step_index := int(floorf(step_pos)) % 16
			var step_t: float = (step_pos - floorf(step_pos)) * step_time
			var chord_index := int(floorf(t / chord_time)) % 4

			var kick_active := step_index == 0 or step_index == 4 or step_index == 8 or step_index == 12 or step_index == 14
			if kick_active:
				var kick_phase: float = TAU * (52.0 * step_t + 3.0 * (1.0 - exp(-step_t * 40.0)))
				var kick_env: float = clampf(step_t / 0.002, 0.0, 1.0) * exp(-step_t * 15.0)
				var kick: float = sin(kick_phase) * kick_env * 0.34
				left += kick
				right += kick

			if step_index == 4 or step_index == 12:
				var snare_env := clampf(step_t / 0.002, 0.0, 1.0) * exp(-step_t * 20.0)
				var snare_body := sin(TAU * 186.0 * step_t) * exp(-step_t * 28.0) * 0.11
				var snare_noise := high_noise * snare_env * 0.19
				left += snare_body + snare_noise
				right += snare_body + snare_noise * 0.92

			var hat_env := clampf(step_t / 0.0015, 0.0, 1.0) * exp(-step_t * 58.0)
			var hat_gain := 0.094 if step_index % 2 == 1 else 0.052
			var hat := high_noise * hat_env * hat_gain
			left += hat * 0.9
			right += hat * 1.1

			var bass_freq: float = float(music_bass_roots[chord_index]) * float(music_bass_pattern[step_index % music_bass_pattern.size()])
			music_bass_phase += TAU * bass_freq * dt
			var bass_env := clampf(step_t / 0.004, 0.0, 1.0) * clampf((step_time - step_t) / 0.022, 0.0, 1.0) * exp(-step_t * 6.2)
			var bass_wave := sin(music_bass_phase) * 0.64 + sin(music_bass_phase * 2.0) * 0.22 + sin(music_bass_phase * 3.0) * 0.08
			var bass_sample := bass_wave * bass_env * 0.19
			left += bass_sample
			right += bass_sample

			var arp_index := step_index % 8
			var arp_freq: float = float(music_arp_notes[chord_index][arp_index])
			music_arp_phase += TAU * arp_freq * dt
			var arp_env := clampf(step_t / 0.004, 0.0, 1.0) * clampf((step_time - step_t) / 0.018, 0.0, 1.0) * exp(-step_t * 9.0)
			var arp_wave := sin(music_arp_phase) * 0.62 + sin(music_arp_phase * 2.0) * 0.23 + sin(music_arp_phase * 3.0) * 0.08
			var arp_sample := arp_wave * arp_env * 0.072
			var arp_pan := 0.42 if (step_index % 2 == 0) else -0.42
			left += arp_sample * (1.0 - arp_pan)
			right += arp_sample * (1.0 + arp_pan)

			var pad_pos: float = t / chord_time
			var pad_t: float = (pad_pos - floorf(pad_pos)) * chord_time
			var pad_env: float = pow(maxf(sin(PI * clampf(pad_t / chord_time, 0.0, 1.0)), 0.0), 1.2)
			var chord: Array = music_pad_notes[chord_index]
			for v in range(chord.size()):
				var pad_freq: float = chord[v]
				music_pad_phases[v] = float(music_pad_phases[v]) + TAU * pad_freq * dt
				var pad_phase := float(music_pad_phases[v])
				var pad_voice := sin(pad_phase) * 0.6 + sin(pad_phase * 2.0) * 0.09
				var pad_pan := -0.42 + 0.84 * float(v) / 3.0
				var pad_sample := pad_voice * pad_env * 0.035
				left += pad_sample * (1.0 - pad_pan)
				right += pad_sample * (1.0 + pad_pan)
		else:
			var chord_pos := t / MUSIC_PAD_CHORD_TIME
			var chord_index := int(floor(chord_pos)) % 4
			var local_t: float = (chord_pos - floor(chord_pos)) * MUSIC_PAD_CHORD_TIME
			var pad_env := pow(maxf(sin(PI * clampf(local_t / MUSIC_PAD_CHORD_TIME, 0.0, 1.0)), 0.0), 1.35)
			var lfo := 0.86 + 0.14 * sin(t * 0.42)
			var chord: Array = music_pad_notes[chord_index]
			for v in range(chord.size()):
				var freq: float = chord[v]
				music_pad_phases[v] = float(music_pad_phases[v]) + TAU * freq * dt
				var ph := float(music_pad_phases[v])
				var voice := sin(ph) * 0.58 + sin(ph * 2.0) * 0.1 + sin(ph * 3.0) * 0.035
				var pan := -0.32 + 0.64 * float(v) / 3.0
				var vs := voice * pad_env * lfo * 0.052
				left += vs * (1.0 - pan)
				right += vs * (1.0 + pan)
			var shimmer := sin(TAU * 0.55 * t) * 0.025 * pad_env
			left += shimmer
			right -= shimmer
		music_time += dt
		music_playback.push_frame(Vector2(_soft_limit(left), _soft_limit(right)))


func _soft_limit(value: float) -> float:
	if value > 0.8:
		return 0.8 + 0.15 * tanh((value - 0.8) / 0.15)
	if value < -0.8:
		return -0.8 - 0.15 * tanh((-value - 0.8) / 0.15)
	return value


func _clear_audio_clips() -> void:
	audio_clips.clear()
	low_energy_pulse_timer = 0.0


func _toggle_mute() -> void:
	muted = not muted
	_clear_audio_clips()
	if synth_player != null:
		if muted:
			synth_player.volume_db = AUDIO_MUTE_DB
			synth_player.stop()
			audio_playback = null
		else:
			synth_player.volume_db = AUDIO_VOLUME_DB
			synth_player.play()
			audio_playback = synth_player.get_stream_playback() as AudioStreamGeneratorPlayback
	if music_player != null:
		if muted:
			music_player.volume_db = AUDIO_MUTE_DB
			music_player.stop()
			music_playback = null
		else:
			_apply_music_state(state)
			music_player.play()
			music_playback = music_player.get_stream_playback() as AudioStreamGeneratorPlayback
			_fill_music_audio()
	_update_audio_label()


func _update_audio_label() -> void:
	if audio_label == null:
		return
	audio_label.text = "AUDIO: OFF  [M]" if muted else "AUDIO: ON  [M]"
	audio_label.add_theme_color_override(
		"font_color",
		PLAYER_CORAL if muted else RING_EMERALD
	)


func _set_state(next_state: int) -> void:
	var previous_state := state
	state = next_state
	hover_was_inside = false
	_apply_music_state(previous_state)
	_reset_accessibility_hover_state()
	if accessibility_panel != null:
		accessibility_panel.visible = state == State.START or state == State.GAME_OVER
	hover_fill.size = Vector2.ZERO
	var hover_accent := PLAYER_CORAL if state == State.GAME_OVER else RING_EMERALD
	hover_fill.color = Color(hover_accent.r, hover_accent.g, hover_accent.b, 0.2)
	_reset_pause_menu_state()
	if center_overlay != null:
		center_overlay.offset_bottom = -140.0 if state == State.GAME_OVER else 0.0
	_reset_telemetry_download_state()
	if telemetry_download_button != null:
		telemetry_download_button.visible = state == State.GAME_OVER
	pause_entry_hold = 0.0
	_render_pause_entry()
	if pause_entry_panel != null:
		pause_entry_panel.visible = state == State.PLAYING
	if pause_overlay != null:
		pause_overlay.visible = state == State.PAUSED
	if rival_root != null:
		rival_root.visible = state == State.PLAYING or state == State.PAUSED
	if sector_banner_label != null:
		sector_banner_label.visible = state == State.PLAYING and sector_banner_time > 0.0
	if elimination_banner_label != null:
		elimination_banner_label.visible = state == State.PLAYING and elimination_banner_time > 0.0
	if state == State.START:
		status_label.text = "GYRO RUN"
		status_label.visible = true
		hover_label.text = "HOVER TO START"
		hover_panel.visible = true
		hover_progress = 0.0
	elif state == State.PLAYING:
		status_label.visible = false
		hover_panel.visible = false
		hover_progress = 0.0
	elif state == State.PAUSED:
		status_label.visible = false
		hover_panel.visible = false
		hover_progress = 0.0
	elif state == State.GAME_OVER:
		status_label.text = "GAME OVER"
		status_label.visible = true
		hover_label.text = "HOVER TO RETRY"
		hover_panel.visible = true
		hover_progress = 0.0
	if reticle != null:
		reticle.visible = state == State.PLAYING


func _start_run() -> void:
	_save_high_score()
	_clear_audio_clips()
	_clear_entities()
	_clear_sparks()
	low_energy_pulse_timer = 0.0
	score = 0
	combo = 1
	reticle_align = 0.0
	energy = 100.0
	speed = START_SPEED
	run_time = 0.0
	shake_time = 0.0
	shake_power = 0.0
	hit_flash_alpha = 0.0
	telemetry_rows.clear()
	telemetry_exported = false
	telemetry_sample_accumulator = 0.0
	telemetry_error_sum = 0.0
	ring_spawn_timer = 0.8
	obstacle_spawn_timer = ARCADE_HAZARD_START
	obstacle_bag.clear()
	arcade_obstacle_count = 0
	statue_spawn_timer = STATUE_SPAWN_START
	powerup_timers = [0.0, 0.0, 0.0]
	powerup_spawn_timer = POWERUP_SPAWN_START
	powerup_bag.clear()
	laser_gate_spawn_timer = LASER_GATE_SPAWN_START
	blade_cross_timer = BLADE_SPAWN_START
	iris_spawn_timer = IRIS_SPAWN_START
	well_spawn_timer = WELL_SPAWN_START
	hover_whoosh_cooldown = 0.0
	ui_tick_cooldown = 0.0
	sector = 1
	sector_rings = 0
	sector_banner_time = 0.0
	if sector_banner_label != null:
		sector_banner_label.visible = false
		sector_banner_label.modulate.a = 1.0
	elimination_banner_time = 0.0
	elimination_banner_queue.clear()
	if elimination_banner_label != null:
		elimination_banner_label.visible = false
		elimination_banner_label.modulate.a = 1.0
	_apply_sector_palette(0)
	_reset_rivals()
	ship.position = Vector3.ZERO
	ship.rotation = Vector3.ZERO
	ship_velocity = Vector3.ZERO
	camera_base_pos = Vector3(0.0, 2.0, 7.5)
	camera.position = camera_base_pos
	camera.fov = BASE_FOV
	camera.look_at(Vector3(0.0, 0.5, -10.0), Vector3.UP)
	_spawn_ring_at(Vector3(-3.1, 0.6, -52.0), RING_CYAN)
	_spawn_ring_at(Vector3(3.0, -0.8, -76.0), RING_EMERALD)
	_set_state(State.PLAYING)
	reticle.position = Vector3(ship.position.x, ship.position.y, RETICLE_Z)
	_apply_reticle_color(Color(RING_CYAN.r, RING_CYAN.g, RING_CYAN.b, 0.72))
	_update_hud()


func _game_over() -> void:
	energy = 0.0
	low_energy_pulse_timer = 0.0
	_break_combo()
	if score > high_score:
		high_score = score
	_save_high_score()
	if not telemetry_exported:
		telemetry_exported = true
		_export_telemetry()
	_set_state(State.GAME_OVER)
	_update_hud()


func _clear_entities() -> void:
	for entry in rings:
		var ring_node: Node3D = entry["node"]
		if is_instance_valid(ring_node):
			ring_node.queue_free()
	rings.clear()
	for entry in obstacles:
		var obstacle_node: Node3D = entry["node"]
		if is_instance_valid(obstacle_node):
			obstacle_node.queue_free()
	obstacles.clear()
	for entry in powerups:
		var powerup_node: Node3D = entry["node"]
		if is_instance_valid(powerup_node):
			powerup_node.queue_free()
	powerups.clear()
	for entry in laser_gates:
		var gate_node: Node3D = entry["node"]
		if is_instance_valid(gate_node):
			gate_node.queue_free()
	laser_gates.clear()
	for entry in blade_crosses:
		var blade_node: Node3D = entry["node"]
		if is_instance_valid(blade_node):
			blade_node.queue_free()
	blade_crosses.clear()
	for entry in iris_gates:
		var iris_node: Node3D = entry["node"]
		if is_instance_valid(iris_node):
			iris_node.queue_free()
	iris_gates.clear()
	for entry in gravity_wells:
		var well_node: Node3D = entry["node"]
		if is_instance_valid(well_node):
			well_node.queue_free()
	gravity_wells.clear()
	for entry in half_tunnel_blockers:
		var blocker_node: Node3D = entry["node"]
		if is_instance_valid(blocker_node):
			blocker_node.queue_free()
	half_tunnel_blockers.clear()
	for entry in sweeper_beams:
		var beam_node: Node3D = entry["node"]
		if is_instance_valid(beam_node):
			beam_node.queue_free()
	sweeper_beams.clear()
	for entry in sliding_gates:
		var gate_node: Node3D = entry["node"]
		if is_instance_valid(gate_node):
			gate_node.queue_free()
	sliding_gates.clear()
	for entry in side_statues:
		var statue_node: Node3D = entry["node"]
		if is_instance_valid(statue_node):
			statue_node.queue_free()
	side_statues.clear()
	for entry in bombs:
		var bomb_node: Node3D = entry["node"]
		if is_instance_valid(bomb_node):
			bomb_node.queue_free()
		var entry_ring: MeshInstance3D = entry["blast_ring"]
		if is_instance_valid(entry_ring):
			entry_ring.queue_free()
	bombs.clear()
	for entry in bomb_explosions:
		var explosion_node: Node3D = entry["node"]
		if is_instance_valid(explosion_node):
			explosion_node.queue_free()
	bomb_explosions.clear()


func _flight_target_for_mouse(mouse_pos: Vector2) -> Vector3:
	var rect := get_viewport().get_visible_rect()
	var nx := clampf((mouse_pos.x - rect.position.x) / maxf(rect.size.x, 1.0), 0.0, 1.0)
	var ny := clampf((mouse_pos.y - rect.position.y) / maxf(rect.size.y, 1.0), 0.0, 1.0)
	var target := Vector3(lerpf(-FLIGHT_X, FLIGHT_X, nx), lerpf(FLIGHT_Y, -FLIGHT_Y, ny), 0.0)
	target.x = clampf(target.x * flight_sensitivity, -FLIGHT_X, FLIGHT_X)
	target.y = clampf(target.y * flight_sensitivity, -FLIGHT_Y, FLIGHT_Y)
	return target


func _get_flight_target() -> Vector3:
	return _flight_target_for_mouse(get_viewport().get_mouse_position())


func _update_ship(delta: float) -> void:
	var target := _get_flight_target()
	var previous_position := ship.position
	var follow_weight := 1.0 - exp(-9.0 * delta)
	var next_position := ship.position.lerp(target, follow_weight)
	if state == State.PLAYING:
		var gravity_pull := _gravity_pull_offset(delta)
		next_position.x = clampf(next_position.x + gravity_pull.x * delta, -FLIGHT_X + 0.2, FLIGHT_X - 0.2)
		next_position.y = clampf(next_position.y + gravity_pull.y * delta, -FLIGHT_Y + 0.2, FLIGHT_Y - 0.2)
	ship.position = next_position
	var frame_velocity := (ship.position - previous_position) / maxf(delta, 0.0001)
	ship_velocity = ship_velocity.lerp(frame_velocity, 1.0 - exp(-12.0 * delta))
	var roll_target := clampf(-ship_velocity.x * 0.022, -0.62, 0.62)
	var pitch_target := clampf(ship_velocity.y * 0.014, -0.3, 0.3)
	ship.rotation.z = lerp_angle(ship.rotation.z, roll_target, 1.0 - exp(-10.0 * delta))
	ship.rotation.x = lerp_angle(ship.rotation.x, pitch_target, 1.0 - exp(-8.0 * delta))


func _update_camera(delta: float) -> void:
	var desired_position := Vector3(ship.position.x * 0.72, 2.0 + ship.position.y * 0.08, 7.5)
	var follow_weight := 1.0 - exp(-4.6 * delta)
	camera_base_pos = camera_base_pos.lerp(desired_position, follow_weight)
	var look_target := Vector3(ship.position.x * 0.82, ship.position.y * 0.72 + 0.5, -10.0)
	camera.position = camera_base_pos
	camera.look_at(look_target, Vector3.UP)
	var target_fov := BASE_FOV
	if state == State.PLAYING:
		var speed_ratio := clampf((speed - START_SPEED) / (MAX_SPEED - START_SPEED), 0.0, 1.0)
		var combo_ratio := clampf(float(combo - 1) / float(MAX_COMBO - 1), 0.0, 1.0)
		target_fov = BASE_FOV + SPEED_FOV_BONUS * speed_ratio + COMBO_FOV_BONUS * combo_ratio
	camera.fov = lerpf(camera.fov, target_fov, 1.0 - exp(-3.4 * delta))
	if shake_time > 0.0:
		shake_time = maxf(0.0, shake_time - delta)
		var falloff := shake_time / SHAKE_DURATION
		var amplitude := shake_power * falloff * 0.35
		camera.position = camera_base_pos + Vector3(
			rng.randf_range(-amplitude, amplitude),
			rng.randf_range(-amplitude, amplitude),
			rng.randf_range(-amplitude, amplitude) * 0.2
		)


func _update_grid(delta: float) -> void:
	var scroll_speed := 13.0
	if state == State.PLAYING:
		scroll_speed = speed
	elif state == State.GAME_OVER:
		scroll_speed = 5.0
	var dz := scroll_speed * delta
	for line in grid_segments:
		line.position.z += dz
		if line.position.z > GRID_RECYCLE_Z:
			line.position.z -= GRID_SPAN


func _update_flame() -> void:
	var speed_ratio := 0.0
	if state == State.PLAYING:
		speed_ratio = clampf((speed - START_SPEED) / (MAX_SPEED - START_SPEED), 0.0, 1.0)
	elif state == State.GAME_OVER:
		speed_ratio = 0.08
	var flame_length := 0.82 + 0.52 * speed_ratio
	for entry in engine_exhausts:
		var flame: MeshInstance3D = entry["flame"]
		flame.scale = Vector3(1.0, flame_length, 1.0)
		var core: MeshInstance3D = entry["core"]
		var core_scale := 0.9 + 0.14 * speed_ratio
		core.scale = Vector3(core_scale, 1.0, core_scale)
		var segments: Array = entry["segments"]
		for j in range(segments.size()):
			var segment: MeshInstance3D = segments[j]
			var trail_index := j % 4
			var base_width := 0.085 - float(trail_index) * 0.012
			var width_scale := base_width * (0.86 + 0.16 * speed_ratio)
			var length_scale := 0.34 * (0.66 + 0.46 * speed_ratio)
			segment.scale = Vector3(width_scale, 0.045, length_scale)


func _update_play(delta: float) -> void:
	run_time += delta
	var sector_steps := float(maxi(0, sector - 1))
	var speed_floor := START_SPEED + sector_steps * SECTOR_SPEED_FLOOR_BONUS
	var speed_cap := MAX_SPEED + sector_steps * SECTOR_SPEED_CAP_BONUS
	var speed_accel := SPEED_ACCEL * (1.0 + SECTOR_SPEED_ACCEL_SCALE * sector_steps)
	speed = minf(speed_cap, speed_floor + speed_accel * run_time)
	player_progress += speed * delta
	_update_powerup_timers(delta)
	_update_spawning(delta)
	_update_powerups(delta)
	_update_rings(delta)
	_update_obstacles(delta)
	_update_half_tunnel_blockers(delta)
	_update_sweeper_beams(delta)
	_update_sliding_gates(delta)
	_update_side_statues(delta)
	_update_bombs(delta)
	_update_laser_gates(delta)
	_update_blade_crosses(delta)
	_update_iris_gates(delta)
	_update_gravity_wells(delta)
	_update_rivals(delta)
	_update_sector_banner(delta)
	_update_elimination_banner(delta)
	if powerup_timers[POWERUP_OVERDRIVE] <= 0.0:
		var drain_scale := 1.0 + ENERGY_DRAIN_SECTOR_SCALE * sector_steps
		energy = maxf(0.0, energy - ENERGY_DRAIN * drain_scale * delta)
	_update_low_energy_audio(delta)


func _hazard_interval_scale() -> float:
	return maxf(HAZARD_INTERVAL_MIN_FACTOR, 1.0 - HAZARD_INTERVAL_SECTOR_SCALE * float(maxi(0, sector - 1)))


func _scaled_hazard_interval(min_interval: float, max_interval: float) -> float:
	return rng.randf_range(min_interval, max_interval) * _hazard_interval_scale()


func _hazard_lane_clear(clearance: float) -> bool:
	for entry in rings:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + clearance:
			return false
	for entry in obstacles:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + clearance:
			return false
	for entry in powerups:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + clearance:
			return false
	for entry in laser_gates:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + clearance:
			return false
	for entry in blade_crosses:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + clearance:
			return false
	for entry in iris_gates:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + clearance:
			return false
	for entry in gravity_wells:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + clearance:
			return false
	for entry in half_tunnel_blockers:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + clearance:
			return false
	for entry in sweeper_beams:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + clearance:
			return false
	for entry in sliding_gates:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + clearance:
			return false
	return true


func _update_spawning(delta: float) -> void:
	ring_spawn_timer -= delta
	if ring_spawn_timer <= 0.0:
		if _spawn_ring():
			var ring_ramp := clampf(run_time / 45.0, 0.0, 1.0)
			ring_spawn_timer = lerpf(1.45, 0.95, ring_ramp)
		else:
			ring_spawn_timer = 0.15
	obstacle_spawn_timer -= delta
	if obstacle_spawn_timer <= 0.0:
		if _spawn_obstacle():
			var obstacle_ramp := clampf(run_time / 75.0, 0.0, 1.0)
			var sector_steps := float(maxi(0, sector - 1))
			var obstacle_scale := maxf(
				ARCADE_HAZARD_INTERVAL_MIN_FACTOR,
				1.0 - ARCADE_HAZARD_INTERVAL_SECTOR_SCALE * sector_steps
			)
			obstacle_spawn_timer = lerpf(
				ARCADE_HAZARD_INTERVAL_NEAR,
				ARCADE_HAZARD_INTERVAL_FAR,
				obstacle_ramp
			) * obstacle_scale
		else:
			obstacle_spawn_timer = 0.25
	powerup_spawn_timer -= delta
	if powerup_spawn_timer <= 0.0:
		if powerups.is_empty() and _spawn_powerup():
			powerup_spawn_timer = rng.randf_range(POWERUP_SPAWN_INTERVAL_MIN, POWERUP_SPAWN_INTERVAL_MAX)
		else:
			powerup_spawn_timer = 0.6
	if sector >= STATUE_MIN_SECTOR:
		statue_spawn_timer -= delta
		if statue_spawn_timer <= 0.0:
			if _spawn_side_statue():
				statue_spawn_timer = _scaled_hazard_interval(STATUE_INTERVAL_MIN, STATUE_INTERVAL_MAX)
			else:
				statue_spawn_timer = 0.7


func _spawn_position_clear(point: Vector2, min_distance: float) -> bool:
	for entry in rings:
		var node: Node3D = entry["node"]
		var ring_point := Vector2(node.position.x, node.position.y)
		if ring_point.distance_to(point) < min_distance:
			return false
	for entry in obstacles:
		var node: Node3D = entry["node"]
		var obstacle_point := Vector2(node.position.x, node.position.y)
		if obstacle_point.distance_to(point) < min_distance:
			return false
	for entry in iris_gates:
		var iris_node: Node3D = entry["node"]
		if iris_node.position.z <= SPAWN_Z + 12.0:
			return false
	for entry in blade_crosses:
		var blade_node: Node3D = entry["node"]
		if blade_node.position.z <= SPAWN_Z + 8.0:
			var blade_center: Vector2 = entry["center"]
			if blade_center.distance_to(point) < maxf(min_distance, 2.8):
				return false
	for entry in gravity_wells:
		var well_node: Node3D = entry["node"]
		if well_node.position.z <= SPAWN_Z + 8.0:
			var well_center := Vector2(well_node.position.x, well_node.position.y)
			if well_center.distance_to(point) < maxf(min_distance, WELL_PULL_RADIUS * 0.62):
				return false
	for entry in half_tunnel_blockers:
		var blocker_node: Node3D = entry["node"]
		if blocker_node.position.z <= SPAWN_Z + 12.0:
			return false
	for entry in sweeper_beams:
		var beam_node: Node3D = entry["node"]
		if beam_node.position.z <= SPAWN_Z + 12.0:
			return false
	for entry in sliding_gates:
		var gate_node: Node3D = entry["node"]
		if gate_node.position.z <= SPAWN_Z + 12.0:
			return false
	return true


func _spawn_ring() -> bool:
	var colors: Array[Color] = [RING_CYAN, RING_EMERALD]
	for attempt in range(14):
		var x := rng.randf_range(-5.4, 5.4)
		var y := rng.randf_range(-2.4, 2.4)
		if _spawn_position_clear(Vector2(x, y), 3.0):
			var moving := score >= MOVING_RING_SCORE and rng.randf() < MOVING_RING_CHANCE
			var color: Color = RING_EMERALD if moving else colors[rng.randi_range(0, colors.size() - 1)]
			_spawn_ring_at(Vector3(x, y, SPAWN_Z), color, moving)
			return true
	return false


func _spawn_ring_at(spawn_position: Vector3, base_color: Color, moving: bool = false) -> void:
	var ring := Node3D.new()
	ring.name = "TargetRing"
	ring.position = spawn_position
	ring.rotation_degrees.x = 90.0
	add_child(ring)

	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = "Torus"
	var torus := TorusMesh.new()
	torus.inner_radius = RING_INNER_RADIUS
	torus.outer_radius = RING_OUTER_RADIUS
	torus.rings = 32
	torus.ring_segments = 16
	mesh_instance.mesh = torus
	var material := _make_flat_material(base_color)
	mesh_instance.material_override = material
	ring.add_child(mesh_instance)

	var inner_material := _make_flat_material(base_color.lerp(Color.WHITE, 0.18))
	inner_material.transparency = BaseMaterial3D.TRANSPARENCY_ALPHA
	var inner_base: Color = inner_material.albedo_color
	inner_material.albedo_color = Color(inner_base.r, inner_base.g, inner_base.b, 0.82)
	var spinner := Node3D.new()
	spinner.name = "HoloSpinner"
	ring.add_child(spinner)
	var inner_ring := MeshInstance3D.new()
	inner_ring.name = "InnerHoloRing"
	var inner_torus := TorusMesh.new()
	inner_torus.inner_radius = 1.26
	inner_torus.outer_radius = 1.34
	inner_torus.rings = 36
	inner_torus.ring_segments = 8
	inner_ring.mesh = inner_torus
	inner_ring.material_override = inner_material
	spinner.add_child(inner_ring)
	var tick_mesh := BoxMesh.new()
	tick_mesh.size = Vector3(0.2, 0.045, 0.075)
	for i in range(4):
		var tick := MeshInstance3D.new()
		tick.name = "HoloTick"
		tick.mesh = tick_mesh
		tick.material_override = inner_material
		var angle := float(i) * TAU / 4.0 + PI * 0.25
		tick.position = Vector3(cos(angle) * 1.3, 0.0, sin(angle) * 1.3)
		tick.rotation.y = -angle
		spinner.add_child(tick)

	if moving:
		var halo := MeshInstance3D.new()
		halo.name = "BonusHalo"
		var halo_mesh := TorusMesh.new()
		halo_mesh.inner_radius = RING_OUTER_RADIUS + 0.17
		halo_mesh.outer_radius = RING_OUTER_RADIUS + 0.25
		halo_mesh.rings = 28
		halo_mesh.ring_segments = 8
		halo.mesh = halo_mesh
		halo.material_override = material
		ring.add_child(halo)

	var sway_axis := rng.randi_range(0, 1)
	var sway_amplitude := MOVING_RING_X_AMPLITUDE if sway_axis == 0 else MOVING_RING_Y_AMPLITUDE
	rings.append({
		"node": ring,
		"mesh": mesh_instance,
		"material": material,
		"inner_material": inner_material,
		"spinner": spinner,
		"spin_speed": rng.randf_range(1.4, 2.3) * (-1.0 if rng.randf() < 0.5 else 1.0),
		"base_color": base_color,
		"passed": false,
		"frozen": false,
		"flash": 0.0,
		"moving": moving,
		"center": Vector2(spawn_position.x, spawn_position.y),
		"sway_axis": sway_axis,
		"sway_amplitude": sway_amplitude,
		"sway_speed": rng.randf_range(MOVING_RING_SPEED_MIN, MOVING_RING_SPEED_MAX),
		"sway_phase": rng.randf_range(0.0, TAU),
		"rival_pass": [false, false, false]
	})


func _next_powerup_kind() -> int:
	if powerup_bag.is_empty():
		var fresh: Array = [POWERUP_MAGNET, POWERUP_SHIELD, POWERUP_OVERDRIVE]
		for i in range(fresh.size() - 1, 0, -1):
			var j := rng.randi_range(0, i)
			var swap = fresh[i]
			fresh[i] = fresh[j]
			fresh[j] = swap
		powerup_bag = fresh
	return int(powerup_bag.pop_back())


func _spawn_powerup() -> bool:
	if not powerups.is_empty():
		return false
	var farthest: Dictionary = {}
	var second: Dictionary = {}
	var farthest_z := 1e20
	var second_z := 1e20
	for entry in rings:
		if entry["passed"] or entry["frozen"]:
			continue
		var ring_node: Node3D = entry["node"]
		var z := ring_node.position.z
		if z > POWERUP_RING_Z_LIMIT:
			continue
		if z < farthest_z:
			second = farthest
			second_z = farthest_z
			farthest = entry
			farthest_z = z
		elif z < second_z:
			second = entry
			second_z = z

	var spawn_position := Vector3(rng.randf_range(-4.0, 4.0), rng.randf_range(-2.0, 2.0), SPAWN_Z)
	if not farthest.is_empty():
		var farthest_node: Node3D = farthest["node"]
		if not second.is_empty() and rng.randf() < 0.5:
			var second_node: Node3D = second["node"]
			spawn_position = (farthest_node.position + second_node.position) * 0.5
		else:
			spawn_position = farthest_node.position

	var kind := _next_powerup_kind()
	var orb := Node3D.new()
	orb.name = "PowerupOrb"
	orb.position = spawn_position
	add_child(orb)

	var mesh_instance := MeshInstance3D.new()
	mesh_instance.name = "Orb"
	mesh_instance.mesh = powerup_mesh
	mesh_instance.material_override = powerup_materials[kind]
	orb.add_child(mesh_instance)

	powerups.append({
		"node": orb,
		"mesh": mesh_instance,
		"kind": kind,
		"base": spawn_position,
		"age": 0.0,
		"checked": false
	})
	return true


func _update_powerup_timers(delta: float) -> void:
	for i in range(powerup_timers.size()):
		if powerup_timers[i] > 0.0:
			powerup_timers[i] = maxf(0.0, float(powerup_timers[i]) - delta)


func _update_powerups(delta: float) -> void:
	for i in range(powerups.size() - 1, -1, -1):
		var data: Dictionary = powerups[i]
		var node: Node3D = data["node"]
		var age := float(data["age"]) + delta
		data["age"] = age
		node.position.z += speed * delta
		var base: Vector3 = data["base"]
		node.position.x = base.x
		node.position.y = base.y + sin(age * 3.6) * 0.07
		node.rotation = Vector3(age * 0.9, age * 2.4, 0.0)

		var remove := false
		if not data["checked"] and node.position.z >= -0.25:
			data["checked"] = true
			var offset := Vector2(node.position.x - ship.position.x, node.position.y - ship.position.y)
			if offset.length() <= POWERUP_PICKUP_RADIUS:
				_collect_powerup(data)
				remove = true
		if node.position.z > DESPAWN_Z:
			remove = true
		if remove:
			node.queue_free()
			powerups.remove_at(i)


func _collect_powerup(data: Dictionary) -> void:
	var kind: int = data["kind"]
	powerup_timers[kind] = POWERUP_DURATION
	_play_audio_clip("powerup", 1.0 + 0.05 * float(kind), 1.0)
	var node: Node3D = data["node"]
	if not spark_pool.is_empty():
		_spawn_sparks(
			node.position + Vector3(0.0, 0.0, 0.1),
			[powerup_materials[kind]],
			10,
			0.85
		)


func _spawn_obstacle() -> bool:
	if arcade_obstacle_count == 0:
		if _spawn_half_tunnel_blocker():
			arcade_obstacle_count += 1
			return true
		return false
	if obstacle_bag.is_empty():
		obstacle_bag = [0, 1, 2]
		for i in range(obstacle_bag.size() - 1, 0, -1):
			var j := rng.randi_range(0, i)
			var swap = obstacle_bag[i]
			obstacle_bag[i] = obstacle_bag[j]
			obstacle_bag[j] = swap
	var kind := int(obstacle_bag.pop_back())
	var spawned := false
	match kind:
		0:
			spawned = _spawn_half_tunnel_blocker()
		1:
			spawned = _spawn_sweeper_beam()
		_:
			spawned = _spawn_sliding_gate()
	if spawned:
		arcade_obstacle_count += 1
	return spawned


func _unique_child_name(parent: Node, base_name: String) -> String:
	var candidate := base_name
	var suffix := 2
	while true:
		var occupied := false
		for child in parent.get_children():
			if String(child.name) == candidate:
				occupied = true
				break
		if not occupied:
			return candidate
		candidate = "%s%d" % [base_name, suffix]
		suffix += 1
	return candidate


func _add_arcade_box(
	parent: Node3D,
	box_size: Vector3,
	local_position: Vector3,
	material: StandardMaterial3D,
	node_name: String,
	rotation_z: float = 0.0
) -> MeshInstance3D:
	var part := MeshInstance3D.new()
	part.name = _unique_child_name(parent, node_name)
	part.mesh = arcade_unit_mesh
	part.scale = box_size
	part.position = local_position
	part.rotation.z = rotation_z
	part.material_override = material
	parent.add_child(part)
	return part


func _add_chevron(
	parent: Node3D,
	center: Vector3,
	direction: Vector2,
	material: StandardMaterial3D,
	scale_value: float = 1.0
) -> void:
	var dir := direction.normalized()
	var perp := Vector2(-dir.y, dir.x)
	var tip := Vector2(center.x, center.y) + dir * 0.26 * scale_value
	for side_sign in [-1.0, 1.0]:
		var back_dir: Vector2 = (-dir + perp * float(side_sign)).normalized()
		var arm_center: Vector2 = tip + back_dir * 0.42 * scale_value
		_add_arcade_box(
			parent,
			Vector3(0.84 * scale_value, 0.16 * scale_value, 0.12),
			Vector3(arm_center.x, arm_center.y, center.z),
			material,
			"GuideArrowArm",
			atan2(back_dir.y, back_dir.x)
		)


func _half_blocker_contains(side: int, point: Vector2, margin: float) -> bool:
	match side:
		HALF_BLOCKER_LEFT:
			return point.x < margin
		HALF_BLOCKER_RIGHT:
			return point.x > -margin
		HALF_BLOCKER_TOP:
			return point.y > -margin
		HALF_BLOCKER_BOTTOM:
			return point.y < margin
	return false


func _sweeper_offset_collides(offset: Vector2, angle: float, margin: float) -> bool:
	var cos_a := cos(angle)
	var sin_a := sin(angle)
	var local_x := offset.x * cos_a + offset.y * sin_a
	var local_y := -offset.x * sin_a + offset.y * cos_a
	return absf(local_x) <= SWEEPER_HALF_LENGTH + margin and absf(local_y) <= SWEEPER_BAR_WIDTH * 0.5 + margin


func _sliding_gate_gap_half(age: float, phase: float, slide_speed: float) -> float:
	var wave := 0.5 + 0.5 * sin(age * slide_speed + phase)
	return lerpf(SLIDING_GATE_MIN_HALF_GAP, SLIDING_GATE_MAX_HALF_GAP, smoothstep(0.0, 1.0, wave))


func _spawn_half_tunnel_blocker() -> bool:
	if not _hazard_lane_clear(ARCADE_HAZARD_SPACING):
		return false
	var side := rng.randi_range(0, 3)
	var blocker := Node3D.new()
	blocker.name = _unique_child_name(self, "HalfTunnelBlocker")
	blocker.position = Vector3(0.0, 0.0, SPAWN_Z)
	add_child(blocker)

	var panel_center := Vector3.ZERO
	var panel_size := Vector3.ZERO
	var open_dir := Vector2.ZERO
	match side:
		HALF_BLOCKER_LEFT:
			panel_center = Vector3(-SIDE_WALL_X * 0.5, 0.0, 0.0)
			panel_size = Vector3(SIDE_WALL_X, HALF_BLOCKER_VISUAL_HEIGHT, HALF_BLOCKER_THICKNESS)
			open_dir = Vector2(1.0, 0.0)
		HALF_BLOCKER_RIGHT:
			panel_center = Vector3(SIDE_WALL_X * 0.5, 0.0, 0.0)
			panel_size = Vector3(SIDE_WALL_X, HALF_BLOCKER_VISUAL_HEIGHT, HALF_BLOCKER_THICKNESS)
			open_dir = Vector2(-1.0, 0.0)
		HALF_BLOCKER_TOP:
			panel_center = Vector3(0.0, HALF_BLOCKER_VISUAL_HEIGHT * 0.25, 0.0)
			panel_size = Vector3(SIDE_WALL_X * 2.0, HALF_BLOCKER_VISUAL_HEIGHT * 0.5, HALF_BLOCKER_THICKNESS)
			open_dir = Vector2(0.0, -1.0)
		_:
			panel_center = Vector3(0.0, -HALF_BLOCKER_VISUAL_HEIGHT * 0.25, 0.0)
			panel_size = Vector3(SIDE_WALL_X * 2.0, HALF_BLOCKER_VISUAL_HEIGHT * 0.5, HALF_BLOCKER_THICKNESS)
			open_dir = Vector2(0.0, 1.0)

	var panel := Node3D.new()
	panel.name = "BlockerPanel"
	panel.position = panel_center
	blocker.add_child(panel)
	_add_arcade_box(panel, panel_size, Vector3.ZERO, half_blocker_base_material, "BlockerShield")

	var face_z := HALF_BLOCKER_THICKNESS * 0.5 + 0.06
	if side == HALF_BLOCKER_LEFT or side == HALF_BLOCKER_RIGHT:
		for stripe_index in range(9):
			var stripe_y := -5.2 + float(stripe_index) * 1.3
			_add_arcade_box(
				panel,
				Vector3(panel_size.x * 0.92, 0.32, 0.12),
				Vector3(0.0, stripe_y, face_z),
				half_blocker_warning_material,
				"WarningStripe"
			)
	else:
		for stripe_index in range(11):
			var stripe_x := -11.5 + float(stripe_index) * 2.3
			_add_arcade_box(
				panel,
				Vector3(0.32, panel_size.y * 0.92, 0.12),
				Vector3(stripe_x, 0.0, face_z),
				half_blocker_warning_material,
				"WarningStripe"
			)

	var frame_z := HALF_BLOCKER_THICKNESS * 0.5 + 0.03
	_add_arcade_box(panel, Vector3(panel_size.x + 0.3, 0.28, 0.2), Vector3(0.0, panel_size.y * 0.5, frame_z), half_blocker_frame_material, "BlockerFrame")
	_add_arcade_box(panel, Vector3(panel_size.x + 0.3, 0.28, 0.2), Vector3(0.0, -panel_size.y * 0.5, frame_z), half_blocker_frame_material, "BlockerFrame")
	_add_arcade_box(panel, Vector3(0.28, panel_size.y + 0.3, 0.2), Vector3(panel_size.x * 0.5, 0.0, frame_z), half_blocker_frame_material, "BlockerFrame")
	_add_arcade_box(panel, Vector3(0.28, panel_size.y + 0.3, 0.2), Vector3(-panel_size.x * 0.5, 0.0, frame_z), half_blocker_frame_material, "BlockerFrame")

	if side == HALF_BLOCKER_LEFT or side == HALF_BLOCKER_RIGHT:
		_add_arcade_box(
			blocker,
			Vector3(0.16, HALF_BLOCKER_VISUAL_HEIGHT - 0.3, 0.2),
			Vector3(0.0, 0.0, HALF_BLOCKER_THICKNESS * 0.5 + 0.16),
			half_blocker_safe_material,
			"SafeLaneEdge"
		)
	else:
		_add_arcade_box(
			blocker,
			Vector3(SIDE_WALL_X * 2.0 - 0.3, 0.16, 0.2),
			Vector3(0.0, 0.0, HALF_BLOCKER_THICKNESS * 0.5 + 0.16),
			half_blocker_safe_material,
			"SafeLaneEdge"
		)

	var marker_perp := Vector2(-open_dir.y, open_dir.x)
	for marker_index in range(3):
		var marker_along := 2.2 + float(marker_index) * 1.55
		var marker_pos := open_dir * marker_along
		_add_chevron(
			blocker,
			Vector3(marker_pos.x, marker_pos.y, 0.92),
			open_dir,
			half_blocker_safe_material,
			1.3
		)

	var label_center := open_dir * 4.0 + marker_perp * 1.9
	var safe_label := Label3D.new()
	safe_label.name = "SafeLaneLabel"
	safe_label.text = "SAFE"
	safe_label.position = Vector3(label_center.x, label_center.y, 0.98)
	safe_label.font_size = 64
	safe_label.pixel_size = 0.013
	safe_label.modulate = RING_EMERALD
	safe_label.outline_modulate = CHARCOAL
	safe_label.outline_size = 12
	safe_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	safe_label.no_depth_test = true
	safe_label.shaded = false
	blocker.add_child(safe_label)

	half_tunnel_blockers.append({
		"node": blocker,
		"side": side,
		"checked": false,
		"rival_hit": [false, false, false]
	})
	return true


func _spawn_sweeper_beam() -> bool:
	if not _hazard_lane_clear(ARCADE_HAZARD_SPACING):
		return false
	var beam := Node3D.new()
	beam.name = _unique_child_name(self, "SweeperBeam")
	beam.position = Vector3(0.0, 0.0, SPAWN_Z)
	var start_angle := rng.randf_range(0.0, TAU)
	beam.rotation.z = start_angle
	add_child(beam)

	_add_arcade_box(
		beam,
		Vector3(SWEEPER_HALF_LENGTH * 2.0, SWEEPER_BAR_WIDTH, SWEEPER_BAR_DEPTH),
		Vector3.ZERO,
		sweeper_beam_material,
		"SweeperBar"
	)
	_add_arcade_box(
		beam,
		Vector3(SWEEPER_HALF_LENGTH * 2.0 - 0.24, 0.16, SWEEPER_BAR_DEPTH + 0.1),
		Vector3.ZERO,
		sweeper_core_material,
		"SweeperCore"
	)
	for side_sign in [-1.0, 1.0]:
		_add_arcade_box(
			beam,
			Vector3(0.76, 0.68, SWEEPER_BAR_DEPTH + 0.14),
			Vector3(side_sign * (SWEEPER_HALF_LENGTH - 0.16), 0.0, 0.0),
			sweeper_cap_material,
			"SweeperWarningCap"
		)
		for dash_index in range(1, 4):
			_add_arcade_box(
				beam,
				Vector3(0.24, 0.36, SWEEPER_BAR_DEPTH + 0.12),
				Vector3(side_sign * float(dash_index) * 1.2, 0.0, 0.0),
				sweeper_cap_material,
				"SweeperWarningDash"
			)
	var hub := MeshInstance3D.new()
	hub.name = "SweeperHub"
	hub.mesh = arcade_sphere_mesh
	hub.material_override = sweeper_cap_material
	hub.position = Vector3(0.0, 0.0, 0.38)
	hub.scale = Vector3(0.86, 0.86, 0.46)
	beam.add_child(hub)

	var direction := -1.0 if rng.randf() < 0.5 else 1.0
	sweeper_beams.append({
		"node": beam,
		"center": Vector2.ZERO,
		"rotation": start_angle,
		"rotation_speed": SWEEPER_ROTATION_SPEED * direction,
		"age": 0.0,
		"checked": false,
		"rival_hit": [false, false, false]
	})
	return true


func _build_sliding_gate_panel(gate: Node3D, side_sign: float) -> Node3D:
	var panel := Node3D.new()
	panel.name = "SlidingGateLeftPanel" if side_sign < 0.0 else "SlidingGateRightPanel"
	gate.add_child(panel)
	var panel_size := Vector3(
		SLIDING_GATE_PANEL_WIDTH,
		SLIDING_GATE_PANEL_HEIGHT,
		SLIDING_GATE_PANEL_DEPTH
	)
	_add_arcade_box(panel, panel_size, Vector3.ZERO, sliding_gate_base_material, "GateShield")
	var face_z := SLIDING_GATE_PANEL_DEPTH * 0.5 + 0.06
	var frame_z := SLIDING_GATE_PANEL_DEPTH * 0.5 + 0.03
	for stripe_index in range(7):
		var stripe_y := -4.8 + float(stripe_index) * 1.6
		_add_arcade_box(
			panel,
			Vector3(SLIDING_GATE_PANEL_WIDTH * 0.86, 0.3, 0.12),
			Vector3(0.0, stripe_y, face_z),
			sliding_gate_warning_material,
			"GateWarningStripe"
		)
	for sy in [-1.0, 1.0]:
		_add_arcade_box(
			panel,
			Vector3(SLIDING_GATE_PANEL_WIDTH + 0.3, 0.26, 0.2),
			Vector3(0.0, sy * SLIDING_GATE_PANEL_HEIGHT * 0.5, frame_z),
			sliding_gate_frame_material,
			"GateFrame"
		)
	for sx in [-1.0, 1.0]:
		_add_arcade_box(
			panel,
			Vector3(0.26, SLIDING_GATE_PANEL_HEIGHT + 0.3, 0.2),
			Vector3(sx * SLIDING_GATE_PANEL_WIDTH * 0.5, 0.0, frame_z),
			sliding_gate_frame_material,
			"GateFrame"
		)
	_add_arcade_box(
		panel,
		Vector3(0.2, SLIDING_GATE_PANEL_HEIGHT - 0.3, 0.18),
		Vector3(-side_sign * SLIDING_GATE_PANEL_WIDTH * 0.5, 0.0, face_z + 0.03),
		sliding_gate_guide_material,
		"GateLaneEdge"
	)
	return panel


func _spawn_sliding_gate() -> bool:
	if not _hazard_lane_clear(ARCADE_HAZARD_SPACING):
		return false
	var gate := Node3D.new()
	gate.name = _unique_child_name(self, "WideSlidingGate")
	gate.position = Vector3(0.0, 0.0, SPAWN_Z)
	add_child(gate)

	var left_panel := _build_sliding_gate_panel(gate, -1.0)
	var right_panel := _build_sliding_gate_panel(gate, 1.0)
	var arrow_root := Node3D.new()
	arrow_root.name = "GateGuideArrows"
	arrow_root.position = Vector3(0.0, 0.0, 0.9)
	gate.add_child(arrow_root)
	for arrow_index in range(3):
		var arrow_y := 1.65 - float(arrow_index) * 1.65
		_add_chevron(
			arrow_root,
			Vector3(0.0, arrow_y, 0.0),
			Vector2(0.0, 1.0),
			sliding_gate_guide_material,
			1.35
		)

	var phase := rng.randf_range(0.0, TAU)
	var gap_half := _sliding_gate_gap_half(0.0, phase, SLIDING_GATE_SLIDE_SPEED)
	left_panel.position.x = -(gap_half + SLIDING_GATE_PANEL_WIDTH * 0.5)
	right_panel.position.x = gap_half + SLIDING_GATE_PANEL_WIDTH * 0.5
	arrow_root.scale.x = clampf(gap_half / SLIDING_GATE_MIN_HALF_GAP, 1.0, 2.4)
	sliding_gates.append({
		"node": gate,
		"left_panel": left_panel,
		"right_panel": right_panel,
		"arrow_root": arrow_root,
		"age": 0.0,
		"phase": phase,
		"slide_speed": SLIDING_GATE_SLIDE_SPEED,
		"gap_half": gap_half,
		"checked": false,
		"rival_hit": [false, false, false]
	})
	return true


func _update_half_tunnel_blockers(delta: float) -> void:
	for i in range(half_tunnel_blockers.size() - 1, -1, -1):
		var data: Dictionary = half_tunnel_blockers[i]
		var node: Node3D = data["node"]
		node.position.z += speed * delta
		if not data["checked"] and node.position.z >= OBSTACLE_CROSS_Z:
			data["checked"] = true
			var ship_point := Vector2(ship.position.x, ship.position.y)
			if _half_blocker_contains(int(data["side"]), ship_point, HALF_BLOCKER_SAFE_MARGIN):
				_damage_ship(Vector3(ship.position.x, ship.position.y, node.position.z))
		if node.position.z > DESPAWN_Z:
			node.queue_free()
			half_tunnel_blockers.remove_at(i)


func _update_sweeper_beams(delta: float) -> void:
	for i in range(sweeper_beams.size() - 1, -1, -1):
		var data: Dictionary = sweeper_beams[i]
		var node: Node3D = data["node"]
		node.position.z += speed * delta
		var rotation := float(data["rotation"]) + float(data["rotation_speed"]) * delta
		data["rotation"] = rotation
		node.rotation.z = rotation
		if not data["checked"] and node.position.z >= OBSTACLE_CROSS_Z:
			data["checked"] = true
			var center: Vector2 = data["center"]
			var offset := Vector2(ship.position.x, ship.position.y) - center
			if _sweeper_offset_collides(offset, rotation, SWEEPER_PLAYER_MARGIN):
				_damage_ship(Vector3(ship.position.x, ship.position.y, node.position.z))
		if node.position.z > DESPAWN_Z:
			node.queue_free()
			sweeper_beams.remove_at(i)


func _update_sliding_gates(delta: float) -> void:
	for i in range(sliding_gates.size() - 1, -1, -1):
		var data: Dictionary = sliding_gates[i]
		var node: Node3D = data["node"]
		var age := float(data["age"]) + delta
		data["age"] = age
		node.position.z += speed * delta
		var gap_half := _sliding_gate_gap_half(
			age,
			float(data["phase"]),
			float(data["slide_speed"])
		)
		data["gap_half"] = gap_half
		var left_panel: Node3D = data["left_panel"]
		var right_panel: Node3D = data["right_panel"]
		left_panel.position.x = -(gap_half + SLIDING_GATE_PANEL_WIDTH * 0.5)
		right_panel.position.x = gap_half + SLIDING_GATE_PANEL_WIDTH * 0.5
		var arrow_root: Node3D = data["arrow_root"]
		arrow_root.scale.x = clampf(gap_half / SLIDING_GATE_MIN_HALF_GAP, 1.0, 2.4)
		if not data["checked"] and node.position.z >= OBSTACLE_CROSS_Z:
			data["checked"] = true
			if absf(ship.position.x - node.position.x) > maxf(0.2, gap_half - SLIDING_GATE_SAFE_MARGIN):
				_damage_ship(Vector3(ship.position.x, ship.position.y, node.position.z))
		if node.position.z > DESPAWN_Z:
			node.queue_free()
			sliding_gates.remove_at(i)


func _spawn_side_statue() -> bool:
	if side_statues.size() >= STATUE_MAX_ACTIVE:
		return false
	var side := -1.0 if rng.randf() < 0.5 else 1.0
	if not side_statues.is_empty():
		var last: Dictionary = side_statues[side_statues.size() - 1]
		var last_node: Node3D = last["node"]
		if float(last["side"]) == side and last_node.position.z < SPAWN_Z + 40.0:
			side = -side

	var statue := Node3D.new()
	statue.name = _unique_child_name(self, "SideStatue")
	statue.position = Vector3(side * STATUE_X, 0.0, SPAWN_Z)
	statue.rotation.y = -side * 0.16
	add_child(statue)

	_add_arcade_box(statue, Vector3(2.5, 1.25, 2.5), Vector3(0.0, -5.35, 0.0), statue_stone_material, "StatuePlinth")
	_add_arcade_box(statue, Vector3(2.0, 0.35, 2.0), Vector3(0.0, -4.65, 0.0), statue_metal_material, "StatuePedestalTop")
	_add_arcade_box(statue, Vector3(1.6, 2.5, 1.15), Vector3(0.0, -3.2, 0.0), statue_stone_material, "StatueTorso")
	_add_arcade_box(statue, Vector3(2.35, 0.72, 1.35), Vector3(0.0, -1.8, 0.0), statue_metal_material, "StatueShoulders")
	_add_arcade_box(statue, Vector3(0.5, 2.0, 0.55), Vector3(-0.95, -2.65, 0.05), statue_stone_material, "StatueArm", 0.22)
	_add_arcade_box(statue, Vector3(0.5, 2.2, 0.55), Vector3(0.95, -2.55, 0.05), statue_stone_material, "StatueArm", -0.28)
	_add_arcade_box(statue, Vector3(1.7, 0.4, 1.5), Vector3(0.0, -0.05, 0.0), statue_metal_material, "StatueCrown")

	var head := MeshInstance3D.new()
	head.name = "StatueHead"
	head.mesh = arcade_sphere_mesh
	head.scale = Vector3(1.45, 1.65, 1.35)
	head.position = Vector3(0.0, -0.72, 0.0)
	head.material_override = statue_stone_material
	statue.add_child(head)

	for eye_sign in [-1.0, 1.0]:
		var eye := MeshInstance3D.new()
		eye.name = "StatueEye" if eye_sign < 0.0 else "StatueEyeR"
		eye.mesh = arcade_sphere_mesh
		eye.scale = Vector3(0.26, 0.22, 0.2)
		eye.position = Vector3(float(eye_sign) * 0.28, -0.66, 0.61)
		eye.material_override = statue_eye_material
		statue.add_child(eye)

	var warning_label := Label3D.new()
	warning_label.name = "StatueWarningMark"
	warning_label.text = "!"
	warning_label.position = Vector3(0.0, 1.45, 0.35)
	warning_label.font_size = 110
	warning_label.pixel_size = 0.024
	warning_label.modulate = BOMB_YELLOW
	warning_label.outline_modulate = CHARCOAL
	warning_label.outline_size = 18
	warning_label.billboard = BaseMaterial3D.BILLBOARD_ENABLED
	warning_label.no_depth_test = true
	warning_label.shaded = false
	warning_label.visible = false
	statue.add_child(warning_label)

	side_statues.append({
		"node": statue,
		"side": side,
		"warning": false,
		"warning_timer": 0.0,
		"thrown": false,
		"warning_label": warning_label
	})
	return true


func _update_side_statues(delta: float) -> void:
	for i in range(side_statues.size() - 1, -1, -1):
		var data: Dictionary = side_statues[i]
		var node: Node3D = data["node"]
		node.position.z += speed * delta
		var ahead_distance := ship.position.z - node.position.z
		var warning_lead := speed * STATUE_WARNING_TIME
		if not data["warning"] and ahead_distance <= STATUE_TRIGGER_DISTANCE + warning_lead:
			data["warning"] = true
			data["warning_timer"] = STATUE_WARNING_TIME
			var warning_label: Label3D = data["warning_label"]
			warning_label.visible = true
			_play_audio_clip("hover", 0.58, 0.85)
		if data["warning"] and not data["thrown"]:
			var timer := float(data["warning_timer"]) - delta
			data["warning_timer"] = timer
			var in_trigger_range := ahead_distance >= STATUE_TRIGGER_DISTANCE_MIN and ahead_distance <= STATUE_TRIGGER_DISTANCE_MAX
			if timer <= 0.0 and in_trigger_range:
				data["thrown"] = true
				_throw_bomb(data)
				var warning_label: Label3D = data["warning_label"]
				warning_label.visible = false
		if node.position.z > DESPAWN_Z:
			node.queue_free()
			side_statues.remove_at(i)


func _throw_bomb(statue_data: Dictionary) -> void:
	var statue_node: Node3D = statue_data["node"]
	var side: float = statue_data["side"]
	var start := Vector3(side * 9.75, -0.85, statue_node.position.z + 0.35)
	var target_x := ship.position.x
	var target_y := ship.position.y
	var target_z := ship.position.z - BOMB_TARGET_AHEAD_Z

	var bomb := Node3D.new()
	bomb.name = _unique_child_name(self, "ArcingBomb")
	bomb.position = start
	add_child(bomb)

	var body := MeshInstance3D.new()
	body.name = "BombBody"
	body.mesh = bomb_mesh
	body.material_override = bomb_body_material
	bomb.add_child(body)

	var fuse_material := _make_flat_material(BOMB_YELLOW)
	var fuse := MeshInstance3D.new()
	fuse.name = "BombFuse"
	fuse.mesh = bomb_fuse_mesh
	fuse.material_override = fuse_material
	fuse.position = Vector3(0.0, 0.78, 0.0)
	fuse.rotation_degrees.x = 18.0
	bomb.add_child(fuse)

	var band := MeshInstance3D.new()
	band.name = "BombBand"
	band.mesh = bomb_band_mesh
	band.material_override = fuse_material
	bomb.add_child(band)

	var ring_material := _make_flat_transparent_material(BOMB_YELLOW, 0.68)
	var blast_ring := MeshInstance3D.new()
	blast_ring.name = _unique_child_name(self, "BlastRadiusRing")
	var ring_mesh := TorusMesh.new()
	ring_mesh.inner_radius = BOMB_BLAST_RADIUS - 0.14
	ring_mesh.outer_radius = BOMB_BLAST_RADIUS + 0.14
	ring_mesh.rings = 48
	ring_mesh.ring_segments = 8
	blast_ring.mesh = ring_mesh
	blast_ring.material_override = ring_material
	blast_ring.rotation.x = PI * 0.5
	blast_ring.position = Vector3(target_x, target_y, target_z)
	blast_ring.visible = true
	add_child(blast_ring)

	bombs.append({
		"node": bomb,
		"body": body,
		"start": start,
		"target_x": target_x,
		"target_y": target_y,
		"target_z": target_z,
		"start_z": start.z,
		"age": 0.0,
		"flight_time": BOMB_FLIGHT_TIME,
		"landed": false,
		"fuse": BOMB_ACTIVE_TIME,
		"blast_ring": blast_ring,
		"rival_hit": [false, false, false],
		"rival_damaged": [false, false, false]
	})
	_play_audio_clip("hover", 0.76, 0.72)


func _update_bombs(delta: float) -> void:
	for i in range(bombs.size() - 1, -1, -1):
		var data: Dictionary = bombs[i]
		var node: Node3D = data["node"]
		var age := float(data["age"]) + delta
		data["age"] = age
		var flight_time := maxf(0.01, float(data["flight_time"]))
		var t := clampf(age / flight_time, 0.0, 1.0)
		var start: Vector3 = data["start"]
		var target_x := float(data["target_x"])
		var target_y := float(data["target_y"])
		var target_z := float(data["target_z"])
		var start_z := float(data["start_z"])
		var x := lerpf(start.x, target_x, t)
		var z := lerpf(start_z, target_z, t)
		var y := lerpf(start.y, target_y, t) + sin(PI * t) * BOMB_ARC_HEIGHT
		node.position = Vector3(x, y, z)
		node.rotation.z = t * TAU * 1.25
		node.rotation.x = t * TAU * 0.5
		if t >= 1.0:
			node.position = Vector3(target_x, target_y, target_z)
			node.rotation = Vector3.ZERO
			_explode_bomb(data, i)


func _explode_bomb(data: Dictionary, index: int) -> void:
	var node: Node3D = data["node"]
	var bomb_pos := node.position
	var blast_ring: MeshInstance3D = data["blast_ring"]
	if is_instance_valid(blast_ring):
		blast_ring.visible = false
		blast_ring.queue_free()
	_spawn_bomb_explosion(bomb_pos)
	if not spark_pool.is_empty():
		_spawn_sparks(
			Vector3(bomb_pos.x, bomb_pos.y, clampf(bomb_pos.z, -1.0, 0.5)),
			[spark_materials[1], spark_materials[4]],
			18,
			1.15
		)
	_play_audio_clip("bomb", rng.randf_range(0.96, 1.04), 1.0)
	var blast_center := Vector3(
		float(data["target_x"]),
		float(data["target_y"]),
		float(data["target_z"])
	)
	var blast_offset := Vector2(ship.position.x - blast_center.x, ship.position.y - blast_center.y)
	var blast_distance := blast_offset.length()
	if blast_distance <= BOMB_BLAST_RADIUS:
		_damage_ship(blast_center, BOMB_DAMAGE, true)
	_damage_rivals_in_bomb_blast(data, blast_center)
	node.queue_free()
	bombs.remove_at(index)


func _damage_rivals_in_bomb_blast(data: Dictionary, blast_center: Vector3) -> void:
	if not data.has("rival_damaged"):
		data["rival_damaged"] = [false, false, false]
	var rival_damaged: Array = data["rival_damaged"]
	var blast_center_2d := Vector2(blast_center.x, blast_center.y)
	for rival_index in range(rivals.size()):
		var entry: Dictionary = rivals[rival_index]
		if bool(entry["eliminated"]) or bool(rival_damaged[rival_index]):
			continue
		var rival_pos: Vector2 = entry["pos"]
		if blast_center_2d.distance_to(rival_pos) > BOMB_BLAST_RADIUS:
			continue
		rival_damaged[rival_index] = true
		_rival_hit_hazard(
			entry,
			blast_center,
			[spark_materials[1], spark_materials[4], entry["accent_material"]]
		)
		if float(entry["energy"]) <= 0.0:
			_eliminate_rival(entry)


func _spawn_bomb_explosion(world_position: Vector3) -> void:
	var burst := Node3D.new()
	burst.name = _unique_child_name(self, "BombExplosionBurst")
	burst.position = world_position
	add_child(burst)

	var fire_mesh := SphereMesh.new()
	fire_mesh.radius = 0.8
	fire_mesh.height = 1.6
	fire_mesh.radial_segments = 18
	fire_mesh.rings = 9

	var fire_specs: Array = [
		[Vector3(0.0, 0.0, 0.25), 1.35, 0.88],
		[Vector3(1.05, 0.55, 0.12), 1.0, 0.82],
		[Vector3(-0.95, 0.5, 0.08), 0.92, 0.82],
		[Vector3(0.55, -0.9, 0.16), 1.02, 0.82],
		[Vector3(-0.62, -0.82, 0.02), 0.88, 0.84],
		[Vector3(0.0, 0.1, 0.55), 0.75, 0.88]
	]
	var fireballs: Array = []
	for spec in fire_specs:
		var offset: Vector3 = spec[0]
		var base_scale := float(spec[1])
		var alpha := float(spec[2])
		var fire_material := _make_flat_transparent_material(BOMB_YELLOW, alpha)
		var fireball := MeshInstance3D.new()
		fireball.name = "ExplosionFireball"
		fireball.mesh = fire_mesh
		fireball.material_override = fire_material
		fireball.position = offset
		fireball.scale = Vector3.ONE * base_scale * 0.42
		burst.add_child(fireball)
		fireballs.append({
			"node": fireball,
			"material": fire_material,
			"scale": base_scale,
			"alpha": alpha
		})

	var wave_mesh := TorusMesh.new()
	wave_mesh.inner_radius = 0.96
	wave_mesh.outer_radius = 1.14
	wave_mesh.rings = 40
	wave_mesh.ring_segments = 8
	var wave_material := _make_flat_transparent_material(BOMB_YELLOW, 0.75)
	var wave := MeshInstance3D.new()
	wave.name = "ExplosionShockwave"
	wave.mesh = wave_mesh
	wave.material_override = wave_material
	wave.rotation.x = PI * 0.5
	wave.scale = Vector3.ONE * 0.7
	burst.add_child(wave)

	bomb_explosions.append({
		"node": burst,
		"age": 0.0,
		"duration": BOMB_EXPLOSION_TIME,
		"fireballs": fireballs,
		"shockwave": wave,
		"wave_material": wave_material,
		"wave_alpha": 0.75
	})


func _update_bomb_explosions(delta: float) -> void:
	for i in range(bomb_explosions.size() - 1, -1, -1):
		var data: Dictionary = bomb_explosions[i]
		var burst: Node3D = data["node"]
		var duration := maxf(0.01, float(data["duration"]))
		var age := float(data["age"]) + delta
		data["age"] = age
		var t := clampf(age / duration, 0.0, 1.0)
		var fade: float = pow(1.0 - t, 1.6)
		var growth: float = 0.42 + 1.05 * (1.0 - pow(1.0 - t, 2.0))
		var fireballs: Array = data["fireballs"]
		for fireball_entry in fireballs:
			var fireball_data: Dictionary = fireball_entry
			var fireball: MeshInstance3D = fireball_data["node"]
			fireball.scale = Vector3.ONE * float(fireball_data["scale"]) * growth
			var fire_material: StandardMaterial3D = fireball_data["material"]
			_apply_flat_translucent_color(
				fire_material,
				BOMB_YELLOW,
				0.0,
				float(fireball_data["alpha"]) * fade
			)
		var wave: MeshInstance3D = data["shockwave"]
		wave.scale = Vector3.ONE * (0.65 + 2.35 * t)
		var wave_material: StandardMaterial3D = data["wave_material"]
		_apply_flat_translucent_color(
			wave_material,
			BOMB_YELLOW,
			0.0,
			float(data["wave_alpha"]) * fade
		)
		if age >= duration:
			burst.queue_free()
			bomb_explosions.remove_at(i)


func _add_obstacle_edges(parent: Node3D, edge_material: StandardMaterial3D) -> void:
	var half_x := OBSTACLE_SIZE.x * 0.5
	var half_y := OBSTACLE_SIZE.y * 0.5
	var half_z := OBSTACLE_SIZE.z * 0.5

	for sx in [-1.0, 1.0]:
		for sz in [-1.0, 1.0]:
			var vertical_edge := MeshInstance3D.new()
			vertical_edge.mesh = pillar_edge_vertical_mesh
			vertical_edge.material_override = edge_material
			vertical_edge.position = Vector3(sx * half_x, 0.0, sz * half_z)
			parent.add_child(vertical_edge)

	for sy in [-1.0, 1.0]:
		for sz in [-1.0, 1.0]:
			var x_edge := MeshInstance3D.new()
			x_edge.mesh = pillar_edge_x_mesh
			x_edge.material_override = edge_material
			x_edge.position = Vector3(0.0, sy * half_y, sz * half_z)
			parent.add_child(x_edge)
		for sx in [-1.0, 1.0]:
			var z_edge := MeshInstance3D.new()
			z_edge.mesh = pillar_edge_z_mesh
			z_edge.material_override = edge_material
			z_edge.position = Vector3(sx * half_x, sy * half_y, 0.0)
			parent.add_child(z_edge)


func _update_rings(delta: float) -> void:
	var magnet_active: bool = powerup_timers[POWERUP_MAGNET] > 0.0
	for i in range(rings.size() - 1, -1, -1):
		var data: Dictionary = rings[i]
		var node: Node3D = data["node"]

		if data["frozen"]:
			data["flash"] = float(data["flash"]) - delta
			var flash_left: float = data["flash"]
			var f := clampf(flash_left / RING_FLASH_TIME, 0.0, 1.0)
			node.scale = Vector3.ONE * (1.0 + (1.0 - f) * 0.2)
			if flash_left <= 0.0:
				node.queue_free()
				rings.remove_at(i)
			continue

		var spinner: Node3D = data["spinner"]
		spinner.rotation.y += float(data["spin_speed"]) * delta
		node.position.z += speed * delta
		var center: Vector2 = data["center"]
		if magnet_active and not data["passed"] and node.position.z >= -MAGNET_RANGE_Z and node.position.z <= -0.25:
			var to_ship := Vector2(ship.position.x, ship.position.y) - center
			var gap := to_ship.length()
			if gap > 0.001:
				var step := minf(gap, MAGNET_PULL_SPEED * delta)
				center += to_ship * (step / gap)
				data["center"] = center
		if data["moving"]:
			var phase := float(data["sway_phase"]) + float(data["sway_speed"]) * delta
			data["sway_phase"] = phase
			var sway := sin(phase) * float(data["sway_amplitude"])
			if int(data["sway_axis"]) == 0:
				node.position.x = center.x + sway
				node.position.y = center.y
			else:
				node.position.x = center.x
				node.position.y = center.y + sway
		else:
			node.position.x = center.x
			node.position.y = center.y

		if not data["passed"] and node.position.z >= -0.25:
			data["passed"] = true
			var offset := Vector2(node.position.x - ship.position.x, node.position.y - ship.position.y)
			if offset.length() <= RING_PASS_RADIUS:
				_award_ring(data)
				continue
			_break_combo()

		if data["passed"] and node.position.z > DESPAWN_Z:
			node.queue_free()
			rings.remove_at(i)


func _award_points(base_points: int) -> int:
	var multiplier := combo
	if powerup_timers[POWERUP_OVERDRIVE] > 0.0:
		multiplier *= 2
	var points := base_points * multiplier
	score += points
	if score > high_score:
		high_score = score
	return points


func _award_ring(data: Dictionary) -> void:
	var scored_combo := combo
	var base_points: int = 20 if data["moving"] else 10
	_award_points(base_points)
	var scale_index := clampi(scored_combo - 1, 0, ring_pentatonic_ratios.size() - 1)
	_play_audio_clip("ring", float(ring_pentatonic_ratios[scale_index]), 1.0)
	energy = minf(100.0, energy + RING_ENERGY)
	combo = mini(MAX_COMBO, combo + 1)
	_register_sector_ring()
	data["frozen"] = true
	data["flash"] = RING_FLASH_TIME
	var node: Node3D = data["node"]
	node.position.z = clampf(node.position.z, -0.3, 0.25)
	node.scale = Vector3.ONE
	var palette: Array = [spark_materials[0], spark_materials[3]]
	if not spark_pool.is_empty():
		_spawn_sparks(
			node.position + Vector3(0.0, 0.0, 0.1),
			palette,
			8,
			0.7
		)


func _register_sector_ring() -> void:
	sector_rings += 1
	if sector_rings >= RINGS_PER_SECTOR:
		_advance_sector()


func _advance_sector() -> void:
	sector += 1
	sector_rings = 0
	energy = minf(100.0, energy + SECTOR_ENERGY_BONUS)
	sector_banner_time = SECTOR_BANNER_DURATION
	if sector_banner_label != null:
		sector_banner_label.text = "SECTOR %d" % sector
		sector_banner_label.modulate.a = 1.0
		sector_banner_label.visible = state == State.PLAYING
	_apply_sector_palette(sector - 1)


func _update_sector_banner(delta: float) -> void:
	if sector_banner_time <= 0.0:
		return
	sector_banner_time = maxf(0.0, sector_banner_time - delta)
	if sector_banner_label == null:
		return
	if sector_banner_time <= 0.0:
		sector_banner_label.visible = false
		sector_banner_label.modulate.a = 1.0
		return
	var elapsed := SECTOR_BANNER_DURATION - sector_banner_time
	var fade_in := clampf(elapsed / 0.16, 0.0, 1.0)
	var fade_out := clampf(sector_banner_time / 0.45, 0.0, 1.0)
	sector_banner_label.visible = state == State.PLAYING
	sector_banner_label.modulate.a = minf(fade_in, fade_out)


func _queue_elimination_banner(message: String) -> void:
	if elimination_banner_time > 0.0 or not elimination_banner_queue.is_empty():
		elimination_banner_queue.append(message)
		return
	_start_elimination_banner(message)


func _start_elimination_banner(message: String) -> void:
	elimination_banner_time = ELIMINATION_BANNER_DURATION
	if elimination_banner_label == null:
		return
	elimination_banner_label.text = message
	elimination_banner_label.visible = state == State.PLAYING
	elimination_banner_label.modulate.a = 1.0
	elimination_banner_label.add_theme_font_size_override("font_size", 44)


func _update_elimination_banner(delta: float) -> void:
	if elimination_banner_time <= 0.0:
		if not elimination_banner_queue.is_empty():
			_start_elimination_banner(elimination_banner_queue.pop_front())
		return
	elimination_banner_time = maxf(0.0, elimination_banner_time - delta)
	if elimination_banner_label == null:
		return
	if elimination_banner_time <= 0.0:
		if not elimination_banner_queue.is_empty():
			_start_elimination_banner(elimination_banner_queue.pop_front())
		else:
			elimination_banner_label.visible = false
			elimination_banner_label.modulate.a = 1.0
		return
	var elapsed := ELIMINATION_BANNER_DURATION - elimination_banner_time
	var fade_in := clampf(elapsed / 0.08, 0.0, 1.0)
	var fade_out := clampf(elimination_banner_time / 0.35, 0.0, 1.0)
	elimination_banner_label.visible = state == State.PLAYING
	elimination_banner_label.modulate.a = minf(fade_in, fade_out)


func _update_obstacles(delta: float) -> void:
	for i in range(obstacles.size() - 1, -1, -1):
		var data: Dictionary = obstacles[i]
		var node: Node3D = data["node"]
		node.position.z += speed * delta
		var remove := false

		if not data["checked"] and node.position.z >= OBSTACLE_CROSS_Z:
			data["checked"] = true
			var dx := absf(node.position.x - ship.position.x)
			var dy := absf(node.position.y - ship.position.y)
			if dx < OBSTACLE_HIT_X and dy < OBSTACLE_HIT_Y:
				_damage_ship(node.position)
				remove = true

		if node.position.z > DESPAWN_Z:
			remove = true

		if remove:
			node.queue_free()
			obstacles.remove_at(i)


func _laser_lane_clear() -> bool:
	for entry in rings:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + LASER_LANE_CLEARANCE:
			return false
	for entry in obstacles:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + LASER_LANE_CLEARANCE:
			return false
	for entry in powerups:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + LASER_LANE_CLEARANCE:
			return false
	for entry in blade_crosses:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + LASER_LANE_CLEARANCE:
			return false
	for entry in iris_gates:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + LASER_LANE_CLEARANCE:
			return false
	for entry in gravity_wells:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + LASER_LANE_CLEARANCE:
			return false
	for entry in half_tunnel_blockers:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + LASER_LANE_CLEARANCE:
			return false
	for entry in sweeper_beams:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + LASER_LANE_CLEARANCE:
			return false
	for entry in sliding_gates:
		var node: Node3D = entry["node"]
		if node.position.z <= SPAWN_Z + LASER_LANE_CLEARANCE:
			return false
	return true


func _spawn_laser_gate() -> bool:
	if not _laser_lane_clear():
		return false
	var orientation := rng.randi_range(0, 1)
	var safe_sign := 1.0 if rng.randf() < 0.5 else -1.0
	var gate := Node3D.new()
	gate.name = "LaserGate"
	gate.position = Vector3(0.0, 0.0, SPAWN_Z)
	add_child(gate)

	var blocked_side := -safe_sign
	if orientation == 0:
		for i in range(4):
			var y := blocked_side * (LASER_BEAM_START + float(i) * LASER_BEAM_SPACING)
			_add_laser_beam(
				gate,
				Vector3(0.0, y, 0.0),
				Vector3(LASER_X_SPAN, LASER_BEAM_THICKNESS, LASER_BEAM_THICKNESS)
			)
	else:
		for i in range(7):
			var x := blocked_side * (LASER_BEAM_START + float(i) * LASER_BEAM_SPACING)
			_add_laser_beam(
				gate,
				Vector3(x, 0.0, 0.0),
				Vector3(LASER_BEAM_THICKNESS, LASER_Y_SPAN, LASER_BEAM_THICKNESS)
			)

	laser_gates.append({
		"node": gate,
		"orientation": orientation,
		"safe_sign": safe_sign,
		"checked": false
	})
	return true


func _add_laser_beam(parent: Node3D, local_position: Vector3, beam_size: Vector3) -> void:
	var beam := MeshInstance3D.new()
	beam.name = "LaserBeam"
	beam.mesh = laser_unit_mesh
	beam.material_override = laser_beam_material
	beam.position = local_position
	beam.scale = beam_size
	parent.add_child(beam)

	var core := MeshInstance3D.new()
	core.name = "LaserCore"
	core.mesh = laser_unit_mesh
	core.material_override = laser_core_material
	core.position = local_position + Vector3(0.0, 0.0, LASER_BEAM_THICKNESS * 0.5)
	var core_size := beam_size
	if beam_size.x > beam_size.y:
		core_size.y = LASER_CORE_THICKNESS
	else:
		core_size.x = LASER_CORE_THICKNESS
	core_size.z = LASER_CORE_THICKNESS
	core.scale = core_size
	parent.add_child(core)


func _update_laser_gates(delta: float) -> void:
	for i in range(laser_gates.size() - 1, -1, -1):
		var data: Dictionary = laser_gates[i]
		var node: Node3D = data["node"]
		node.position.z += speed * delta
		var remove := false

		if not data["checked"] and node.position.z >= OBSTACLE_CROSS_Z:
			data["checked"] = true
			var coordinate := ship.position.y if int(data["orientation"]) == 0 else ship.position.x
			if coordinate * float(data["safe_sign"]) < -LASER_SAFE_MARGIN:
				_damage_ship(Vector3(ship.position.x, ship.position.y, node.position.z))

		if node.position.z > DESPAWN_Z:
			remove = true
		if remove:
			node.queue_free()
			laser_gates.remove_at(i)


func _spawn_blade_cross() -> bool:
	var center := Vector2.ZERO
	var found := false
	for attempt in range(12):
		var candidate := Vector2(rng.randf_range(-4.0, 4.0), rng.randf_range(-1.5, 1.5))
		if _spawn_position_clear(candidate, 2.7):
			center = candidate
			found = true
			break
	if not found:
		return false
	var blade := Node3D.new()
	blade.name = "BladeCross"
	blade.position = Vector3(center.x, center.y, SPAWN_Z)
	var angle := rng.randf_range(0.0, TAU)
	blade.rotation.z = angle
	add_child(blade)
	for arm_index in range(2):
		var arm := Node3D.new()
		arm.name = "BladeArm"
		arm.rotation.z = float(arm_index) * PI * 0.5
		blade.add_child(arm)
		var bar := MeshInstance3D.new()
		bar.name = "BladeBar"
		bar.mesh = blade_bar_mesh
		bar.material_override = blade_material
		arm.add_child(bar)
		var core := MeshInstance3D.new()
		core.name = "BladeCore"
		core.mesh = blade_core_mesh
		core.material_override = blade_core_material
		core.position = Vector3(0.0, 0.0, 0.025)
		arm.add_child(core)
	var hub := MeshInstance3D.new()
	hub.name = "BladeHub"
	hub.mesh = blade_hub_mesh
	hub.material_override = blade_core_material
	hub.scale = Vector3(1.0, 1.0, 0.48)
	blade.add_child(hub)
	for arm_index in range(4):
		var hub_dot := MeshInstance3D.new()
		hub_dot.name = "BladeHubNode"
		hub_dot.mesh = blade_hub_mesh
		hub_dot.material_override = blade_material
		hub_dot.scale = Vector3.ONE * 0.3
		var dot_angle := float(arm_index) * PI * 0.5 + PI * 0.25
		hub_dot.position = Vector3(cos(dot_angle) * 0.44, sin(dot_angle) * 0.44, 0.2)
		blade.add_child(hub_dot)
	var spin_speed := rng.randf_range(1.15, 2.05) * (-1.0 if rng.randf() < 0.5 else 1.0)
	spin_speed *= 1.0 + 0.055 * float(maxi(0, sector - 1))
	blade_crosses.append({
		"node": blade,
		"center": center,
		"rotation": angle,
		"spin_speed": spin_speed,
		"age": 0.0,
		"checked": false,
		"rival_hit": [false, false, false]
	})
	return true


func _update_blade_crosses(delta: float) -> void:
	for i in range(blade_crosses.size() - 1, -1, -1):
		var data: Dictionary = blade_crosses[i]
		var node: Node3D = data["node"]
		var center: Vector2 = data["center"]
		var age := float(data["age"]) + delta
		data["age"] = age
		node.position.z += speed * delta
		var rotation := float(data["rotation"]) + float(data["spin_speed"]) * delta
		data["rotation"] = rotation
		node.rotation.z = rotation
		node.rotation.x = sin(age * 1.7 + center.x) * 0.12
		node.rotation.y = cos(age * 1.35 + center.y) * 0.1
		if not data["checked"] and node.position.z >= OBSTACLE_CROSS_Z:
			data["checked"] = true
			var offset := Vector2(ship.position.x - node.position.x, ship.position.y - node.position.y)
			if _blade_offset_collides(offset, rotation, BLADE_PLAYER_MARGIN):
				_damage_ship(Vector3(ship.position.x, ship.position.y, node.position.z))
		if node.position.z > DESPAWN_Z:
			node.queue_free()
			blade_crosses.remove_at(i)


func _spawn_iris_gate() -> bool:
	if not _hazard_lane_clear(9.0):
		return false
	var center := Vector2(
		rng.randf_range(-IRIS_CENTER_X_JITTER, IRIS_CENTER_X_JITTER),
		rng.randf_range(-IRIS_CENTER_Y_JITTER, IRIS_CENTER_Y_JITTER)
	)
	var gate := Node3D.new()
	gate.name = "IrisGate"
	gate.position = Vector3(center.x, center.y, SPAWN_Z)
	add_child(gate)
	var panels: Array = []
	for side in range(4):
		var panel := MeshInstance3D.new()
		panel.name = "IrisWallPanel"
		panel.mesh = iris_unit_mesh
		panel.material_override = iris_wall_material
		gate.add_child(panel)
		panels.append(panel)
	for band_index in range(4):
		var seam := MeshInstance3D.new()
		seam.name = "IrisWallSeam"
		seam.mesh = iris_unit_mesh
		seam.material_override = iris_rim_material
		gate.add_child(seam)
		panels.append(seam)
	var rim := MeshInstance3D.new()
	rim.name = "IrisOuterRim"
	rim.mesh = iris_rim_mesh
	rim.material_override = iris_rim_material
	rim.rotation.x = PI * 0.5
	rim.position.z = 0.3
	gate.add_child(rim)
	var inner_rim := MeshInstance3D.new()
	inner_rim.name = "IrisInnerRim"
	inner_rim.mesh = iris_inner_rim_mesh
	inner_rim.material_override = iris_core_material
	inner_rim.rotation.x = PI * 0.5
	inner_rim.position.z = 0.36
	gate.add_child(inner_rim)
	var petals: Array = []
	for k in range(8):
		var petal := MeshInstance3D.new()
		petal.name = "IrisClaw"
		petal.mesh = iris_unit_mesh
		petal.material_override = iris_rim_material
		gate.add_child(petal)
		petals.append(petal)
	var corner_shutters: Array = []
	for k in range(4):
		var shutter := MeshInstance3D.new()
		shutter.name = "IrisCornerShutter"
		shutter.mesh = iris_unit_mesh
		shutter.material_override = iris_wall_material
		gate.add_child(shutter)
		corner_shutters.append(shutter)
	for k in range(4):
		var corner_seam := MeshInstance3D.new()
		corner_seam.name = "IrisCornerSeam"
		corner_seam.mesh = iris_unit_mesh
		corner_seam.material_override = iris_rim_material
		gate.add_child(corner_seam)
		corner_shutters.append(corner_seam)
	var data := {
		"node": gate,
		"center": center,
		"age": 0.0,
		"phase": rng.randf_range(0.0, TAU),
		"pulse_speed": rng.randf_range(IRIS_PULSE_SPEED_MIN, IRIS_PULSE_SPEED_MAX) * (1.0 + 0.045 * float(maxi(0, sector - 1))),
		"aperture": IRIS_MIN_RADIUS,
		"panels": panels,
		"rim": rim,
		"inner_rim": inner_rim,
		"petals": petals,
		"corner_shutters": corner_shutters,
		"checked": false,
		"rival_hit": [false, false, false]
	}
	iris_gates.append(data)
	_update_iris_gate_visual(data)
	return true


func _update_iris_gate_visual(data: Dictionary) -> void:
	var aperture := float(data["aperture"])
	var side_w := maxf(0.05, IRIS_HALF_WIDTH - aperture)
	var side_h := IRIS_HALF_HEIGHT * 2.0
	var top_w := aperture * 2.0
	var top_h := maxf(0.05, IRIS_HALF_HEIGHT - aperture)
	var panels: Array = data["panels"]
	var left: MeshInstance3D = panels[0]
	left.position = Vector3(-(aperture + side_w * 0.5), 0.0, 0.0)
	left.scale = Vector3(side_w, side_h, 0.65)
	var right: MeshInstance3D = panels[1]
	right.position = Vector3(aperture + side_w * 0.5, 0.0, 0.0)
	right.scale = Vector3(side_w, side_h, 0.65)
	var top: MeshInstance3D = panels[2]
	top.position = Vector3(0.0, aperture + top_h * 0.5, 0.0)
	top.scale = Vector3(top_w, top_h, 0.65)
	var bottom: MeshInstance3D = panels[3]
	bottom.position = Vector3(0.0, -(aperture + top_h * 0.5), 0.0)
	bottom.scale = Vector3(top_w, top_h, 0.65)
	for seam_index in range(4):
		var seam: MeshInstance3D = panels[4 + seam_index]
		seam.position = Vector3(0.0, 0.0, 0.38)
		if seam_index == 0:
			seam.position.x = -(aperture + side_w * 0.5)
			seam.scale = Vector3(0.09, side_h, 0.09)
		elif seam_index == 1:
			seam.position.x = aperture + side_w * 0.5
			seam.scale = Vector3(0.09, side_h, 0.09)
		elif seam_index == 2:
			seam.position.y = aperture + top_h * 0.5
			seam.scale = Vector3(top_w, 0.09, 0.09)
		else:
			seam.position.y = -(aperture + top_h * 0.5)
			seam.scale = Vector3(top_w, 0.09, 0.09)
	var rim: MeshInstance3D = data["rim"]
	var rim_scale := aperture / 0.86
	rim.scale = Vector3(rim_scale, 1.0, rim_scale)
	var inner_rim: MeshInstance3D = data["inner_rim"]
	var inner_scale := aperture / 0.93
	inner_rim.scale = Vector3(inner_scale, 1.0, inner_scale)
	var petals: Array = data["petals"]
	for k in range(petals.size()):
		var petal: MeshInstance3D = petals[k]
		var angle := float(k) * TAU / 8.0
		petal.position = Vector3(cos(angle) * (aperture + 0.14), sin(angle) * (aperture + 0.14), 0.46)
		petal.rotation.z = angle + PI * 0.5
		petal.scale = Vector3(0.48, 0.13, 0.24) * (0.9 + 0.1 * float(k % 2))
	var corner_shutters: Array = data["corner_shutters"]
	var corner_thickness := maxf(0.46, aperture * 0.46)
	var corner_center := aperture + corner_thickness * 0.5
	var corner_width := maxf(0.72, aperture * 0.96)
	for k in range(4):
		var corner_angle := PI * 0.25 + float(k) * PI * 0.5
		var shutter: MeshInstance3D = corner_shutters[k]
		shutter.position = Vector3(cos(corner_angle) * corner_center, sin(corner_angle) * corner_center, 0.02)
		shutter.rotation.z = corner_angle + PI * 0.5
		shutter.scale = Vector3(corner_width, corner_thickness, 0.62)
		var corner_seam: MeshInstance3D = corner_shutters[4 + k]
		corner_seam.position = Vector3(cos(corner_angle) * (aperture + 0.04), sin(corner_angle) * (aperture + 0.04), 0.36)
		corner_seam.rotation.z = corner_angle + PI * 0.5
		corner_seam.scale = Vector3(corner_width * 0.7, 0.07, 0.1)


func _update_iris_gates(delta: float) -> void:
	for i in range(iris_gates.size() - 1, -1, -1):
		var data: Dictionary = iris_gates[i]
		var node: Node3D = data["node"]
		var age := float(data["age"]) + delta
		data["age"] = age
		node.position.z += speed * delta
		var wave := 0.5 - 0.5 * cos(age * float(data["pulse_speed"]) + float(data["phase"]))
		var aperture := lerpf(IRIS_MIN_RADIUS, IRIS_MAX_RADIUS, wave)
		data["aperture"] = aperture
		_update_iris_gate_visual(data)
		if not data["checked"] and node.position.z >= OBSTACLE_CROSS_Z:
			data["checked"] = true
			var offset := Vector2(ship.position.x - node.position.x, ship.position.y - node.position.y)
			if offset.length() > aperture - 0.14:
				_damage_ship(Vector3(ship.position.x, ship.position.y, node.position.z))
		if node.position.z > DESPAWN_Z:
			node.queue_free()
			iris_gates.remove_at(i)


func _spawn_gravity_well() -> bool:
	var center := Vector2.ZERO
	var found := false
	for attempt in range(12):
		var candidate := Vector2(rng.randf_range(-4.8, 4.8), rng.randf_range(-2.2, 2.2))
		if _spawn_position_clear(candidate, 3.0):
			center = candidate
			found = true
			break
	if not found:
		return false
	var well := Node3D.new()
	well.name = "GravityWell"
	well.position = Vector3(center.x, center.y, SPAWN_Z)
	add_child(well)
	var halo := MeshInstance3D.new()
	halo.name = "WellHalo"
	halo.mesh = well_halo_mesh
	halo.material_override = well_halo_material
	well.add_child(halo)
	var core := MeshInstance3D.new()
	core.name = "WellCore"
	core.mesh = well_core_mesh
	core.material_override = well_core_material
	well.add_child(core)
	var rings: Array = []
	var spins: Array = []
	for ring_index in range(well_ring_meshes.size()):
		var ring := MeshInstance3D.new()
		ring.name = "WellRing"
		ring.mesh = well_ring_meshes[ring_index]
		ring.material_override = well_ring_materials[ring_index]
		ring.rotation = Vector3(rng.randf_range(0.0, TAU), rng.randf_range(0.0, TAU), rng.randf_range(0.0, TAU))
		well.add_child(ring)
		rings.append(ring)
		spins.append(Vector3(rng.randf_range(-1.4, 1.4), rng.randf_range(-1.8, 1.8), rng.randf_range(-1.0, 1.0)))
	gravity_wells.append({
		"node": well,
		"center": center,
		"halo": halo,
		"core": core,
		"rings": rings,
		"spins": spins
	})
	return true


func _update_gravity_wells(delta: float) -> void:
	for i in range(gravity_wells.size() - 1, -1, -1):
		var data: Dictionary = gravity_wells[i]
		var node: Node3D = data["node"]
		node.position.z += speed * delta
		var halo: MeshInstance3D = data["halo"]
		halo.rotation.y += delta * 0.65
		var core: MeshInstance3D = data["core"]
		core.rotation.y -= delta * 1.1
		var rings: Array = data["rings"]
		var spins: Array = data["spins"]
		for j in range(rings.size()):
			var ring: MeshInstance3D = rings[j]
			var spin: Vector3 = spins[j]
			ring.rotation.x += spin.x * delta
			ring.rotation.y += spin.y * delta
			ring.rotation.z += spin.z * delta
		if node.position.z > DESPAWN_Z:
			node.queue_free()
			gravity_wells.remove_at(i)


func _gravity_pull_offset(_delta: float) -> Vector2:
	var pull := Vector2.ZERO
	for entry in gravity_wells:
		var node: Node3D = entry["node"]
		var wz := node.position.z
		if wz < WELL_Z_START or wz > WELL_Z_END:
			continue
		var offset := Vector2(node.position.x - ship.position.x, node.position.y - ship.position.y)
		var dist := offset.length()
		if dist <= 0.05 or dist > WELL_PULL_RADIUS:
			continue
		var falloff := 1.0 - dist / WELL_PULL_RADIUS
		var z_fade_in := clampf((wz - WELL_Z_START) / 6.0, 0.0, 1.0)
		var z_fade_out := clampf((WELL_Z_END - wz) / 4.0, 0.0, 1.0)
		var direction := offset / dist
		var tangent := Vector2(-direction.y, direction.x)
		pull += (direction * 0.72 + tangent * 0.42) * falloff * falloff * z_fade_in * z_fade_out * WELL_PULL_STRENGTH
	return pull


func _rival_crossed_plane(prev_rival_z: float, rival_z: float, prev_object_z: float, object_z: float) -> bool:
	return prev_object_z < prev_rival_z and object_z >= rival_z


func _rival_next_ring(rival_z: float) -> Dictionary:
	var best: Dictionary = {}
	var best_z := -1e20
	for entry in rings:
		if entry["passed"] or entry["frozen"]:
			continue
		var node: Node3D = entry["node"]
		var z: float = node.position.z
		if z < rival_z and z > best_z:
			best_z = z
			best = entry
	return best


func _rival_pass_ring(entry: Dictionary, ring_data: Dictionary) -> void:
	entry["energy"] = minf(RIVAL_MAX_ENERGY, float(entry["energy"]) + RIVAL_RING_ENERGY)
	entry["boost_timer"] = maxf(float(entry["boost_timer"]), RIVAL_RING_BOOST_TIME)
	entry["rings_passed"] = int(entry["rings_passed"]) + 1
	if spark_pool.is_empty():
		return
	var ring_node: Node3D = ring_data["node"]
	var rival_pos: Vector2 = entry["pos"]
	var spawn_position := Vector3(rival_pos.x, rival_pos.y, ring_node.position.z)
	var palette: Array = [entry["accent_material"]]
	_spawn_sparks(spawn_position, palette, 6, 0.55)


func _rival_hit_obstacle(entry: Dictionary, obstacle_data: Dictionary) -> void:
	var palette: Array = [spark_materials[2], spark_materials[4], entry["accent_material"]]
	var obstacle_node: Node3D = obstacle_data["node"]
	_rival_react_to_hit(entry, obstacle_node.position, palette)


func _rival_hit_hazard(entry: Dictionary, world_position: Vector3, palette: Array) -> void:
	_rival_react_to_hit(entry, world_position, palette)


func _rival_react_to_hit(entry: Dictionary, world_position: Vector3, palette: Array) -> void:
	if bool(entry["eliminated"]):
		return
	entry["energy"] = maxf(0.0, float(entry["energy"]) - RIVAL_HAZARD_ENERGY_DAMAGE)
	entry["slow_timer"] = maxf(float(entry["slow_timer"]), RIVAL_OBSTACLE_SLOW_TIME)
	entry["hit_wobble_timer"] = maxf(float(entry["hit_wobble_timer"]), RIVAL_HIT_WOBBLE_TIME)
	entry["hit_flash_timer"] = maxf(float(entry["hit_flash_timer"]), RIVAL_HIT_FLASH_TIME)
	entry["burst_timer"] = 0.0
	entry["obstacles_hit"] = int(entry["obstacles_hit"]) + 1
	if spark_pool.is_empty():
		return
	var rival_pos: Vector2 = entry["pos"]
	var spark_pos := Vector3(rival_pos.x, rival_pos.y, clampf(world_position.z, -1.5, 0.4))
	_spawn_sparks(spark_pos, palette, 9, 0.85)


func _eliminate_rival(entry: Dictionary) -> void:
	if bool(entry["eliminated"]):
		return
	entry["eliminated"] = true
	entry["energy"] = 0.0
	entry["boost_timer"] = 0.0
	entry["slow_timer"] = 0.0
	entry["hit_flash_timer"] = 0.0
	entry["hit_wobble_timer"] = 0.0
	entry["burst_timer"] = 0.0
	var ship_node: Node3D = entry["node"]
	if ship_node != null:
		ship_node.visible = false
	var tag: Control = entry["tag"]
	if tag != null:
		tag.visible = false
	var rival_pos: Vector2 = entry["pos"]
	var explosion_pos := Vector3(rival_pos.x, rival_pos.y, float(entry["z"]))
	_spawn_bomb_explosion(explosion_pos)
	if not spark_pool.is_empty():
		_spawn_sparks(
			explosion_pos,
			[
				entry["accent_material"],
				spark_materials[1],
				spark_materials[0],
				spark_materials[2],
				spark_materials[4]
			],
			42,
			1.8
		)
	_play_audio_clip("bomb", 0.82, 1.0)
	_queue_elimination_banner("CPU-%s ELIMINATED!" % String(entry["name"]))


func _blade_offset_collides(offset: Vector2, angle: float, margin: float) -> bool:
	if offset.length() < BLADE_HUB_RADIUS + margin:
		return true
	var cos_a := cos(angle)
	var sin_a := sin(angle)
	var local_x := offset.x * cos_a + offset.y * sin_a
	var local_y := -offset.x * sin_a + offset.y * cos_a
	var arm_limit := BLADE_ARM_THICKNESS + margin
	if absf(local_x) <= BLADE_HALF_LENGTH + margin and absf(local_y) <= arm_limit:
		return true
	if absf(local_y) <= BLADE_HALF_LENGTH + margin and absf(local_x) <= arm_limit:
		return true
	return false


func _rival_pillar_escape_target(pos: Vector2, center: Vector2) -> Vector2:
	var safe_x := OBSTACLE_HIT_X + RIVAL_OBSTACLE_HIT_MARGIN + 0.35
	var safe_y := OBSTACLE_HIT_Y + RIVAL_OBSTACLE_HIT_MARGIN + 0.35
	var x_min := -FLIGHT_X + 0.5
	var x_max := FLIGHT_X - 0.5
	var y_min := -FLIGHT_Y + 0.45
	var y_max := FLIGHT_Y - 0.45
	var candidates: Array[Vector2] = []
	for direction in [-1.0, 1.0]:
		candidates.append(Vector2(clampf(center.x + direction * (safe_x + 0.55), x_min, x_max), pos.y))
		candidates.append(Vector2(pos.x, clampf(center.y + direction * (safe_y + 0.55), y_min, y_max)))
	var best := pos
	var best_score := 1e20
	for candidate in candidates:
		var score := candidate.distance_to(pos)
		var clear_x := absf(candidate.x - center.x) >= safe_x - 0.02
		var clear_y := absf(candidate.y - center.y) >= safe_y - 0.02
		if not (clear_x or clear_y):
			score += 100.0
		if score < best_score:
			best_score = score
			best = candidate
	return best


func _rival_blade_predicted_hit(pos: Vector2, center: Vector2, blade: Dictionary, time_ahead: float) -> bool:
	var offset := pos - center
	if offset.length() > BLADE_HALF_LENGTH + BLADE_HUB_RADIUS + 1.2:
		return false
	var predicted_angle := float(blade["rotation"]) + float(blade["spin_speed"]) * time_ahead
	return _blade_offset_collides(offset, predicted_angle, RIVAL_HAZARD_MARGIN + 0.3)


func _rival_blade_safe_target(pos: Vector2, center: Vector2, blade: Dictionary, time_ahead: float) -> Vector2:
	var angle := float(blade["rotation"]) + float(blade["spin_speed"]) * time_ahead
	var radius := 2.55
	var best := pos
	var best_score := 1e20
	for k in range(4):
		var quadrant_angle := angle + PI * 0.25 + float(k) * PI * 0.5
		var candidate := center + Vector2(cos(quadrant_angle), sin(quadrant_angle)) * radius
		candidate.x = clampf(candidate.x, -FLIGHT_X + 0.55, FLIGHT_X - 0.55)
		candidate.y = clampf(candidate.y, -FLIGHT_Y + 0.45, FLIGHT_Y - 0.45)
		if _blade_offset_collides(candidate - center, angle, RIVAL_HAZARD_MARGIN + 0.35):
			continue
		var score := candidate.distance_to(pos)
		if score < best_score:
			best_score = score
			best = candidate
	return best


func _rival_hazard_response(entry: Dictionary, key: String, delta: float, touched: Dictionary) -> float:
	touched[key] = true
	var seen: Dictionary = entry["hazard_seen"]
	if not seen.has(key):
		seen[key] = 0.0
		return 0.0
	var age := float(seen[key]) + delta
	seen[key] = age
	var delay := float(entry["reaction_delay"])
	if age <= delay:
		return 0.0
	return clampf((age - delay) / maxf(RIVAL_REACTION_RAMP, 0.0001), 0.0, 1.0)


func _rival_point_segment_distance(point: Vector2, a: Vector2, b: Vector2) -> float:
	var ab := b - a
	var length_sq := ab.length_squared()
	if length_sq <= 0.0001:
		return point.distance_to(a)
	var t := clampf((point - a).dot(ab) / length_sq, 0.0, 1.0)
	return point.distance_to(a + ab * t)


func _rival_lane_hazard_target(
	entry: Dictionary,
	rival_pos: Vector2,
	rival_z: float,
	base_target: Vector2,
	delta: float,
	touched: Dictionary
) -> Dictionary:
	var ready: Array = []
	var nearest_urgency := 0.0
	for obstacle_entry in obstacles:
		if obstacle_entry["checked"]:
			continue
		var obstacle_node: Node3D = obstacle_entry["node"]
		var oz := obstacle_node.position.z
		if oz > rival_z + 0.5 or oz < rival_z - RIVAL_LOOKAHEAD:
			continue
		var obstacle_key := "obs_%d" % obstacle_node.get_instance_id()
		var obstacle_response := _rival_hazard_response(entry, obstacle_key, delta, touched)
		if obstacle_response <= 0.0:
			continue
		var ahead := maxf(0.0, rival_z - oz)
		var obstacle_urgency := clampf(1.0 - ahead / RIVAL_LOOKAHEAD, 0.0, 1.0) * obstacle_response
		ready.append({
			"kind": "obstacle",
			"center": Vector2(obstacle_node.position.x, obstacle_node.position.y),
			"urgency": obstacle_urgency
		})
		nearest_urgency = maxf(nearest_urgency, obstacle_urgency)
	for gate in laser_gates:
		if gate["checked"]:
			continue
		var gate_node: Node3D = gate["node"]
		var gz := gate_node.position.z
		if gz > rival_z + 0.5 or gz < rival_z - RIVAL_LOOKAHEAD:
			continue
		var gate_key := "laser_%d" % gate_node.get_instance_id()
		var gate_response := _rival_hazard_response(entry, gate_key, delta, touched)
		if gate_response <= 0.0:
			continue
		var ahead := maxf(0.0, rival_z - gz)
		var gate_urgency := clampf(1.0 - ahead / RIVAL_LOOKAHEAD, 0.0, 1.0) * gate_response
		ready.append({
			"kind": "laser",
			"orientation": int(gate["orientation"]),
			"safe_sign": float(gate["safe_sign"]),
			"urgency": gate_urgency
		})
		nearest_urgency = maxf(nearest_urgency, gate_urgency)
	for bomb in bombs:
		var target_z := float(bomb["target_z"])
		if target_z > rival_z + 0.5 or target_z < rival_z - RIVAL_LOOKAHEAD:
			continue
		var bomb_node: Node3D = bomb["node"]
		var bomb_key := "bomb_%d" % bomb_node.get_instance_id()
		var bomb_response := _rival_hazard_response(entry, bomb_key, delta, touched)
		if bomb_response <= 0.0:
			continue
		var ahead := maxf(0.0, rival_z - target_z)
		var bomb_urgency := clampf(1.0 - ahead / RIVAL_LOOKAHEAD, 0.0, 1.0) * bomb_response
		ready.append({
			"kind": "bomb",
			"center": Vector2(float(bomb["target_x"]), float(bomb["target_y"])),
			"radius": BOMB_BLAST_RADIUS + RIVAL_HAZARD_MARGIN,
			"urgency": bomb_urgency
		})
		nearest_urgency = maxf(nearest_urgency, bomb_urgency)
	if ready.is_empty():
		return {}

	var candidates: Array[Vector2] = []
	var xs := [-7.1, -5.3, -3.55, -1.78, 0.0, 1.78, 3.55, 5.3, 7.1]
	var ys := [-3.6, -2.4, -1.2, 0.0, 1.2, 2.4, 3.6]
	for x in xs:
		for y in ys:
			candidates.append(Vector2(float(x), float(y)))
	candidates.append(rival_pos)
	var base_candidate := Vector2(
		clampf(base_target.x, -FLIGHT_X + 0.5, FLIGHT_X - 0.5),
		clampf(base_target.y, -FLIGHT_Y + 0.4, FLIGHT_Y - 0.4)
	)
	candidates.append(base_candidate)
	for offset in [Vector2(2.6, 0.0), Vector2(-2.6, 0.0), Vector2(0.0, 2.2), Vector2(0.0, -2.2)]:
		var escape: Vector2 = rival_pos + offset
		escape.x = clampf(escape.x, -FLIGHT_X + 0.5, FLIGHT_X - 0.5)
		escape.y = clampf(escape.y, -FLIGHT_Y + 0.4, FLIGHT_Y - 0.4)
		candidates.append(escape)

	var clearance := RIVAL_HAZARD_MARGIN + 0.35
	var best := rival_pos
	var best_score := 1e20
	for candidate in candidates:
		var danger := 0.0
		var seg := candidate - rival_pos
		var seg_len := seg.length()
		var seg_dir := seg / seg_len if seg_len > 0.0001 else Vector2.ZERO
		var path_reach := minf(seg_len, 6.0)
		for hazard in ready:
			var kind := String(hazard["kind"])
			var urgency := float(hazard["urgency"])
			match kind:
				"obstacle":
					var obstacle_center: Vector2 = hazard["center"]
					var hit_x := OBSTACLE_HIT_X + clearance
					var hit_y := OBSTACLE_HIT_Y + clearance
					var blocked := absf(candidate.x - obstacle_center.x) < hit_x and absf(candidate.y - obstacle_center.y) < hit_y
					if not blocked and path_reach > 0.08:
						for sample_index in range(1, 5):
							var sample := rival_pos + seg_dir * path_reach * float(sample_index) / 4.0
							if absf(sample.x - obstacle_center.x) < hit_x and absf(sample.y - obstacle_center.y) < hit_y:
								blocked = true
								break
					if blocked:
						danger += 100.0 * (0.55 + urgency)
					else:
						var near_x := maxf(0.0, hit_x + 0.9 - absf(candidate.x - obstacle_center.x))
						var near_y := maxf(0.0, hit_y + 0.9 - absf(candidate.y - obstacle_center.y))
						if near_x > 0.0 and near_y > 0.0:
							danger += minf(near_x, near_y) * 0.7
				"laser":
					var orientation := int(hazard["orientation"])
					var safe_sign := float(hazard["safe_sign"])
					var coord := candidate.y if orientation == 0 else candidate.x
					var safe_coord := coord * safe_sign
					var safe_limit := LASER_SAFE_MARGIN + clearance
					if safe_coord < safe_limit:
						danger += 100.0 * (0.55 + urgency) * (1.0 + minf(4.0, safe_limit - safe_coord))
					else:
						danger += maxf(0.0, 2.0 - safe_coord) * 0.35
				"bomb":
					var bomb_center: Vector2 = hazard["center"]
					var bomb_radius := float(hazard["radius"])
					var endpoint_dist := candidate.distance_to(bomb_center)
					var path_dist := _rival_point_segment_distance(bomb_center, rival_pos, candidate)
					if endpoint_dist <= bomb_radius + 0.35 or path_dist <= bomb_radius + 0.2:
						danger += 100.0 * (0.55 + urgency) * (1.0 + minf(3.0, bomb_radius + 0.35 - minf(endpoint_dist, path_dist)))
					else:
						danger += maxf(0.0, bomb_radius + 1.5 - minf(endpoint_dist, path_dist)) * 0.55
		var score := danger + candidate.distance_to(base_target) * 0.05 + candidate.distance_to(rival_pos) * 0.04
		if score < best_score:
			best_score = score
			best = candidate
	if best.distance_to(base_candidate) <= 0.15:
		return {}
	return {
		"target": best,
		"urgency": clampf(maxf(nearest_urgency, 0.35), 0.0, 1.0)
	}


func _rival_aim_target(
	entry: Dictionary,
	rival_pos: Vector2,
	rival_z: float,
	base_target: Vector2,
	delta: float
) -> Vector2:
	var aim := base_target
	var avoid_pos := Vector2.ZERO
	var avoid_urgency := 0.0
	var touched: Dictionary = {}
	var lane_target := _rival_lane_hazard_target(entry, rival_pos, rival_z, base_target, delta, touched)
	if not lane_target.is_empty():
		avoid_pos = lane_target["target"]
		avoid_urgency = float(lane_target["urgency"])
	for blade in blade_crosses:
		if blade["checked"]:
			continue
		var blade_node: Node3D = blade["node"]
		var bz := blade_node.position.z
		if bz > rival_z + 0.5 or bz < rival_z - RIVAL_LOOKAHEAD:
			continue
		var blade_key := "blade_%d" % blade_node.get_instance_id()
		var blade_response := _rival_hazard_response(entry, blade_key, delta, touched)
		if blade_response <= 0.0:
			continue
		var blade_center: Vector2 = blade["center"]
		var ahead := maxf(0.0, rival_z - bz)
		var time_ahead := ahead / maxf(speed, START_SPEED)
		if not _rival_blade_predicted_hit(rival_pos, blade_center, blade, time_ahead + 0.12):
			continue
		var urgency := clampf(1.0 - ahead / RIVAL_LOOKAHEAD, 0.0, 1.0) * blade_response
		var candidate := _rival_blade_safe_target(rival_pos, blade_center, blade, time_ahead)
		if urgency > avoid_urgency:
			avoid_urgency = urgency
			avoid_pos = candidate
	for iris in iris_gates:
		if iris["checked"]:
			continue
		var iris_node: Node3D = iris["node"]
		var iz := iris_node.position.z
		if iz > rival_z + 0.5 or iz < rival_z - RIVAL_LOOKAHEAD:
			continue
		var iris_key := "iris_%d" % iris_node.get_instance_id()
		var iris_response := _rival_hazard_response(entry, iris_key, delta, touched)
		if iris_response <= 0.0:
			continue
		var iris_center: Vector2 = iris["center"]
		var ahead := maxf(0.0, rival_z - iz)
		var urgency := clampf(1.0 - ahead / RIVAL_LOOKAHEAD, 0.0, 1.0) * iris_response
		var candidate := Vector2(
			clampf(iris_center.x, -FLIGHT_X + 0.45, FLIGHT_X - 0.45),
			clampf(iris_center.y, -FLIGHT_Y + 0.35, FLIGHT_Y - 0.35)
		)
		var iris_urgency := maxf(urgency, 0.2 * iris_response)
		if iris_urgency > avoid_urgency:
			avoid_urgency = iris_urgency
			avoid_pos = candidate
	for well in gravity_wells:
		var well_node: Node3D = well["node"]
		var wz := well_node.position.z
		if wz > rival_z + 0.5 or wz < rival_z - RIVAL_LOOKAHEAD:
			continue
		var well_key := "well_%d" % well_node.get_instance_id()
		var well_response := _rival_hazard_response(entry, well_key, delta, touched)
		if well_response <= 0.0:
			continue
		var well_center := Vector2(well_node.position.x, well_node.position.y)
		var offset := rival_pos - well_center
		var dist := offset.length()
		if dist < WELL_PULL_RADIUS + 1.0:
			if dist < 0.05:
				offset = Vector2(1.0, 0.0)
				dist = 1.0
			var ahead := maxf(0.0, rival_z - wz)
			var urgency := clampf(1.0 - ahead / RIVAL_LOOKAHEAD, 0.0, 1.0) * well_response
			var candidate := well_center + offset.normalized() * (WELL_PULL_RADIUS + 1.6)
			candidate.x = clampf(candidate.x, -FLIGHT_X + 0.5, FLIGHT_X - 0.5)
			candidate.y = clampf(candidate.y, -FLIGHT_Y + 0.45, FLIGHT_Y - 0.45)
			if urgency > avoid_urgency:
				avoid_urgency = urgency
				avoid_pos = candidate
	for blocker in half_tunnel_blockers:
		if blocker["checked"]:
			continue
		var blocker_node: Node3D = blocker["node"]
		var bz := blocker_node.position.z
		if bz > rival_z + 0.5 or bz < rival_z - RIVAL_LOOKAHEAD:
			continue
		var blocker_key := "blocker_%d" % blocker_node.get_instance_id()
		var blocker_response := _rival_hazard_response(entry, blocker_key, delta, touched)
		if blocker_response <= 0.0:
			continue
		var ahead := maxf(0.0, rival_z - bz)
		var urgency := clampf(1.0 - ahead / RIVAL_LOOKAHEAD, 0.0, 1.0) * blocker_response
		if urgency <= avoid_urgency:
			continue
		var side := int(blocker["side"])
		var blocker_target := rival_pos
		match side:
			HALF_BLOCKER_LEFT:
				blocker_target.x = clampf(rival_pos.x, 1.8, FLIGHT_X - 0.45)
			HALF_BLOCKER_RIGHT:
				blocker_target.x = clampf(rival_pos.x, -FLIGHT_X + 0.45, -1.8)
			HALF_BLOCKER_TOP:
				blocker_target.y = clampf(rival_pos.y, -FLIGHT_Y + 0.4, -1.8)
			HALF_BLOCKER_BOTTOM:
				blocker_target.y = clampf(rival_pos.y, 1.8, FLIGHT_Y - 0.4)
		avoid_urgency = urgency
		avoid_pos = blocker_target
	for sweeper in sweeper_beams:
		if sweeper["checked"]:
			continue
		var sweeper_node: Node3D = sweeper["node"]
		var sz := sweeper_node.position.z
		if sz > rival_z + 0.5 or sz < rival_z - RIVAL_LOOKAHEAD:
			continue
		var sweeper_key := "sweeper_%d" % sweeper_node.get_instance_id()
		var sweeper_response := _rival_hazard_response(entry, sweeper_key, delta, touched)
		if sweeper_response <= 0.0:
			continue
		var ahead := maxf(0.0, rival_z - sz)
		var sweeper_urgency := maxf(clampf(1.0 - ahead / RIVAL_LOOKAHEAD, 0.0, 1.0), 0.15) * sweeper_response
		if sweeper_urgency <= avoid_urgency:
			continue
		var time_ahead := ahead / maxf(speed, START_SPEED)
		var predicted_rotation := float(sweeper["rotation"]) + float(sweeper["rotation_speed"]) * (time_ahead + 0.1)
		var normal := Vector2(-sin(predicted_rotation), cos(predicted_rotation))
		var sweeper_center: Vector2 = sweeper["center"]
		var best_sweeper := rival_pos
		var best_sweeper_score := 1e20
		for normal_sign in [-1.0, 1.0]:
			var candidate: Vector2 = sweeper_center + normal * float(normal_sign) * 2.5
			candidate.x = clampf(candidate.x, -FLIGHT_X + 0.5, FLIGHT_X - 0.5)
			candidate.y = clampf(candidate.y, -FLIGHT_Y + 0.45, FLIGHT_Y - 0.45)
			if _sweeper_offset_collides(candidate - sweeper_center, predicted_rotation, RIVAL_HAZARD_MARGIN + 0.25):
				continue
			var candidate_score: float = candidate.distance_to(rival_pos)
			if candidate_score < best_sweeper_score:
				best_sweeper_score = candidate_score
				best_sweeper = candidate
		avoid_urgency = sweeper_urgency
		avoid_pos = best_sweeper
	for sliding_gate in sliding_gates:
		if sliding_gate["checked"]:
			continue
		var gate_node: Node3D = sliding_gate["node"]
		var gz := gate_node.position.z
		if gz > rival_z + 0.5 or gz < rival_z - RIVAL_LOOKAHEAD:
			continue
		var sliding_key := "sliding_%d" % gate_node.get_instance_id()
		var sliding_response := _rival_hazard_response(entry, sliding_key, delta, touched)
		if sliding_response <= 0.0:
			continue
		var ahead := maxf(0.0, rival_z - gz)
		var gate_urgency := maxf(clampf(1.0 - ahead / RIVAL_LOOKAHEAD, 0.0, 1.0), 0.15) * sliding_response
		if gate_urgency <= avoid_urgency:
			continue
		var time_ahead := ahead / maxf(speed, START_SPEED)
		var future_gap := _sliding_gate_gap_half(
			float(sliding_gate["age"]) + time_ahead,
			float(sliding_gate["phase"]),
			float(sliding_gate["slide_speed"])
		)
		var lane_limit := maxf(0.25, future_gap - RIVAL_HAZARD_MARGIN - 0.55)
		var gate_target := Vector2(
			clampf(rival_pos.x, -lane_limit, lane_limit),
			rival_pos.y
		)
		avoid_urgency = gate_urgency
		avoid_pos = gate_target
	var seen_keys: Array = entry["hazard_seen"].keys()
	for seen_key in seen_keys:
		if not touched.has(seen_key):
			entry["hazard_seen"].erase(seen_key)
	if avoid_urgency > 0.001:
		aim = aim.lerp(avoid_pos, clampf(avoid_urgency * 1.35, 0.0, 1.0))
	return aim


func _update_rivals(delta: float) -> void:
	if rivals.is_empty():
		return
	for rival_index in range(rivals.size()):
		var entry: Dictionary = rivals[rival_index]
		if bool(entry["eliminated"]):
			continue
		var prev_z := float(entry["z"])
		var boost_timer := maxf(0.0, float(entry["boost_timer"]) - delta)
		var slow_timer := maxf(0.0, float(entry["slow_timer"]) - delta)
		var hit_flash_timer := maxf(0.0, float(entry["hit_flash_timer"]) - delta)
		var hit_wobble_timer := maxf(0.0, float(entry["hit_wobble_timer"]) - delta)
		var burst_timer := maxf(0.0, float(entry["burst_timer"]) - delta)
		var burst_cooldown := maxf(0.0, float(entry["burst_cooldown"]) - delta)
		var burst_interval := float(entry["burst_interval"])
		if burst_timer <= 0.0 and burst_cooldown <= 0.0 and burst_interval > 0.0:
			burst_timer = float(entry["burst_duration"])
			burst_cooldown = burst_interval * rng.randf_range(0.85, 1.2)
		var oversteer_timer := maxf(0.0, float(entry["oversteer_timer"]) - delta)
		var oversteer_cooldown := maxf(0.0, float(entry["oversteer_cooldown"]) - delta)
		if oversteer_timer <= 0.0 and oversteer_cooldown <= 0.0:
			oversteer_cooldown = rng.randf_range(RIVAL_OVERSTEER_INTERVAL_MIN, RIVAL_OVERSTEER_INTERVAL_MAX)
			if rng.randf() < 0.65:
				oversteer_timer = RIVAL_OVERSTEER_TIME * rng.randf_range(0.8, 1.15)
				entry["oversteer_sign"] = 1.0 if rng.randf() < 0.5 else -1.0
		entry["boost_timer"] = boost_timer
		entry["slow_timer"] = slow_timer
		entry["hit_flash_timer"] = hit_flash_timer
		entry["hit_wobble_timer"] = hit_wobble_timer
		entry["burst_timer"] = burst_timer
		entry["burst_cooldown"] = burst_cooldown
		entry["oversteer_timer"] = oversteer_timer
		entry["oversteer_cooldown"] = oversteer_cooldown

		var progress := float(entry["progress"])
		var lead := progress - player_progress
		var rubber_target := 0.0
		if lead < -RIVAL_RUBBER_DEADZONE:
			rubber_target = clampf((-lead - RIVAL_RUBBER_DEADZONE) / RIVAL_RUBBER_RANGE, 0.0, 1.0) * RIVAL_RUBBER_BOOST_MAX
		elif lead > RIVAL_RUBBER_DEADZONE:
			rubber_target = -clampf((lead - RIVAL_RUBBER_DEADZONE) / RIVAL_RUBBER_RANGE, 0.0, 1.0) * RIVAL_RUBBER_EASE_MAX
		var rubber := lerpf(float(entry["rubber_band"]), rubber_target, 1.0 - exp(-RIVAL_RUBBER_SMOOTH_RATE * delta))
		entry["rubber_band"] = rubber
		var speed_ratio := (1.0 + rubber) * float(entry["pace_factor"])
		if burst_timer > 0.0:
			speed_ratio *= float(entry["burst_factor"])
		if boost_timer > 0.0:
			speed_ratio *= RIVAL_RING_BOOST_FACTOR
		if slow_timer > 0.0:
			speed_ratio *= RIVAL_OBSTACLE_SLOW_FACTOR
		var rival_speed := speed * speed_ratio
		entry["current_speed"] = rival_speed
		progress += rival_speed * delta
		entry["progress"] = progress
		var rival_z := player_progress - progress
		entry["z"] = rival_z

		var rival_pos: Vector2 = entry["pos"]
		for ring_entry in rings:
			if ring_entry["passed"] or ring_entry["frozen"]:
				continue
			if not ring_entry.has("rival_pass"):
				ring_entry["rival_pass"] = [false, false, false]
			var ring_flags: Array = ring_entry["rival_pass"]
			if bool(ring_flags[rival_index]):
				continue
			var ring_node: Node3D = ring_entry["node"]
			var ring_z: float = ring_node.position.z
			var prev_ring_z := ring_z - speed * delta
			if _rival_crossed_plane(prev_z, rival_z, prev_ring_z, ring_z):
				ring_flags[rival_index] = true
				var ring_offset := Vector2(ring_node.position.x - rival_pos.x, ring_node.position.y - rival_pos.y)
				if ring_offset.length() <= RING_PASS_RADIUS:
					_rival_pass_ring(entry, ring_entry)
				else:
					entry["rings_missed"] = int(entry["rings_missed"]) + 1

		for obstacle_entry in obstacles:
			if not obstacle_entry.has("rival_hit"):
				obstacle_entry["rival_hit"] = [false, false, false]
			var obstacle_flags: Array = obstacle_entry["rival_hit"]
			if bool(obstacle_flags[rival_index]):
				continue
			var obstacle_node: Node3D = obstacle_entry["node"]
			var obstacle_z: float = obstacle_node.position.z
			var prev_obstacle_z := obstacle_z - speed * delta
			if _rival_crossed_plane(prev_z, rival_z, prev_obstacle_z, obstacle_z):
				obstacle_flags[rival_index] = true
				var hit_dx := absf(obstacle_node.position.x - rival_pos.x)
				var hit_dy := absf(obstacle_node.position.y - rival_pos.y)
				if hit_dx < OBSTACLE_HIT_X + RIVAL_OBSTACLE_HIT_MARGIN and hit_dy < OBSTACLE_HIT_Y + RIVAL_OBSTACLE_HIT_MARGIN:
					_rival_hit_obstacle(entry, obstacle_entry)

		for blocker in half_tunnel_blockers:
			if not blocker.has("rival_hit"):
				blocker["rival_hit"] = [false, false, false]
			var blocker_flags: Array = blocker["rival_hit"]
			if bool(blocker_flags[rival_index]):
				continue
			var blocker_node: Node3D = blocker["node"]
			var blocker_z: float = blocker_node.position.z
			var prev_blocker_z := blocker_z - speed * delta
			if _rival_crossed_plane(prev_z, rival_z, prev_blocker_z, blocker_z):
				blocker_flags[rival_index] = true
				if _half_blocker_contains(int(blocker["side"]), rival_pos, RIVAL_HAZARD_MARGIN):
					_rival_hit_hazard(
						entry,
						blocker_node.position,
						[half_blocker_frame_material, half_blocker_warning_material, entry["accent_material"]]
					)

		for sweeper in sweeper_beams:
			if not sweeper.has("rival_hit"):
				sweeper["rival_hit"] = [false, false, false]
			var sweeper_flags: Array = sweeper["rival_hit"]
			if bool(sweeper_flags[rival_index]):
				continue
			var sweeper_node: Node3D = sweeper["node"]
			var sweeper_z: float = sweeper_node.position.z
			var prev_sweeper_z := sweeper_z - speed * delta
			if _rival_crossed_plane(prev_z, rival_z, prev_sweeper_z, sweeper_z):
				sweeper_flags[rival_index] = true
				var sweeper_center: Vector2 = sweeper["center"]
				var sweeper_offset := rival_pos - sweeper_center
				if _sweeper_offset_collides(sweeper_offset, float(sweeper["rotation"]), RIVAL_HAZARD_MARGIN):
					_rival_hit_hazard(
						entry,
						sweeper_node.position,
						[sweeper_core_material, sweeper_beam_material, entry["accent_material"]]
					)

		for sliding_gate in sliding_gates:
			if not sliding_gate.has("rival_hit"):
				sliding_gate["rival_hit"] = [false, false, false]
			var gate_flags: Array = sliding_gate["rival_hit"]
			if bool(gate_flags[rival_index]):
				continue
			var gate_node: Node3D = sliding_gate["node"]
			var gate_z: float = gate_node.position.z
			var prev_gate_z := gate_z - speed * delta
			if _rival_crossed_plane(prev_z, rival_z, prev_gate_z, gate_z):
				gate_flags[rival_index] = true
				var gap_half := float(sliding_gate["gap_half"])
				if absf(rival_pos.x - gate_node.position.x) > maxf(0.2, gap_half - RIVAL_HAZARD_MARGIN):
					_rival_hit_hazard(
						entry,
						gate_node.position,
						[sliding_gate_frame_material, sliding_gate_warning_material, entry["accent_material"]]
					)

		for laser_gate in laser_gates:
			if not laser_gate.has("rival_hit"):
				laser_gate["rival_hit"] = [false, false, false]
			var laser_flags: Array = laser_gate["rival_hit"]
			if bool(laser_flags[rival_index]):
				continue
			var laser_node: Node3D = laser_gate["node"]
			var laser_z: float = laser_node.position.z
			var prev_laser_z := laser_z - speed * delta
			if _rival_crossed_plane(prev_z, rival_z, prev_laser_z, laser_z):
				laser_flags[rival_index] = true
				var laser_coordinate := rival_pos.y if int(laser_gate["orientation"]) == 0 else rival_pos.x
				if laser_coordinate * float(laser_gate["safe_sign"]) < -LASER_SAFE_MARGIN:
					_rival_hit_hazard(
						entry,
						laser_node.position,
						[laser_beam_material, laser_core_material, entry["accent_material"]]
					)

		for bomb in bombs:
			if not bomb.has("rival_hit"):
				bomb["rival_hit"] = [false, false, false]
			var bomb_flags: Array = bomb["rival_hit"]
			if bool(bomb_flags[rival_index]):
				continue
			var bomb_node: Node3D = bomb["node"]
			var bomb_z: float = bomb_node.position.z
			var prev_bomb_z := bomb_z - speed * delta
			if _rival_crossed_plane(prev_z, rival_z, prev_bomb_z, bomb_z):
				bomb_flags[rival_index] = true
				var bomb_center := Vector2(bomb_node.position.x, bomb_node.position.y)
				if bomb_center.distance_to(rival_pos) <= BOMB_HIT_RADIUS + RIVAL_HAZARD_MARGIN:
					if not bomb.has("rival_damaged"):
						bomb["rival_damaged"] = [false, false, false]
					var bomb_damaged: Array = bomb["rival_damaged"]
					if not bool(bomb_damaged[rival_index]):
						bomb_damaged[rival_index] = true
						_rival_hit_hazard(
							entry,
							bomb_node.position,
							[spark_materials[1], spark_materials[2], entry["accent_material"]]
						)

		for blade in blade_crosses:
			if not blade.has("rival_hit"):
				blade["rival_hit"] = [false, false, false]
			var blade_flags: Array = blade["rival_hit"]
			if bool(blade_flags[rival_index]):
				continue
			var blade_node: Node3D = blade["node"]
			var blade_z: float = blade_node.position.z
			var prev_blade_z := blade_z - speed * delta
			if _rival_crossed_plane(prev_z, rival_z, prev_blade_z, blade_z):
				blade_flags[rival_index] = true
				var blade_offset := Vector2(rival_pos.x - blade_node.position.x, rival_pos.y - blade_node.position.y)
				if _blade_offset_collides(blade_offset, float(blade["rotation"]), RIVAL_HAZARD_MARGIN):
					_rival_hit_hazard(
						entry,
						blade_node.position,
						[blade_core_material, blade_material, entry["accent_material"]]
					)

		for iris in iris_gates:
			if not iris.has("rival_hit"):
				iris["rival_hit"] = [false, false, false]
			var iris_flags: Array = iris["rival_hit"]
			if bool(iris_flags[rival_index]):
				continue
			var iris_node: Node3D = iris["node"]
			var iris_z: float = iris_node.position.z
			var prev_iris_z := iris_z - speed * delta
			if _rival_crossed_plane(prev_z, rival_z, prev_iris_z, iris_z):
				iris_flags[rival_index] = true
				var iris_offset := Vector2(rival_pos.x - iris_node.position.x, rival_pos.y - iris_node.position.y)
				if iris_offset.length() > float(iris["aperture"]) - 0.26:
					_rival_hit_hazard(
						entry,
						iris_node.position,
						[iris_rim_material, iris_core_material, entry["accent_material"]]
					)

		if float(entry["energy"]) <= 0.0:
			_eliminate_rival(entry)
			continue

		var next_ring := _rival_next_ring(rival_z)
		var target := Vector2.ZERO
		if not next_ring.is_empty():
			var target_node: Node3D = next_ring["node"]
			target = Vector2(target_node.position.x, target_node.position.y)
		else:
			var idle_phase := float(entry["phase"])
			target = Vector2(sin(run_time * 0.8 + idle_phase) * 2.2, cos(run_time * 0.6 + idle_phase * 1.4) * 1.1)

		var wobble_vec: Vector2 = entry["wobble"]
		var wobble_freq: Vector2 = entry["wobble_freq"]
		var phase := float(entry["phase"])
		var wobble := Vector2(
			sin(run_time * wobble_freq.x + phase) * wobble_vec.x,
			cos(run_time * wobble_freq.y + phase * 1.7) * wobble_vec.y
		)
		var aim := _rival_aim_target(entry, rival_pos, rival_z, target, delta)
		aim += wobble
		var oversteer_ratio := 0.0
		var oversteer_sign := float(entry["oversteer_sign"])
		if oversteer_timer > 0.0:
			oversteer_ratio = sin(clampf(oversteer_timer / RIVAL_OVERSTEER_TIME, 0.0, 1.0) * PI)
			aim += Vector2(oversteer_sign * RIVAL_OVERSTEER_OFFSET * oversteer_ratio, 0.0)
		var wobble_ratio := clampf(hit_wobble_timer / RIVAL_HIT_WOBBLE_TIME, 0.0, 1.0)
		if wobble_ratio > 0.0:
			aim += Vector2(
				sin(run_time * 14.0 + phase * 1.9) * 0.95,
				cos(run_time * 12.0 + phase * 1.3) * 0.62
			) * wobble_ratio
		var old_pos := rival_pos
		var to_aim := aim - rival_pos
		var steer_speed := float(entry["steer_speed"])
		var desired_velocity := to_aim.limit_length(steer_speed)
		desired_velocity.x += oversteer_sign * RIVAL_OVERSTEER_LATERAL * oversteer_ratio
		var steer_velocity: Vector2 = entry["steer_velocity"]
		steer_velocity = steer_velocity.move_toward(desired_velocity, RIVAL_STEER_ACCEL * delta)
		if steer_velocity.length() > steer_speed:
			steer_velocity = steer_velocity.normalized() * steer_speed
		entry["steer_velocity"] = steer_velocity
		rival_pos += steer_velocity * delta
		rival_pos.x = clampf(rival_pos.x, -FLIGHT_X + 0.4, FLIGHT_X - 0.4)
		rival_pos.y = clampf(rival_pos.y, -FLIGHT_Y + 0.35, FLIGHT_Y - 0.35)
		entry["pos"] = rival_pos
		var lateral_velocity := (rival_pos - old_pos) / maxf(delta, 0.0001)
		var catchup_ratio := clampf(rubber / maxf(RIVAL_RUBBER_BOOST_MAX, 0.0001), 0.0, 1.0)
		var bank_boost := 1.0
		if boost_timer > 0.0:
			bank_boost += 0.16
		if burst_timer > 0.0:
			bank_boost += 0.2
		bank_boost += catchup_ratio * 0.14

		var ship_node: Node3D = entry["node"]
		ship_node.position = Vector3(rival_pos.x, rival_pos.y, rival_z)
		ship_node.visible = rival_z >= RIVAL_MIN_VISIBLE_Z and rival_z <= RIVAL_MAX_VISIBLE_Z
		var roll_target := clampf(-lateral_velocity.x * 0.055, -0.58, 0.58) * bank_boost
		var pitch_target := clampf(lateral_velocity.y * 0.04, -0.28, 0.28) * bank_boost
		roll_target += oversteer_sign * RIVAL_OVERSTEER_LATERAL * 0.16 * oversteer_ratio
		pitch_target += sin(run_time * 7.0 + phase) * 0.04 * oversteer_ratio
		if wobble_ratio > 0.0:
			roll_target += sin(run_time * 14.0 + phase * 2.3) * 0.2 * wobble_ratio
			pitch_target += cos(run_time * 12.0 + phase * 1.7) * 0.1 * wobble_ratio
		ship_node.rotation.z = lerp_angle(
			ship_node.rotation.z,
			clampf(roll_target, -0.86, 0.86),
			1.0 - exp(-10.0 * delta)
		)
		ship_node.rotation.x = lerp_angle(
			ship_node.rotation.x,
			clampf(pitch_target, -0.48, 0.48),
			1.0 - exp(-8.0 * delta)
		)
		ship_node.rotation.y = lerp_angle(ship_node.rotation.y, clampf(lateral_velocity.x * 0.012, -0.14, 0.14), 1.0 - exp(-6.0 * delta))

		var flame_length := 1.0
		if boost_timer > 0.0:
			flame_length += 0.3
		elif slow_timer > 0.0:
			flame_length *= 0.5
		if burst_timer > 0.0:
			flame_length += 0.18
		flame_length += catchup_ratio * 0.16 + oversteer_ratio * 0.06
		if wobble_ratio > 0.0:
			flame_length *= 1.0 - 0.2 * wobble_ratio
		flame_length = maxf(0.35, flame_length)
		var flames: Array = entry["flames"]
		for flame in flames:
			var flame_node: MeshInstance3D = flame
			flame_node.scale = Vector3(1.0, flame_length, 1.0)

		var trails: Array = entry["trails"]
		for trail_data in trails:
			var trail_node: MeshInstance3D = trail_data["node"]
			var trail_index := int(trail_data["index"])
			var trail_width := float(trail_data["base_width"]) * (0.8 + 0.24 * flame_length + 0.05 * float(2 - trail_index))
			if wobble_ratio > 0.0:
				trail_width *= 0.74 + 0.26 * (1.0 - wobble_ratio)
			var trail_length := float(trail_data["base_length"]) * (0.64 + 0.52 * flame_length)
			trail_node.scale = Vector3(trail_width, trail_width * 0.46, trail_length)


func _break_combo() -> void:
	combo = 1


func _damage_ship(
	hit_position: Vector3 = Vector3.ZERO,
	damage: float = OBSTACLE_DAMAGE,
	heavy: bool = false
) -> bool:
	if powerup_timers[POWERUP_SHIELD] > 0.0:
		powerup_timers[POWERUP_SHIELD] = 0.0
		shake_time = SHAKE_DURATION
		shake_power = 0.3 if heavy else 0.15
		hit_flash_alpha = maxf(hit_flash_alpha, 0.18 if heavy else 0.07)
		if not spark_pool.is_empty():
			_spawn_sparks(
				Vector3(hit_position.x, hit_position.y, clampf(hit_position.z, -1.0, 0.4)),
				[powerup_materials[POWERUP_SHIELD]],
				10,
				0.85
			)
		return false
	energy = maxf(0.0, energy - damage)
	_play_audio_clip("impact", 0.8 if heavy else 0.97 + rng.randf_range(-0.04, 0.04), 0.9 if heavy else 1.0)
	_break_combo()
	shake_time = SHAKE_DURATION
	shake_power = BOMB_SHAKE_POWER if heavy else 0.26
	hit_flash_alpha = maxf(hit_flash_alpha, 0.28 if heavy else 0.14)
	if not spark_pool.is_empty():
		_spawn_sparks(
			Vector3(hit_position.x, hit_position.y, clampf(hit_position.z, -1.0, 0.4)),
			[spark_materials[2], spark_materials[4]] if not heavy else [spark_materials[1], spark_materials[2], spark_materials[4]],
			12 if not heavy else 16,
			0.95 if not heavy else 1.15
		)
	return true


func _update_hover(delta: float) -> void:
	if not hover_panel.visible:
		return
	_apply_hover_at(delta, get_viewport().get_mouse_position())


func _apply_hover_at(delta: float, mouse_pos: Vector2) -> void:
	var inside := hover_panel.get_global_rect().has_point(mouse_pos)
	if inside and not hover_was_inside and hover_whoosh_cooldown <= 0.0:
		_play_audio_clip("hover", 1.02, 0.72)
		hover_whoosh_cooldown = 0.45
	hover_was_inside = inside
	if inside:
		hover_progress = minf(1.0, hover_progress + delta / maxf(dwell_time, 0.01))
	else:
		hover_progress = maxf(0.0, hover_progress - delta * 2.5)
	var p := hover_progress
	var inner_width := maxf(1.0, hover_panel.size.x - 4.0)
	var inner_height := maxf(1.0, hover_panel.size.y - 4.0)
	hover_fill.size = Vector2(inner_width * p, inner_height)
	var hover_accent := PLAYER_CORAL if state == State.GAME_OVER else RING_EMERALD
	hover_fill.color = Color(hover_accent.r, hover_accent.g, hover_accent.b, 0.14 + 0.36 * p)
	if p >= 1.0:
		hover_progress = 0.0
		_start_run()


func _update_telemetry_download_button(delta: float) -> void:
	if telemetry_download_button == null or not telemetry_download_button.visible:
		return
	if state != State.GAME_OVER:
		return
	var mouse_pos := get_viewport().get_mouse_position()
	var hovered := telemetry_download_button.get_global_rect().has_point(mouse_pos)
	if not hovered:
		telemetry_download_latched = false
		telemetry_download_hold = maxf(0.0, telemetry_download_hold - delta * 2.5)
		if telemetry_download_label != null and telemetry_download_label.text != "DOWNLOAD DATA LOG":
			telemetry_download_label.text = "DOWNLOAD DATA LOG"
	elif not telemetry_download_latched:
		telemetry_download_hold = minf(TELEMETRY_DOWNLOAD_HOVER_TIME, telemetry_download_hold + delta)
		if telemetry_download_hold >= TELEMETRY_DOWNLOAD_HOVER_TIME:
			_trigger_telemetry_download()
	_render_telemetry_download_button()


func _render_telemetry_download_button() -> void:
	if telemetry_download_button == null or telemetry_download_fill == null:
		return
	var panel_width := telemetry_download_button.size.x
	var panel_height := telemetry_download_button.size.y
	if panel_width <= 1.0:
		panel_width = telemetry_download_button.custom_minimum_size.x
	if panel_height <= 1.0:
		panel_height = telemetry_download_button.custom_minimum_size.y
	var ratio := clampf(telemetry_download_hold / TELEMETRY_DOWNLOAD_HOVER_TIME, 0.0, 1.0)
	telemetry_download_fill.size = Vector2(
		maxf(0.0, panel_width - 4.0) * ratio,
		maxf(0.0, panel_height - 4.0)
	)
	telemetry_download_fill.color = Color(RING_CYAN.r, RING_CYAN.g, RING_CYAN.b, 0.16 + 0.4 * ratio)


func _reset_telemetry_download_state() -> void:
	telemetry_download_hold = 0.0
	telemetry_download_latched = false
	if telemetry_download_label != null:
		telemetry_download_label.text = "DOWNLOAD DATA LOG"
	_render_telemetry_download_button()


func _on_telemetry_download_button_gui_input(event: InputEvent) -> void:
	if state != State.GAME_OVER:
		return
	if event is InputEventMouseButton:
		var mouse_event := event as InputEventMouseButton
		if mouse_event.button_index == MOUSE_BUTTON_LEFT and mouse_event.pressed:
			telemetry_download_button.accept_event()
			_trigger_telemetry_download()
	elif event is InputEventScreenTouch:
		var touch_event := event as InputEventScreenTouch
		if touch_event.pressed:
			telemetry_download_button.accept_event()
			_trigger_telemetry_download()


func _trigger_telemetry_download() -> void:
	if state != State.GAME_OVER:
		return
	telemetry_download_hold = 0.0
	telemetry_download_latched = true
	var had_rows := not telemetry_rows.is_empty()
	var exported := _export_telemetry()
	if telemetry_download_label != null:
		if exported:
			telemetry_download_label.text = "DATA LOG EXPORTED"
		elif had_rows:
			telemetry_download_label.text = "DATA LOG EXPORT FAILED"
		else:
			telemetry_download_label.text = "NO DATA LOG RECORDED"
	_render_telemetry_download_button()


func _pause_game() -> void:
	if state != State.PLAYING:
		return
	_set_state(State.PAUSED)


func _resume_game() -> void:
	if state != State.PAUSED:
		return
	_set_state(State.PLAYING)


func _quit_from_pause() -> void:
	if state != State.PAUSED:
		return
	_save_high_score()
	get_tree().quit()


func _update_pause_entry(delta: float) -> bool:
	return _apply_pause_entry_at(delta, get_viewport().get_mouse_position())


func _apply_pause_entry_at(delta: float, mouse_pos: Vector2) -> bool:
	if state != State.PLAYING or pause_entry_panel == null or not pause_entry_panel.visible:
		return false
	var inside := pause_entry_panel.get_global_rect().has_point(mouse_pos)
	if inside:
		pause_entry_hold = minf(PAUSE_ENTRY_HOLD_TIME, pause_entry_hold + delta)
	else:
		pause_entry_hold = maxf(0.0, pause_entry_hold - delta * 2.5)
	_render_pause_entry()
	if pause_entry_hold >= PAUSE_ENTRY_HOLD_TIME:
		_pause_game()
		return true
	return false


func _render_pause_entry() -> void:
	if pause_entry_panel == null:
		return
	var ratio := clampf(pause_entry_hold / PAUSE_ENTRY_HOLD_TIME, 0.0, 1.0)
	var panel_width := pause_entry_panel.size.x
	var panel_height := pause_entry_panel.size.y
	if panel_width <= 1.0:
		panel_width = 120.0
	if panel_height <= 1.0:
		panel_height = 36.0
	var inner_width := maxf(1.0, panel_width - 4.0)
	var inner_height := maxf(1.0, panel_height - 4.0)
	pause_entry_fill.size = Vector2(inner_width * ratio, inner_height)
	pause_entry_fill.color = Color(RING_EMERALD.r, RING_EMERALD.g, RING_EMERALD.b, 0.18 + 0.42 * ratio)


func _update_pause_menu(delta: float) -> void:
	_apply_pause_menu_at(delta, get_viewport().get_mouse_position())


func _apply_pause_menu_at(delta: float, mouse_pos: Vector2) -> void:
	if state != State.PAUSED:
		return
	for entry in pause_buttons:
		var panel: Panel = entry["panel"]
		var hold := float(entry["hold"])
		var hovered := panel.get_global_rect().has_point(mouse_pos)
		if hovered:
			hold = minf(PAUSE_SELECT_TIME, hold + delta)
		else:
			hold = maxf(0.0, hold - delta * 2.5)
		entry["hold"] = hold
		_render_pause_button(entry)
		if hold >= PAUSE_SELECT_TIME:
			entry["hold"] = 0.0
			_render_pause_button(entry)
			var action := String(entry["action"])
			if action == "resume":
				_resume_game()
			elif action == "quit":
				_quit_from_pause()
			return


func _render_pause_button(entry: Dictionary) -> void:
	var panel: Panel = entry["panel"]
	var fill: ColorRect = entry["fill"]
	var color: Color = entry["color"]
	var hold := float(entry["hold"])
	var ratio := clampf(hold / PAUSE_SELECT_TIME, 0.0, 1.0)
	var panel_width := panel.size.x
	var panel_height := panel.size.y
	if panel_width <= 1.0:
		panel_width = panel.custom_minimum_size.x
	if panel_height <= 1.0:
		panel_height = panel.custom_minimum_size.y
	fill.size = Vector2(maxf(0.0, panel_width - 4.0) * ratio, maxf(0.0, panel_height - 4.0))
	fill.color = Color(color.r, color.g, color.b, 0.16 + 0.4 * ratio)


func _reset_pause_menu_state() -> void:
	for entry in pause_buttons:
		entry["hold"] = 0.0
		_render_pause_button(entry)


func _update_flash(delta: float) -> void:
	if hit_flash_alpha > 0.0:
		hit_flash_alpha = maxf(0.0, hit_flash_alpha - delta * 3.2)
	hit_flash.color = Color(PLAYER_CORAL.r, PLAYER_CORAL.g, PLAYER_CORAL.b, hit_flash_alpha)


func _combo_color(value: int) -> Color:
	match value:
		2:
			return RING_EMERALD
		3:
			return BOMB_YELLOW
		4:
			return OBSTACLE_ORANGE
		5:
			return PLAYER_CORAL
		_:
			return RING_CYAN


func _energy_color(value: float) -> Color:
	var low := PLAYER_CORAL
	var mid := BOMB_YELLOW
	var high := RING_EMERALD
	var t := clampf(value / 100.0, 0.0, 1.0)
	if t < 0.5:
		return low.lerp(mid, t / 0.5)
	return mid.lerp(high, (t - 0.5) / 0.5)


func _get_player_rank() -> int:
	var ahead := 0
	for entry in rivals:
		if bool(entry["eliminated"]):
			continue
		if float(entry["progress"]) > player_progress:
			ahead += 1
	return ahead + 1


func _format_rank(rank: int) -> String:
	match rank:
		1:
			return "1st"
		2:
			return "2nd"
		3:
			return "3rd"
		_:
			return "%dth" % rank


func _update_rival_tags() -> void:
	if camera == null or rivals.is_empty():
		return
	var view_size := get_viewport().get_visible_rect().size
	var placed_rects: Array[Rect2] = []
	for entry in rivals:
		var tag: Control = entry["tag"]
		if tag == null:
			continue
		var energy_ratio := clampf(float(entry["energy"]) / RIVAL_MAX_ENERGY, 0.0, 1.0)
		var name_label: Label = entry["tag_name_label"]
		name_label.text = "%s  %d%%" % [String(entry["name"]), int(round(float(entry["energy"])))]
		var bar_bg: ColorRect = entry["energy_bar_bg"]
		var bar_fill: ColorRect = entry["energy_bar_fill"]
		bar_fill.size = Vector2(
			maxf(0.0, (bar_bg.size.x - 2.0) * energy_ratio),
			maxf(0.0, bar_bg.size.y - 2.0)
		)
		bar_fill.color = PLAYER_CORAL.lerp(RING_EMERALD, energy_ratio)
		if bool(entry["eliminated"]) or state != State.PLAYING:
			tag.visible = false
			continue
		var ship_node: Node3D = entry["node"]
		var z := float(entry["z"])
		if not ship_node.visible or z > RIVAL_MAX_VISIBLE_Z or z < RIVAL_MIN_VISIBLE_Z:
			tag.visible = false
			continue
		var rival_pos: Vector2 = entry["pos"]
		var world_pos := Vector3(rival_pos.x, rival_pos.y + 0.95, z)
		if camera.is_position_behind(world_pos):
			tag.visible = false
			continue
		var screen_pos := camera.unproject_position(world_pos)
		if screen_pos.x < -40.0 or screen_pos.x > view_size.x + 40.0 or screen_pos.y < -20.0 or screen_pos.y > view_size.y + 20.0:
			tag.visible = false
			continue
		var tag_size := tag.size
		if tag_size.x <= 0.0 or tag_size.y <= 0.0:
			tag_size = Vector2(140.0, 44.0)
		var tag_rect := Rect2(screen_pos - tag_size * 0.5, tag_size)
		for attempt in range(4):
			var overlaps := false
			for placed in placed_rects:
				if tag_rect.intersects(placed):
					overlaps = true
					break
			if not overlaps:
				break
			tag_rect.position.y -= tag_size.y + 3.0
		placed_rects.append(tag_rect)
		tag.visible = true
		tag.position = tag_rect.position


func _update_hud() -> void:
	score_label.text = "SCORE  %06d" % score
	high_label.text = "HIGH   %06d" % high_score
	var player_rank := _get_player_rank()
	var active_rivals := 0
	for entry in rivals:
		if not bool(entry["eliminated"]):
			active_rivals += 1
	rank_label.text = "RANK  %s / %d" % [_format_rank(player_rank), active_rivals + 1]
	sector_label.text = "SECTOR %02d  RINGS %02d/%d" % [sector, sector_rings, RINGS_PER_SECTOR]
	var pct := clampf(energy / 100.0, 0.0, 1.0)
	var inner_width := maxf(1.0, energy_bar_bg.size.x - 4.0)
	var inner_height := maxf(1.0, energy_bar_bg.size.y - 4.0)
	energy_fill.position = Vector2(2.0, 2.0)
	energy_fill.size = Vector2(inner_width * pct, inner_height)
	var energy_color := _energy_color(energy)
	energy_fill.color = energy_color
	energy_label.text = "ENERGY  %d%%" % int(round(energy))
	energy_label.add_theme_color_override("font_color", energy_color)
	combo_label.text = "COMBO  x%d" % combo
	var combo_color := _combo_color(combo)
	if combo == 1:
		combo_color = Color(0.72, 0.76, 0.82, 0.86)
	combo_label.add_theme_color_override("font_color", combo_color)
	combo_label.add_theme_font_size_override("font_size", 34)
	_update_telemetry_label()
	_update_powerup_hud()
	_update_rival_tags()


func _update_powerup_hud() -> void:
	for entry in powerup_rows:
		var kind: int = entry["kind"]
		var remaining := float(powerup_timers[kind])
		var row: VBoxContainer = entry["row"]
		row.visible = remaining > 0.0
		if not row.visible:
			continue
		var ratio := clampf(remaining / POWERUP_DURATION, 0.0, 1.0)
		var fill: ColorRect = entry["fill"]
		var fill_width: float = entry["fill_width"]
		var fill_height: float = entry["fill_height"]
		fill.size = Vector2(fill_width * ratio, fill_height)
		fill.color = _powerup_color(kind)
		var label: Label = entry["label"]
		label.text = "%s  %.1fs" % [_powerup_name(kind), remaining]


func _update_telemetry_label() -> void:
	if telemetry_label == null:
		return
	telemetry_label.visible = telemetry_ui_revealed
	if telemetry_enabled:
		telemetry_label.text = "DATA LOG: ON  [T]  %d" % telemetry_rows.size()
		telemetry_label.add_theme_color_override("font_color", RING_EMERALD)
	else:
		telemetry_label.text = "DATA LOG: OFF  [T]"
		telemetry_label.add_theme_color_override("font_color", PLAYER_CORAL)


func _get_next_ring_data() -> Dictionary:
	var best_data: Dictionary = {}
	var best_z := -1e20
	for entry in rings:
		if entry["passed"] or entry["frozen"]:
			continue
		var node: Node3D = entry["node"]
		var z: float = node.position.z
		if z <= 0.6 and z > best_z:
			best_z = z
			best_data = entry
	return best_data


func _next_ring_screen_position() -> Vector2:
	var view_size := get_viewport().get_visible_rect().size
	var fallback := view_size * 0.5
	var next_ring := _get_next_ring_data()
	if next_ring.is_empty():
		return fallback
	var best_node: Node3D = next_ring["node"]
	if camera.is_position_behind(best_node.global_position):
		return fallback
	return camera.unproject_position(best_node.global_position)


func _record_telemetry(delta: float) -> void:
	telemetry_sample_accumulator += delta
	if telemetry_sample_accumulator < TELEMETRY_SAMPLE_INTERVAL:
		return
	telemetry_sample_accumulator = fmod(telemetry_sample_accumulator, TELEMETRY_SAMPLE_INTERVAL)
	var cursor := get_viewport().get_mouse_position()
	var target := _next_ring_screen_position()
	var error_px := cursor.distance_to(target)
	telemetry_error_sum += error_px
	telemetry_rows.append("%.3f,%.1f,%.1f,%.1f,%.1f,%.1f" % [
		run_time,
		target.x,
		target.y,
		cursor.x,
		cursor.y,
		error_px
	])


func _build_telemetry_csv() -> String:
	var avg_error_px := 0.0
	if not telemetry_rows.is_empty():
		avg_error_px = telemetry_error_sum / float(telemetry_rows.size())
	var lines := PackedStringArray()
	lines.append("record_type,score,sector,duration_sec,sensitivity,avg_error_px,time_sec,target_x,target_y,cursor_x,cursor_y,error_px")
	lines.append("metadata,%d,%d,%.3f,%.2f,%.1f,,,,,," % [
		score,
		sector,
		run_time,
		flight_sensitivity,
		avg_error_px
	])
	for row in telemetry_rows:
		lines.append("frame,,,,,,%s" % str(row))
	return "\n".join(lines) + "\n"


func _export_telemetry() -> bool:
	if telemetry_rows.is_empty():
		print("GyroPulse data log: no frames recorded.")
		return false
	var csv := _build_telemetry_csv()
	if OS.has_feature("web"):
		if not Engine.has_singleton("JavaScriptBridge"):
			push_warning("GyroPulse data log: JavaScriptBridge unavailable.")
			return false
		var bridge := Engine.get_singleton("JavaScriptBridge")
		bridge.download_buffer(csv.to_utf8_buffer(), "gyro_run_metrics.csv", "text/csv")
		return true
	print(csv)
	var downloads_dir := OS.get_system_dir(OS.SYSTEM_DIR_DOWNLOADS)
	if downloads_dir.is_empty():
		push_warning("GyroPulse data log: Downloads folder unavailable.")
		return false
	var file_path := downloads_dir.path_join("gyro_run_metrics.csv")
	var file := FileAccess.open(file_path, FileAccess.WRITE)
	if file == null:
		push_warning("GyroPulse data log: could not save %s (error %d)." % [file_path, FileAccess.get_open_error()])
		return false
	file.store_string(csv)
	file.close()
	print("GyroPulse data log saved to: %s" % file_path)
	return true


func _load_high_score() -> void:
	var config := ConfigFile.new()
	if config.load(HIGH_SCORE_PATH) == OK:
		high_score = maxi(0, int(config.get_value("scores", "high", 0)))


func _load_settings() -> void:
	var config := ConfigFile.new()
	if config.load(HIGH_SCORE_PATH) != OK:
		return
	var loaded_sensitivity := float(config.get_value("settings", "flight_sensitivity", 1.0))
	var loaded_dwell := float(config.get_value("settings", "dwell_time", HOVER_TIME))
	flight_sensitivity = clampf(
		roundf(loaded_sensitivity / FLIGHT_SENSITIVITY_STEP) * FLIGHT_SENSITIVITY_STEP,
		FLIGHT_SENSITIVITY_MIN,
		FLIGHT_SENSITIVITY_MAX
	)
	dwell_time = clampf(
		roundf(loaded_dwell / DWELL_TIME_STEP) * DWELL_TIME_STEP,
		DWELL_TIME_MIN,
		DWELL_TIME_MAX
	)


func _save_high_score() -> void:
	var config := ConfigFile.new()
	config.set_value("scores", "high", high_score)
	config.set_value("settings", "flight_sensitivity", flight_sensitivity)
	config.set_value("settings", "dwell_time", dwell_time)
	config.save(HIGH_SCORE_PATH)
	settings_dirty = false
	settings_save_timer = 0.0
