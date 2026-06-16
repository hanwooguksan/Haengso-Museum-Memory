extends Node2D

@export var hooty_portrait: Texture2D
@export var bisha_portrait: Texture2D
@export var purified_bisha_portrait: Texture2D

@onready var map_1f: Sprite2D = $Map1F
@onready var map_2f: Sprite2D = $Map2F
@onready var map_stone_room: Sprite2D = $MapStoneRoom
@onready var map_gaya_room: Sprite2D = $MapGayaRoom
@onready var map_rubbing_room: Sprite2D = $MapRubbingRoom
@onready var map_minhwa_room: Sprite2D = $MapMinhwaRoom
@onready var map_dean_office: Sprite2D = $MapDeanOffice
@onready var map_mens_bathroom_1: Sprite2D = $MapMensBathroom1
@onready var map_mens_bathroom_2: Sprite2D = $MapMensBathroom2

@onready var walls_1f: Node2D = $Walls1F
@onready var walls_2f: Node2D = $Walls2F
@onready var walls_stone_room: Node2D = $WallsStoneRoom
@onready var walls_gaya_room: Node2D = $WallsGayaRoom
@onready var walls_rubbing_room: Node2D = $WallsRubbingRoom
@onready var walls_minhwa_room: Node2D = $WallsMinhwaRoom
@onready var walls_dean_office: Node2D = $WallsDeanOffice
@onready var walls_mens_bathroom_1: Node2D = $WallsMensBathroom1
@onready var walls_mens_bathroom_2: Node2D = $WallsMensBathroom2

@onready var portal_stone_in_collision: CollisionShape2D = $Portal_Stone_In/CollisionShape2D
@onready var portal_stone_out_collision: CollisionShape2D = $Portal_Stone_Out/CollisionShape2D
@onready var portal_gaya_in_collision: CollisionShape2D = $Portal_Gaya_In/CollisionShape2D
@onready var portal_gaya_out_collision: CollisionShape2D = $Portal_Gaya_Out/CollisionShape2D
@onready var portal_rubbing_in_collision: CollisionShape2D = $Portal_Rubbing_In/CollisionShape2D
@onready var portal_rubbing_out_collision: CollisionShape2D = $Portal_Rubbing_Out/CollisionShape2D
@onready var portal_minhwa_in_collision: CollisionShape2D = $Portal_Minhwa_In/CollisionShape2D
@onready var portal_minhwa_out_collision: CollisionShape2D = $Portal_Minhwa_Out/CollisionShape2D
@onready var portal_dean_office_in_collision: CollisionShape2D = $Portal_DeanOffice_In/CollisionShape2D
@onready var portal_dean_office_out_collision: CollisionShape2D = $Portal_DeanOffice_Out/CollisionShape2D
@onready var portal_mens_bathroom_1_in_collision: CollisionShape2D = $Portal_MensBathroom1_In/CollisionShape2D
@onready var portal_mens_bathroom_1_out_collision: CollisionShape2D = $Portal_MensBathroom1_Out/CollisionShape2D
@onready var portal_mens_bathroom_2_in_collision: CollisionShape2D = $Portal_MensBathroom2_In/CollisionShape2D
@onready var portal_mens_bathroom_2_out_collision: CollisionShape2D = $Portal_MensBathroom2_Out/CollisionShape2D

@onready var artifact_stone_collision: CollisionShape2D = $Artifact_Stone/CollisionShape2D
@onready var artifact_gaya_collision: CollisionShape2D = $Artifact_Gaya/CollisionShape2D
@onready var artifact_rubbing_collision: CollisionShape2D = $Artifact_Rubbing/CollisionShape2D
@onready var artifact_minhwa_collision: CollisionShape2D = $Artifact_Minhwa/CollisionShape2D
@onready var artifact_final_collision: CollisionShape2D = $Artifact_Final/CollisionShape2D
@onready var exit_door_collision: CollisionShape2D = $ExitDoor/CollisionShape2D

@onready var player: CharacterBody2D = $Player
@onready var camera: Camera2D = $Player/Camera2D
@onready var hooty: Area2D = $Hooty

@onready var corrupted_bisha: Area2D = $CorruptedBisha
@onready var corrupted_bisha_anim: AnimatedSprite2D = $CorruptedBisha/AnimatedSprite2D

@onready var dialogue_box: Panel = $UI/DialogueBox
@onready var name_text: Label = $UI/DialogueBox/NameText
@onready var dialogue_text: Label = $UI/DialogueBox/DialogueText
@onready var portrait_image: TextureRect = $UI/DialogueBox/PortraitImage
@onready var interact_label: Label = $UI/InteractLabel
@onready var objective_label: Label = $UI/ObjectiveLabel
@onready var arrow_stone: Node2D = get_node_or_null("Arrow_Stone")
@onready var arrow_gaya: Node2D = get_node_or_null("Arrow_Gaya")
@onready var arrow_rubbing: Node2D = get_node_or_null("Arrow_Rubbing")
@onready var arrow_minhwa: Node2D = get_node_or_null("Arrow_Minhwa")
@onready var arrow_final: Node2D = get_node_or_null("Arrow_Final")
@onready var arrow_exit: Node2D = get_node_or_null("Arrow_Exit")
@onready var arrow_hooty: Node2D = get_node_or_null("Arrow_Hooty")

@onready var main_menu: Control = $UI/MainMenu
@onready var start_button: TextureButton = $UI/MainMenu/StartButton
@onready var help_button: TextureButton = $UI/MainMenu/HelpButton
@onready var help_text: Label = $UI/MainMenu/HelpText

@onready var intro_overlay: Control = $UI/IntroOverlay
@onready var intro_black: ColorRect = $UI/IntroOverlay/IntroBlack
@onready var intro_text: Label = $UI/IntroOverlay/IntroText

@onready var confirm_box: Panel = $UI/ConfirmBox
@onready var confirm_text: Label = $UI/ConfirmBox/ConfirmText
@onready var confirm_yes: Button = $UI/ConfirmBox/ConfirmYes
@onready var confirm_no: Button = $UI/ConfirmBox/ConfirmNo

@onready var stone_puzzle_box: Panel = $UI/StonePuzzleBox
@onready var stone_puzzle_info: Label = $UI/StonePuzzleBox/StonePuzzleInfo
@onready var stone_gauge_back: ColorRect = $UI/StonePuzzleBox/StoneGaugeBack
@onready var stone_success_zone: ColorRect = $UI/StonePuzzleBox/StoneGaugeBack/StoneSuccessZone
@onready var stone_marker: ColorRect = $UI/StonePuzzleBox/StoneGaugeBack/StoneMarker
@onready var stone_puzzle_result: Label = $UI/StonePuzzleBox/StonePuzzleResult

@onready var gaya_puzzle_box: Panel = $UI/GayaPuzzleBox
@onready var gaya_puzzle_info: Label = $UI/GayaPuzzleBox/GayaPuzzleInfo
@onready var gaya_button_1: Button = $UI/GayaPuzzleBox/GayaButton1
@onready var gaya_button_2: Button = $UI/GayaPuzzleBox/GayaButton2
@onready var gaya_button_3: Button = $UI/GayaPuzzleBox/GayaButton3
@onready var gaya_button_4: Button = $UI/GayaPuzzleBox/GayaButton4
@onready var gaya_puzzle_result: Label = $UI/GayaPuzzleBox/GayaPuzzleResult

@onready var rubbing_puzzle_box: Panel = $UI/RubbingPuzzleBox
@onready var rubbing_puzzle_info: Label = $UI/RubbingPuzzleBox/RubbingPuzzleInfo
@onready var rubbing_pattern_text: Label = $UI/RubbingPuzzleBox/RubbingPatternText
@onready var rubbing_puzzle_result: Label = $UI/RubbingPuzzleBox/RubbingPuzzleResult

@onready var minhwa_puzzle_box: Panel = $UI/MinhwaPuzzleBox
@onready var minhwa_puzzle_info: Label = $UI/MinhwaPuzzleBox/MinhwaPuzzleInfo
@onready var minhwa_button_1: Button = $UI/MinhwaPuzzleBox/MinhwaButton1
@onready var minhwa_button_2: Button = $UI/MinhwaPuzzleBox/MinhwaButton2
@onready var minhwa_button_3: Button = $UI/MinhwaPuzzleBox/MinhwaButton3
@onready var minhwa_button_4: Button = $UI/MinhwaPuzzleBox/MinhwaButton4
@onready var minhwa_puzzle_result: Label = $UI/MinhwaPuzzleBox/MinhwaPuzzleResult

@onready var final_puzzle_box: Panel = $UI/FinalPuzzleBox
@onready var final_puzzle_info: Label = $UI/FinalPuzzleBox/FinalPuzzleInfo
@onready var final_button_1: Button = $UI/FinalPuzzleBox/FinalButton1
@onready var final_button_2: Button = $UI/FinalPuzzleBox/FinalButton2
@onready var final_button_3: Button = $UI/FinalPuzzleBox/FinalButton3
@onready var final_button_4: Button = $UI/FinalPuzzleBox/FinalButton4
@onready var final_puzzle_result: Label = $UI/FinalPuzzleBox/FinalPuzzleResult

var current_area: String = "1f"

var dialogue_open: bool = false
var confirm_open: bool = false
var stone_puzzle_open: bool = false
var gaya_puzzle_open: bool = false
var rubbing_puzzle_open: bool = false
var minhwa_puzzle_open: bool = false
var final_puzzle_open: bool = false

var can_interact: bool = false
var current_interaction: String = ""

var confirm_target: String = ""
var confirm_choice_index: int = 0

var dialogue_lines: Array = []
var dialogue_index: int = 0

var intro_playing: bool = true
var hooty_intro_done: bool = false

var stone_memory_restored: bool = false
var gaya_memory_restored: bool = false
var rubbing_memory_restored: bool = false
var minhwa_memory_restored: bool = false
var final_memory_restored: bool = false
var bisha_purified: bool = false
var ending_started: bool = false
var ending_finished: bool = false
var menu_open: bool = true

var pending_stone_puzzle_start: bool = false
var pending_gaya_puzzle_start: bool = false
var pending_rubbing_puzzle_start: bool = false
var pending_minhwa_puzzle_start: bool = false
var pending_final_puzzle_start: bool = false
var final_purification_event_playing: bool = false

var bisha_mid_event_ready: bool = false
var bisha_mid_event_done: bool = false
var bisha_mid_event_playing: bool = false
var bisha_visible: bool = false

var stone_success_count: int = 0
var stone_marker_direction: int = 1
var stone_marker_speed: float = 420.0

var gaya_correct_order: Array = [1, 3, 2, 4]
var gaya_current_order: Array = []
var gaya_selected_index: int = 0

var rubbing_correct_order: Array = ["up", "right", "down", "left"]
var rubbing_current_order: Array = []
var rubbing_can_input: bool = false

var minhwa_correct_order: Array = [2, 1, 4, 3]
var minhwa_current_order: Array = []
var minhwa_selected_index: int = 0

var final_correct_order: Array = [1, 2, 3, 4]
var final_current_order: Array = []
var final_selected_index: int = 0

var player_start_1f := Vector2(-557, 143)
var player_stair_1f := Vector2(8, -255)
var player_stair_2f := Vector2(46, -460)

var player_stone_room_start := Vector2(0, 250)
var player_gaya_room_start := Vector2(0, 250)
var player_rubbing_room_start := Vector2(0, 250)
var player_minhwa_room_start := Vector2(0, 250)
var player_dean_office_start := Vector2(0, 250)
var player_mens_bathroom_1_start := Vector2(0, 250)
var player_mens_bathroom_2_start := Vector2(0, 250)

var player_return_from_stone := Vector2(-557, 143)
var player_return_from_gaya := Vector2(46, -460)
var player_return_from_rubbing := Vector2(46, -460)
var player_return_from_minhwa := Vector2(46, -460)
var player_return_from_dean_office := Vector2(-557, 143)
var player_return_from_mens_bathroom_1 := Vector2(-557, 143)
var player_return_from_mens_bathroom_2 := Vector2(46, -460)


func _ready():
	go_to_1f_start()
	hide_dialogue()
	hide_confirm()
	hide_stone_puzzle()
	hide_gaya_puzzle()
	hide_rubbing_puzzle()
	hide_minhwa_puzzle()
	hide_final_puzzle()

	corrupted_bisha.visible = false
	corrupted_bisha_anim.play("idle")

	# 일러스트 기본 설정 - 오른쪽에 크게 표시
	portrait_image.visible = false
	portrait_image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	portrait_image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	portrait_image.position = Vector2(560, -700)
	portrait_image.size = Vector2(950, 1250)
	portrait_image.z_index = 100

	interact_label.visible = false
	interact_label.text = "[E] 조사하기"

	objective_label.visible = false
	objective_label.text = ""

	intro_overlay.visible = false
	intro_black.color = Color(0, 0, 0, 1)
	intro_text.text = ""
	intro_text.modulate.a = 1.0

	main_menu.visible = true
	help_text.visible = false

	# TextureButton은 시그널이 끊기기 쉬워서 코드에서 직접 연결
	if not start_button.pressed.is_connected(_on_start_button_pressed):
		start_button.pressed.connect(_on_start_button_pressed)

	if not help_button.pressed.is_connected(_on_help_button_pressed):
		help_button.pressed.connect(_on_help_button_pressed)

	start_button.mouse_filter = Control.MOUSE_FILTER_STOP
	help_button.mouse_filter = Control.MOUSE_FILTER_STOP

	# 메인 화면에서는 게임 캐릭터를 숨김
	player.visible = false
	hooty.visible = false
	corrupted_bisha.visible = false

	objective_label.visible = false
	hide_all_guide_arrows()
	menu_open = true
	intro_playing = true
	player.can_move = false


func _process(delta):
	if ending_finished:
		if Input.is_action_just_pressed("ui_accept") or Input.is_action_just_pressed("interact"):
			get_tree().reload_current_scene()
		return

	if menu_open:
		if Input.is_action_just_pressed("ui_accept"):
			start_game_from_menu()
		return

	if intro_playing:
		return

	if stone_puzzle_open:
		update_stone_puzzle(delta)
		if Input.is_action_just_pressed("ui_accept"):
			check_stone_puzzle_timing()
		return

	if gaya_puzzle_open:
		handle_gaya_puzzle_input()
		return

	if rubbing_puzzle_open:
		handle_rubbing_puzzle_input()
		return

	if minhwa_puzzle_open:
		handle_minhwa_puzzle_input()
		return

	if final_puzzle_open:
		handle_final_puzzle_input()
		return

	if confirm_open:
		handle_confirm_input()
		return

	if Input.is_action_just_pressed("interact"):
		if dialogue_open:
			next_dialogue()
			return

		if can_interact:
			handle_interaction()


func get_restored_memory_count() -> int:
	var count := 0

	if stone_memory_restored:
		count += 1
	if gaya_memory_restored:
		count += 1
	if rubbing_memory_restored:
		count += 1
	if minhwa_memory_restored:
		count += 1

	return count


func update_story_progress_after_memory():
	if stone_memory_restored and not gaya_memory_restored:
		show_objective("목표: 가야 전시관으로 가서 두 번째 기억을 되찾자")
		return

	if gaya_memory_restored and not bisha_mid_event_done:
		bisha_mid_event_ready = true
		show_objective("목표: 로비의 후투티에게 돌아가자")
		return

	if bisha_mid_event_done and not rubbing_memory_restored:
		show_objective("목표: 탁본 전시관으로 가서 세 번째 기억을 되찾자")
		return

	if rubbing_memory_restored and not minhwa_memory_restored:
		show_objective("목표: 민화 전시관으로 가서 마지막 기억을 되찾자")
		return

	if minhwa_memory_restored:
		show_objective("목표: 모든 유물 기억 회복 완료! 로비의 빗살무늬 유물로 가자")

func should_block_memory_puzzle_before_bisha_event() -> bool:
	return get_restored_memory_count() >= 2 and not bisha_mid_event_done


func show_bisha_event_block_dialogue():
	start_dialogue([
		{"speaker": "후투티", "text": "잠깐, 지금은 다른 기억을 건드리면 위험해."},
		{"speaker": "후투티", "text": "두 개의 기억이 모인 순간부터 비사의 기운이 강해졌어."},
		{"speaker": "후투티", "text": "먼저 로비로 돌아가서 나와 이야기하자."}
	])


func show_locked_room_dialogue(room_name: String):
	if room_name == "gaya":
		start_dialogue([
			{"speaker": "후투티", "text": "아직 가야 전시관의 기억은 반응하지 않아."},
			{"speaker": "후투티", "text": "먼저 석기 전시관의 기억을 되찾아야 다음 기억의 길이 열릴 거야."}
		])
	elif room_name == "rubbing":
		if not gaya_memory_restored:
			start_dialogue([
				{"speaker": "후투티", "text": "탁본 전시관의 문양은 아직 흐릿해."},
				{"speaker": "후투티", "text": "석기와 가야의 기억을 먼저 되찾아야 해."}
			])
		elif not bisha_mid_event_done:
			start_dialogue([
				{"speaker": "후투티", "text": "지금은 탁본 전시관으로 가면 안 돼."},
				{"speaker": "후투티", "text": "두 개의 기억이 모이면서 비사의 기운이 강해졌어."},
				{"speaker": "후투티", "text": "먼저 로비로 내려가서 나와 이야기하자."}
			])
	elif room_name == "minhwa":
		start_dialogue([
			{"speaker": "후투티", "text": "민화의 기억은 아직 잠들어 있어."},
			{"speaker": "후투티", "text": "먼저 탁본 자료의 문양을 되살려야 민화의 길이 열릴 거야."}
		])


func start_bisha_mid_event():
	bisha_mid_event_ready = false
	bisha_mid_event_done = true
	bisha_mid_event_playing = true
	bisha_visible = true

	clear_interaction()
	update_characters_for_area()

	player.can_move = false

	start_dialogue([
		{"speaker": "후투티", "text": "잠깐... 이 기운은..."},
		{"speaker": "타락한 비사", "text": "기억을 되돌리지 마라."},
		{"speaker": "타락한 비사", "text": "흩어진 기억은 다시 잠들어야 한다."},
		{"speaker": "후투티", "text": "비사... 역시 네가 유물들의 기억을 흐트러뜨리고 있었구나."},
		{"speaker": "타락한 비사", "text": "나는 박물관을 지키고 있을 뿐이다."},
		{"speaker": "타락한 비사", "text": "사람들이 잊은 기억이라면, 사라지는 편이 낫다."},
		{"speaker": "후투티", "text": "아니야. 기억은 사라지는 게 아니라 이어져야 해."},
		{"speaker": "타락한 비사", "text": "그 믿음이 어디까지 가는지 지켜보겠다."}
	])


func finish_bisha_mid_event():
	bisha_mid_event_playing = false
	bisha_visible = false

	update_characters_for_area()
	show_objective("목표: 남은 유물 기억을 되찾아 비사를 정화하자")

	if not intro_playing:
		player.can_move = true


func get_hooty_dialogue() -> Array:
	if not stone_memory_restored:
		return [
			{"speaker": "후투티", "text": "가장 먼저 석기 전시관의 기억을 되찾아야 해."},
			{"speaker": "후투티", "text": "가장 오래된 기억이 깨어나야 다음 기억의 길이 열릴 거야."}
		]

	if stone_memory_restored and not gaya_memory_restored:
		return [
			{"speaker": "후투티", "text": "석기의 기억이 돌아왔어."},
			{"speaker": "후투티", "text": "이제 가야 전시관의 문이 반응할 거야. 가야 토기의 기억을 찾아보자."}
		]

	if gaya_memory_restored and not bisha_mid_event_done:
		return [
			{"speaker": "후투티", "text": "두 개의 기억이 모였어."},
			{"speaker": "후투티", "text": "그런데... 강한 기운이 로비 쪽에서 느껴져."}
		]

	if bisha_mid_event_done and not rubbing_memory_restored:
		return [
			{"speaker": "후투티", "text": "방금 나타난 건 비사야."},
			{"speaker": "후투티", "text": "아직 늦지 않았어. 이제 탁본 전시관으로 가자."},
			{"speaker": "후투티", "text": "탁본의 문양을 되살리면 남은 기억의 흐름도 이어질 거야."}
		]

	if rubbing_memory_restored and not minhwa_memory_restored:
		return [
			{"speaker": "후투티", "text": "탁본 자료의 기억이 되살아났어."},
			{"speaker": "후투티", "text": "이제 마지막으로 민화의 기억을 되찾자."}
		]

	return [
		{"speaker": "후투티", "text": "드디어 네 가지 기억을 모두 모았구나!"},
		{"speaker": "후투티", "text": "이제 빗살무늬 유물에 기억을 되돌리면 박물관은 원래대로 돌아올 거야."},
		{"speaker": "후투티", "text": "하지만 조심해. 타락한 비사가 마지막으로 우리를 막으려 할 거야."}
	]

func handle_confirm_input():
	if Input.is_action_just_pressed("ui_left") or Input.is_action_just_pressed("ui_right"):
		confirm_choice_index = 1 - confirm_choice_index
		update_confirm_buttons()

	if Input.is_action_just_pressed("ui_accept"):
		if confirm_choice_index == 0:
			confirm_accept()
		else:
			hide_confirm()

	if Input.is_action_just_pressed("ui_cancel"):
		hide_confirm()


func start_game_from_menu():
	menu_open = false
	main_menu.visible = false

	# 게임 시작 후 캐릭터 다시 표시
	player.visible = true
	update_characters_for_area()
	update_guide_arrows()

	intro_overlay.visible = true
	intro_black.color = Color(0, 0, 0, 1)
	intro_text.text = ""
	intro_text.modulate.a = 1.0

	player.can_move = false
	intro_playing = true
	start_intro()


func toggle_help_text():
	help_text.visible = not help_text.visible

	if help_text.visible:
		help_text.text = "방향키로 이동하고, E키로 조사/대화합니다.\n퍼즐은 Space 또는 Enter로 선택합니다.\n\n기억은 순서대로 되찾아야 합니다.\n석기 → 가야 → 후투티와 대화 → 탁본 → 민화 → 빗살무늬 유물"


func start_intro():
	var intro_message := "날이 따뜻한 오늘,\n과제를 위해 나는 행소박물관에 들어왔다.\n\n\"아... 날이 따뜻해서 그런가?\n왜 이렇게 잠이... 오는... 거...ㅈ...\""

	await type_intro_text(intro_message)
	await get_tree().create_timer(1.0).timeout

	intro_text.text = "..."
	await get_tree().create_timer(1.0).timeout

	await fade_out_intro()

	intro_overlay.visible = false
	intro_playing = false
	player.can_move = true


func type_intro_text(message: String):
	intro_text.text = ""

	for i in range(message.length()):
		intro_text.text += message[i]
		await get_tree().create_timer(0.045).timeout


func fade_out_intro():
	var tween = create_tween()
	tween.tween_property(intro_black, "color:a", 0.0, 1.5)
	tween.parallel().tween_property(intro_text, "modulate:a", 0.0, 1.0)
	await tween.finished


func hide_all_maps():
	map_1f.visible = false
	map_2f.visible = false
	map_stone_room.visible = false
	map_gaya_room.visible = false
	map_rubbing_room.visible = false
	map_minhwa_room.visible = false
	map_dean_office.visible = false
	map_mens_bathroom_1.visible = false
	map_mens_bathroom_2.visible = false


func hide_all_walls():
	walls_1f.visible = false
	walls_2f.visible = false
	walls_stone_room.visible = false
	walls_gaya_room.visible = false
	walls_rubbing_room.visible = false
	walls_minhwa_room.visible = false
	walls_dean_office.visible = false
	walls_mens_bathroom_1.visible = false
	walls_mens_bathroom_2.visible = false

	set_collision_enabled(walls_1f, false)
	set_collision_enabled(walls_2f, false)
	set_collision_enabled(walls_stone_room, false)
	set_collision_enabled(walls_gaya_room, false)
	set_collision_enabled(walls_rubbing_room, false)
	set_collision_enabled(walls_minhwa_room, false)
	set_collision_enabled(walls_dean_office, false)
	set_collision_enabled(walls_mens_bathroom_1, false)
	set_collision_enabled(walls_mens_bathroom_2, false)


func update_portals_for_area():
	portal_stone_in_collision.set_deferred("disabled", current_area != "1f")
	portal_stone_out_collision.set_deferred("disabled", current_area != "stone_room")

	portal_dean_office_in_collision.set_deferred("disabled", current_area != "1f")
	portal_dean_office_out_collision.set_deferred("disabled", current_area != "dean_office")

	portal_mens_bathroom_1_in_collision.set_deferred("disabled", current_area != "1f")
	portal_mens_bathroom_1_out_collision.set_deferred("disabled", current_area != "mens_bathroom_1")

	portal_gaya_in_collision.set_deferred("disabled", current_area != "2f")
	portal_gaya_out_collision.set_deferred("disabled", current_area != "gaya_room")

	portal_rubbing_in_collision.set_deferred("disabled", current_area != "2f")
	portal_rubbing_out_collision.set_deferred("disabled", current_area != "rubbing_room")

	portal_minhwa_in_collision.set_deferred("disabled", current_area != "2f")
	portal_minhwa_out_collision.set_deferred("disabled", current_area != "minhwa_room")

	portal_mens_bathroom_2_in_collision.set_deferred("disabled", current_area != "2f")
	portal_mens_bathroom_2_out_collision.set_deferred("disabled", current_area != "mens_bathroom_2")

	artifact_stone_collision.set_deferred("disabled", current_area != "stone_room")
	artifact_gaya_collision.set_deferred("disabled", current_area != "gaya_room")
	artifact_rubbing_collision.set_deferred("disabled", current_area != "rubbing_room")
	artifact_minhwa_collision.set_deferred("disabled", current_area != "minhwa_room")
	artifact_final_collision.set_deferred("disabled", current_area != "1f")
	exit_door_collision.set_deferred("disabled", current_area != "1f")


func update_characters_for_area():
	hooty.visible = current_area == "1f"
	corrupted_bisha.visible = current_area == "1f" and bisha_visible


func clear_interaction():
	can_interact = false
	current_interaction = ""
	interact_label.visible = false


func go_to_1f_start():
	current_area = "1f"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_1f.visible = true
	walls_1f.visible = true
	set_collision_enabled(walls_1f, true)

	player.global_position = player_start_1f
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_1f_from_stair():
	current_area = "1f"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_1f.visible = true
	walls_1f.visible = true
	set_collision_enabled(walls_1f, true)

	player.global_position = player_stair_1f
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_2f():
	current_area = "2f"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_2f.visible = true
	walls_2f.visible = true
	set_collision_enabled(walls_2f, true)

	player.global_position = player_stair_2f
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_stone_room():
	current_area = "stone_room"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_stone_room.visible = true
	walls_stone_room.visible = true
	set_collision_enabled(walls_stone_room, true)

	player.global_position = player_stone_room_start
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_gaya_room():
	current_area = "gaya_room"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_gaya_room.visible = true
	walls_gaya_room.visible = true
	set_collision_enabled(walls_gaya_room, true)

	player.global_position = player_gaya_room_start
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_rubbing_room():
	current_area = "rubbing_room"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_rubbing_room.visible = true
	walls_rubbing_room.visible = true
	set_collision_enabled(walls_rubbing_room, true)

	player.global_position = player_rubbing_room_start
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_minhwa_room():
	current_area = "minhwa_room"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_minhwa_room.visible = true
	walls_minhwa_room.visible = true
	set_collision_enabled(walls_minhwa_room, true)

	player.global_position = player_minhwa_room_start
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_dean_office():
	current_area = "dean_office"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_dean_office.visible = true
	walls_dean_office.visible = true
	set_collision_enabled(walls_dean_office, true)

	player.global_position = player_dean_office_start
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_mens_bathroom_1():
	current_area = "mens_bathroom_1"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_mens_bathroom_1.visible = true
	walls_mens_bathroom_1.visible = true
	set_collision_enabled(walls_mens_bathroom_1, true)

	player.global_position = player_mens_bathroom_1_start
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_mens_bathroom_2():
	current_area = "mens_bathroom_2"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_mens_bathroom_2.visible = true
	walls_mens_bathroom_2.visible = true
	set_collision_enabled(walls_mens_bathroom_2, true)

	player.global_position = player_mens_bathroom_2_start
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_1f_from_stone_room():
	current_area = "1f"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_1f.visible = true
	walls_1f.visible = true
	set_collision_enabled(walls_1f, true)

	player.global_position = player_return_from_stone
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_1f_from_dean_office():
	current_area = "1f"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_1f.visible = true
	walls_1f.visible = true
	set_collision_enabled(walls_1f, true)

	player.global_position = player_return_from_dean_office
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_1f_from_mens_bathroom_1():
	current_area = "1f"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_1f.visible = true
	walls_1f.visible = true
	set_collision_enabled(walls_1f, true)

	player.global_position = player_return_from_mens_bathroom_1
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_2f_from_gaya_room():
	current_area = "2f"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_2f.visible = true
	walls_2f.visible = true
	set_collision_enabled(walls_2f, true)

	player.global_position = player_return_from_gaya
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_2f_from_rubbing_room():
	current_area = "2f"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_2f.visible = true
	walls_2f.visible = true
	set_collision_enabled(walls_2f, true)

	player.global_position = player_return_from_rubbing
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_2f_from_minhwa_room():
	current_area = "2f"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_2f.visible = true
	walls_2f.visible = true
	set_collision_enabled(walls_2f, true)

	player.global_position = player_return_from_minhwa
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func go_to_2f_from_mens_bathroom_2():
	current_area = "2f"
	hide_all_maps()
	hide_all_walls()
	clear_interaction()

	map_2f.visible = true
	walls_2f.visible = true
	set_collision_enabled(walls_2f, true)

	player.global_position = player_return_from_mens_bathroom_2
	set_camera_limit()
	update_portals_for_area()
	update_characters_for_area()
	update_guide_arrows()


func set_collision_enabled(root: Node, enabled: bool):
	for child in root.get_children():
		if child is CollisionShape2D:
			child.set_deferred("disabled", not enabled)

		if child.get_child_count() > 0:
			set_collision_enabled(child, enabled)


func set_camera_limit():
	camera.limit_left = -950
	camera.limit_top = -720
	camera.limit_right = 950
	camera.limit_bottom = 720


func set_arrow_visible(arrow_node: Node2D, value: bool):
	if arrow_node != null:
		arrow_node.visible = value


func hide_all_guide_arrows():
	set_arrow_visible(arrow_stone, false)
	set_arrow_visible(arrow_gaya, false)
	set_arrow_visible(arrow_rubbing, false)
	set_arrow_visible(arrow_minhwa, false)
	set_arrow_visible(arrow_final, false)
	set_arrow_visible(arrow_exit, false)
	set_arrow_visible(arrow_hooty, false)


func update_guide_arrows():
	if not is_inside_tree():
		return

	hide_all_guide_arrows()

	if menu_open or intro_playing or ending_started:
		return

	# 최종 정화 후에는 출입문 안내
	if final_memory_restored and bisha_purified:
		if current_area == "1f":
			set_arrow_visible(arrow_exit, true)
		return

	# 네 기억을 모두 모은 뒤에는 빗살무늬 유물 안내
	if minhwa_memory_restored:
		if current_area == "1f":
			set_arrow_visible(arrow_final, true)
		return

	# 탁본을 깬 뒤에는 민화 전시관 안내
	if rubbing_memory_restored:
		if current_area == "2f":
			set_arrow_visible(arrow_minhwa, true)
		return

	# 비사 중간 이벤트 후에는 탁본 전시관 안내
	if bisha_mid_event_done:
		if current_area == "2f":
			set_arrow_visible(arrow_rubbing, true)
		return

	# 가야를 깬 뒤에는 후투티에게 돌아가야 함
	if gaya_memory_restored and not bisha_mid_event_done:
		if current_area == "1f":
			if arrow_hooty != null:
				set_arrow_visible(arrow_hooty, true)
			else:
				set_arrow_visible(arrow_final, true)
		return

	# 석기를 깬 뒤에는 가야 전시관 안내
	if stone_memory_restored:
		if current_area == "2f":
			set_arrow_visible(arrow_gaya, true)
		return

	# 처음에는 석기 전시관 안내
	if current_area == "1f":
		set_arrow_visible(arrow_stone, true)


func start_dialogue(lines: Array):
	dialogue_lines = lines
	dialogue_index = 0
	dialogue_open = true
	dialogue_box.visible = true
	interact_label.visible = false
	show_current_dialogue_line()


func show_current_dialogue_line():
	if dialogue_index >= dialogue_lines.size():
		hide_dialogue()
		return

	var line = dialogue_lines[dialogue_index]
	var speaker_name: String = line["speaker"]

	name_text.text = "<" + speaker_name + ">"
	dialogue_text.text = line["text"]

	update_portrait(speaker_name)


func update_portrait(speaker_name: String):
	portrait_image.visible = true
	portrait_image.z_index = 100
	portrait_image.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_COVERED
	portrait_image.expand_mode = TextureRect.EXPAND_IGNORE_SIZE

	if speaker_name == "후투티":
		portrait_image.texture = hooty_portrait
		portrait_image.position = Vector2(560, -700)
		portrait_image.size = Vector2(950, 1250)

	elif speaker_name == "타락한 비사":
		portrait_image.texture = bisha_portrait
		portrait_image.position = Vector2(360, -930)
		portrait_image.size = Vector2(1350, 1650)

	elif speaker_name == "비사" or speaker_name == "정화된 비사":
		if bisha_purified and purified_bisha_portrait != null:
			portrait_image.texture = purified_bisha_portrait
		else:
			portrait_image.texture = bisha_portrait
		portrait_image.position = Vector2(360, -930)
		portrait_image.size = Vector2(1350, 1650)

	else:
		portrait_image.texture = null
		portrait_image.visible = false


func next_dialogue():
	dialogue_index += 1

	if dialogue_index >= dialogue_lines.size():
		if current_interaction == "hooty" and not hooty_intro_done:
			hooty_intro_done = true
			show_objective("목표: 네 개의 유물 기억을 되찾자")

		hide_dialogue()

		if bisha_mid_event_playing:
			finish_bisha_mid_event()
			return

		if final_purification_event_playing:
			finish_final_purification_event()
			return

		if pending_stone_puzzle_start:
			pending_stone_puzzle_start = false
			start_stone_puzzle()

		if pending_gaya_puzzle_start:
			pending_gaya_puzzle_start = false
			start_gaya_puzzle()

		if pending_rubbing_puzzle_start:
			pending_rubbing_puzzle_start = false
			start_rubbing_puzzle()

		if pending_minhwa_puzzle_start:
			pending_minhwa_puzzle_start = false
			start_minhwa_puzzle()

		if pending_final_puzzle_start:
			pending_final_puzzle_start = false
			start_final_puzzle()
	else:
		show_current_dialogue_line()


func hide_dialogue():
	dialogue_open = false
	dialogue_box.visible = false
	portrait_image.visible = false
	dialogue_lines = []
	dialogue_index = 0

	if can_interact and not intro_playing and not confirm_open and not stone_puzzle_open and not gaya_puzzle_open and not rubbing_puzzle_open and not minhwa_puzzle_open and not final_puzzle_open and not bisha_mid_event_playing and not final_purification_event_playing:
		interact_label.visible = true


func show_objective(text: String):
	objective_label.visible = true
	objective_label.text = text
	update_guide_arrows()


func show_confirm(text: String, target: String):
	confirm_open = true
	confirm_target = target
	confirm_choice_index = 0

	confirm_box.visible = true
	confirm_text.text = text

	interact_label.visible = false
	player.can_move = false
	update_confirm_buttons()


func update_confirm_buttons():
	if confirm_choice_index == 0:
		confirm_yes.text = "> 확인 <"
		confirm_no.text = "취소"
	else:
		confirm_yes.text = "확인"
		confirm_no.text = "> 취소 <"


func hide_confirm():
	confirm_open = false
	confirm_target = ""

	confirm_box.visible = false
	confirm_yes.text = "확인"
	confirm_no.text = "취소"

	if not intro_playing:
		player.can_move = true

	if can_interact and not dialogue_open and not intro_playing and not stone_puzzle_open and not gaya_puzzle_open and not rubbing_puzzle_open and not minhwa_puzzle_open and not final_puzzle_open:
		interact_label.visible = true


func confirm_accept():
	if confirm_target == "stone_room":
		hide_confirm()
		go_to_stone_room()
	elif confirm_target == "exit_stone_room":
		hide_confirm()
		go_to_1f_from_stone_room()
	elif confirm_target == "gaya_room":
		hide_confirm()
		go_to_gaya_room()
	elif confirm_target == "exit_gaya_room":
		hide_confirm()
		go_to_2f_from_gaya_room()
	elif confirm_target == "rubbing_room":
		hide_confirm()
		go_to_rubbing_room()
	elif confirm_target == "exit_rubbing_room":
		hide_confirm()
		go_to_2f_from_rubbing_room()
	elif confirm_target == "minhwa_room":
		hide_confirm()
		go_to_minhwa_room()
	elif confirm_target == "exit_minhwa_room":
		hide_confirm()
		go_to_2f_from_minhwa_room()
	elif confirm_target == "dean_office":
		hide_confirm()
		go_to_dean_office()
	elif confirm_target == "exit_dean_office":
		hide_confirm()
		go_to_1f_from_dean_office()
	elif confirm_target == "mens_bathroom_1":
		hide_confirm()
		go_to_mens_bathroom_1()
	elif confirm_target == "exit_mens_bathroom_1":
		hide_confirm()
		go_to_1f_from_mens_bathroom_1()
	elif confirm_target == "mens_bathroom_2":
		hide_confirm()
		go_to_mens_bathroom_2()
	elif confirm_target == "exit_mens_bathroom_2":
		hide_confirm()
		go_to_2f_from_mens_bathroom_2()


func handle_interaction():
	if current_interaction == "center_artifact":
		start_dialogue([
			{"speaker": "후투티", "text": "이 유물은 박물관의 중심 기억을 붙잡고 있어."},
			{"speaker": "후투티", "text": "다른 유물들의 기억도 확인해 보자."}
		])

	elif current_interaction == "final_artifact":
		if final_memory_restored:
			start_dialogue([
				{"speaker": "후투티", "text": "빗살무늬 유물이 안정되었어."},
				{"speaker": "비사", "text": "박물관의 기억은 다시 제자리로 돌아갔다."},
				{"speaker": "후투티", "text": "이제 출입문으로 나가면 원래 시간으로 돌아갈 수 있어."}
			])
		elif get_restored_memory_count() < 4:
			start_dialogue([
				{"speaker": "후투티", "text": "아직 네 가지 기억이 모두 모이지 않았어."},
				{"speaker": "후투티", "text": "석기, 가야, 탁본, 민화의 기억을 모두 되찾은 뒤 다시 오자."}
			])
		else:
			pending_final_puzzle_start = true
			bisha_visible = true
			update_characters_for_area()
			start_dialogue([
				{"speaker": "후투티", "text": "드디어 네 가지 기억이 모두 모였어."},
				{"speaker": "타락한 비사", "text": "그 기억을 원래 자리로 되돌리려는 것이냐."},
				{"speaker": "타락한 비사", "text": "가장 오래된 것은 차가운 돌의 무게를 품고 있었다."},
				{"speaker": "타락한 비사", "text": "그 다음에는 흙으로 빚어진 그릇의 조각들이 서로를 찾았지."},
				{"speaker": "타락한 비사", "text": "이어 종이 위에 눌러 남긴 문양이 흐릿한 길을 밝혔고..."},
				{"speaker": "타락한 비사", "text": "마지막으로 그림 속 바람과 소망이 박물관의 밤을 흔들었다."},
				{"speaker": "후투티", "text": "방금 비사의 말 속에 순서가 숨어 있어."},
				{"speaker": "후투티", "text": "기억을 되찾은 흐름대로 빗살무늬 유물에 되돌려 놓자."}
			])

	elif current_interaction == "stone_artifact":
		if stone_memory_restored:
			start_dialogue([
				{"speaker": "후투티", "text": "이 석기 유물의 기억은 이미 안정된 것 같아."},
				{"speaker": "후투티", "text": "다른 유물들의 기억도 되찾으러 가자."}
			])
		else:
			if should_block_memory_puzzle_before_bisha_event():
				show_bisha_event_block_dialogue()
				return

			pending_stone_puzzle_start = true
			start_dialogue([
				{"speaker": "후투티", "text": "이 유물은 석기 시대의 기억을 품고 있어."},
				{"speaker": "후투티", "text": "움직이는 표식이 기억 구간에 들어왔을 때 Space 또는 Enter를 눌러."},
				{"speaker": "후투티", "text": "세 번 성공하면 석기 유물의 기억이 되살아날 거야."}
			])

	elif current_interaction == "gaya_artifact":
		if gaya_memory_restored:
			start_dialogue([
				{"speaker": "후투티", "text": "가야 토기의 기억은 이미 안정되었어."},
				{"speaker": "후투티", "text": "남은 유물들의 기억을 계속 되찾자."}
			])
		else:
			if should_block_memory_puzzle_before_bisha_event():
				show_bisha_event_block_dialogue()
				return

			pending_gaya_puzzle_start = true
			start_dialogue([
				{"speaker": "후투티", "text": "이곳에는 가야 토기의 기억이 남아 있어."},
				{"speaker": "후투티", "text": "← / → 로 토기 조각을 고르고 Space 또는 Enter로 선택해."},
				{"speaker": "후투티", "text": "순서를 맞추면 가야 유물의 기억이 되살아날 거야."}
			])

	elif current_interaction == "rubbing_artifact":
		if rubbing_memory_restored:
			start_dialogue([
				{"speaker": "후투티", "text": "탁본 자료의 기억은 이미 안정되었어."},
				{"speaker": "후투티", "text": "남은 기억을 계속 찾아보자."}
			])
		else:
			if should_block_memory_puzzle_before_bisha_event():
				show_bisha_event_block_dialogue()
				return

			pending_rubbing_puzzle_start = true
			start_dialogue([
				{"speaker": "후투티", "text": "이건 탁본 자료야. 유물의 무늬를 종이에 옮겨 남긴 기록이지."},
				{"speaker": "후투티", "text": "잠깐 나타나는 방향 순서를 기억한 뒤, 방향키로 똑같이 입력해."},
				{"speaker": "후투티", "text": "순서를 되찾으면 탁본 자료의 기억도 복구될 거야."}
			])

	elif current_interaction == "minhwa_artifact":
		if minhwa_memory_restored:
			start_dialogue([
				{"speaker": "후투티", "text": "민화의 기억은 이미 되살아났어."},
				{"speaker": "후투티", "text": "이제 마지막 문을 확인하러 가자."}
			])
		else:
			if should_block_memory_puzzle_before_bisha_event():
				show_bisha_event_block_dialogue()
				return

			pending_minhwa_puzzle_start = true
			start_dialogue([
				{"speaker": "후투티", "text": "이 민화에는 박물관 사람들의 바람과 상징이 담겨 있어."},
				{"speaker": "후투티", "text": "← / → 로 민화 조각을 고르고 Space 또는 Enter로 선택해."},
				{"speaker": "후투티", "text": "올바른 순서로 맞추면 마지막 기억이 되살아날 거야."}
			])

	elif current_interaction == "hooty":
		if not hooty_intro_done:
			start_dialogue([
				{"speaker": "후투티", "text": "깨어났구나. 이곳은 네가 알던 낮의 행소박물관이 아니야."},
				{"speaker": "후투티", "text": "나는 이 박물관의 기억을 지키는 가디언, 후투티야."},
				{"speaker": "후투티", "text": "하지만 또 다른 가디언 비사가 타락하면서 유물들의 기억이 흐트러지고 있어."},
				{"speaker": "후투티", "text": "석기, 가야 유물, 탁본 자료, 민화. 네 개의 기억을 순서대로 되찾아야 해."},
				{"speaker": "후투티", "text": "먼저 가장 오래된 석기의 기억부터 깨워야 다음 길이 열릴 거야."}
			])
		elif bisha_mid_event_ready and not bisha_mid_event_done:
			start_bisha_mid_event()
		else:
			start_dialogue(get_hooty_dialogue())

	elif current_interaction == "exit_door":
		if not final_memory_restored:
			start_dialogue([
				{"speaker": "후투티", "text": "아직 출입문은 굳게 닫혀 있어."},
				{"speaker": "후투티", "text": "네 가지 기억을 모두 되찾고, 빗살무늬 유물에 기억을 되돌려야 해."}
			])
		elif not bisha_purified:
			start_dialogue([
				{"speaker": "후투티", "text": "문이 반응하고 있어. 하지만 아직 비사의 타락이 남아 있어."},
				{"speaker": "후투티", "text": "먼저 비사를 정화해야 안전하게 나갈 수 있어."}
			])
		else:
			start_ending_sequence()

	elif current_interaction == "enter_stone_room":
		show_confirm("이곳은 석기 전시관입니다.\n들어가시겠습니까?", "stone_room")
	elif current_interaction == "exit_stone_room":
		show_confirm("전시관 밖으로 나가시겠습니까?", "exit_stone_room")
	elif current_interaction == "enter_gaya_room":
		if not stone_memory_restored:
			show_locked_room_dialogue("gaya")
		else:
			show_confirm("이곳은 가야 전시관입니다.\n들어가시겠습니까?", "gaya_room")
	elif current_interaction == "exit_gaya_room":
		show_confirm("전시관 밖으로 나가시겠습니까?", "exit_gaya_room")
	elif current_interaction == "enter_rubbing_room":
		if not gaya_memory_restored or not bisha_mid_event_done:
			show_locked_room_dialogue("rubbing")
		else:
			show_confirm("이곳은 탁본 전시관입니다.\n들어가시겠습니까?", "rubbing_room")
	elif current_interaction == "exit_rubbing_room":
		show_confirm("전시관 밖으로 나가시겠습니까?", "exit_rubbing_room")
	elif current_interaction == "enter_minhwa_room":
		if not rubbing_memory_restored:
			show_locked_room_dialogue("minhwa")
		else:
			show_confirm("이곳은 민화 전시관입니다.\n들어가시겠습니까?", "minhwa_room")
	elif current_interaction == "exit_minhwa_room":
		show_confirm("전시관 밖으로 나가시겠습니까?", "exit_minhwa_room")
	elif current_interaction == "enter_dean_office":
		show_confirm("이곳은 학장실입니다.\n들어가시겠습니까?", "dean_office")
	elif current_interaction == "exit_dean_office":
		show_confirm("밖으로 나가시겠습니까?", "exit_dean_office")
	elif current_interaction == "enter_mens_bathroom_1":
		show_confirm("이곳은 남자화장실입니다.\n들어가시겠습니까?", "mens_bathroom_1")
	elif current_interaction == "exit_mens_bathroom_1":
		show_confirm("밖으로 나가시겠습니까?", "exit_mens_bathroom_1")
	elif current_interaction == "enter_mens_bathroom_2":
		show_confirm("이곳은 남자화장실입니다.\n들어가시겠습니까?", "mens_bathroom_2")
	elif current_interaction == "exit_mens_bathroom_2":
		show_confirm("밖으로 나가시겠습니까?", "exit_mens_bathroom_2")


func start_stone_puzzle():
	stone_puzzle_open = true
	stone_success_count = 0
	stone_marker_direction = 1
	stone_marker.position.x = 0
	stone_puzzle_box.visible = true
	stone_puzzle_result.text = ""
	stone_puzzle_info.text = "움직이는 표식이 기억 구간에 들어왔을 때 Space 또는 Enter를 누르세요. 성공: 0 / 3"
	interact_label.visible = false
	player.can_move = false


func update_stone_puzzle(delta):
	var max_x = stone_gauge_back.size.x - stone_marker.size.x
	stone_marker.position.x += stone_marker_speed * stone_marker_direction * delta

	if stone_marker.position.x <= 0:
		stone_marker.position.x = 0
		stone_marker_direction = 1

	if stone_marker.position.x >= max_x:
		stone_marker.position.x = max_x
		stone_marker_direction = -1


func check_stone_puzzle_timing():
	var marker_center = stone_marker.position.x + stone_marker.size.x / 2
	var success_start = stone_success_zone.position.x
	var success_end = stone_success_zone.position.x + stone_success_zone.size.x

	if marker_center >= success_start and marker_center <= success_end:
		stone_success_count += 1
		stone_puzzle_result.text = "성공! 돌의 형태가 조금씩 되살아난다."
		stone_puzzle_info.text = "움직이는 표식이 기억 구간에 들어왔을 때 Space 또는 Enter를 누르세요. 성공: " + str(stone_success_count) + " / 3"

		if stone_success_count >= 3:
			complete_stone_puzzle()
	else:
		stone_puzzle_result.text = "실패! 아직 돌의 결이 맞지 않는다."
		stone_success_count = 0
		stone_puzzle_info.text = "실패하면 성공 횟수가 초기화됩니다. 성공: 0 / 3"


func complete_stone_puzzle():
	stone_memory_restored = true
	hide_stone_puzzle()
	update_story_progress_after_memory()
	start_dialogue([
		{"speaker": "후투티", "text": "좋아! 석기 유물의 기억이 되살아났어."},
		{"speaker": "후투티", "text": "첫 번째 기억이 깨어났어. 이제 가야 전시관으로 가자."}
	])


func hide_stone_puzzle():
	stone_puzzle_open = false
	stone_puzzle_box.visible = false

	if not intro_playing and not confirm_open and not gaya_puzzle_open and not rubbing_puzzle_open and not minhwa_puzzle_open and not final_puzzle_open:
		player.can_move = true


func start_gaya_puzzle():
	gaya_puzzle_open = true
	gaya_current_order = []
	gaya_selected_index = 0
	gaya_puzzle_box.visible = true
	gaya_puzzle_result.text = ""
	gaya_puzzle_info.text = "← / → 로 토기 조각을 고르고 Space 또는 Enter로 선택하세요. 선택: 0 / 4"

	gaya_button_1.disabled = false
	gaya_button_2.disabled = false
	gaya_button_3.disabled = false
	gaya_button_4.disabled = false

	gaya_button_1.text = ""
	gaya_button_2.text = ""
	gaya_button_3.text = ""
	gaya_button_4.text = ""

	update_gaya_button_focus()
	interact_label.visible = false
	player.can_move = false


func handle_gaya_puzzle_input():
	if Input.is_action_just_pressed("ui_left"):
		move_gaya_selection(-1)
	if Input.is_action_just_pressed("ui_right"):
		move_gaya_selection(1)
	if Input.is_action_just_pressed("ui_accept"):
		press_gaya_piece(gaya_selected_index + 1)


func move_gaya_selection(direction: int):
	gaya_selected_index += direction
	if gaya_selected_index < 0:
		gaya_selected_index = 3
	if gaya_selected_index > 3:
		gaya_selected_index = 0
	update_gaya_button_focus()


func update_gaya_button_focus():
	gaya_button_1.modulate = Color(1, 1, 1, 1)
	gaya_button_2.modulate = Color(1, 1, 1, 1)
	gaya_button_3.modulate = Color(1, 1, 1, 1)
	gaya_button_4.modulate = Color(1, 1, 1, 1)

	gaya_button_1.text = ""
	gaya_button_2.text = ""
	gaya_button_3.text = ""
	gaya_button_4.text = ""

	if 1 in gaya_current_order:
		gaya_button_1.modulate = Color(0.45, 0.45, 0.45, 0.7)
	if 2 in gaya_current_order:
		gaya_button_2.modulate = Color(0.45, 0.45, 0.45, 0.7)
	if 3 in gaya_current_order:
		gaya_button_3.modulate = Color(0.45, 0.45, 0.45, 0.7)
	if 4 in gaya_current_order:
		gaya_button_4.modulate = Color(0.45, 0.45, 0.45, 0.7)

	var selected_piece = gaya_selected_index + 1
	if not selected_piece in gaya_current_order:
		if gaya_selected_index == 0:
			gaya_button_1.modulate = Color(1.35, 1.25, 0.75, 1)
		elif gaya_selected_index == 1:
			gaya_button_2.modulate = Color(1.35, 1.25, 0.75, 1)
		elif gaya_selected_index == 2:
			gaya_button_3.modulate = Color(1.35, 1.25, 0.75, 1)
		elif gaya_selected_index == 3:
			gaya_button_4.modulate = Color(1.35, 1.25, 0.75, 1)


func press_gaya_piece(piece_number: int):
	if not gaya_puzzle_open:
		return

	if piece_number in gaya_current_order:
		gaya_puzzle_result.text = "이미 선택한 조각이야. 다른 조각을 골라줘."
		return

	gaya_current_order.append(piece_number)

	if piece_number == 1:
		gaya_button_1.disabled = true
	elif piece_number == 2:
		gaya_button_2.disabled = true
	elif piece_number == 3:
		gaya_button_3.disabled = true
	elif piece_number == 4:
		gaya_button_4.disabled = true

	gaya_puzzle_info.text = "← / → 로 토기 조각을 고르고 Space 또는 Enter로 선택하세요. 선택: " + str(gaya_current_order.size()) + " / 4"
	gaya_puzzle_result.text = "선택한 순서: " + order_to_text(gaya_current_order)

	move_to_next_available_gaya_piece()

	if gaya_current_order.size() >= 4:
		check_gaya_puzzle_answer()


func move_to_next_available_gaya_piece():
	for i in range(4):
		var check_index = (gaya_selected_index + i) % 4
		var piece_number = check_index + 1

		if not piece_number in gaya_current_order:
			gaya_selected_index = check_index
			update_gaya_button_focus()
			return

	update_gaya_button_focus()


func order_to_text(order: Array) -> String:
	var result := ""
	for i in range(order.size()):
		result += str(order[i])
		if i < order.size() - 1:
			result += " → "
	return result


func check_gaya_puzzle_answer():
	if gaya_current_order == gaya_correct_order:
		complete_gaya_puzzle()
	else:
		gaya_puzzle_result.text = "순서가 맞지 않아. 토기 조각들이 다시 흐트러졌다."
		await get_tree().create_timer(1.0).timeout
		reset_gaya_puzzle()


func reset_gaya_puzzle():
	gaya_current_order = []
	gaya_selected_index = 0
	gaya_puzzle_info.text = "다시 시도하세요. ← / → 로 고르고 Space 또는 Enter로 선택하세요. 선택: 0 / 4"
	gaya_puzzle_result.text = ""

	gaya_button_1.disabled = false
	gaya_button_2.disabled = false
	gaya_button_3.disabled = false
	gaya_button_4.disabled = false

	update_gaya_button_focus()


func complete_gaya_puzzle():
	gaya_memory_restored = true
	hide_gaya_puzzle()
	update_story_progress_after_memory()
	start_dialogue([
		{"speaker": "후투티", "text": "좋아! 가야 토기의 기억이 원래 순서를 되찾았어."},
		{"speaker": "후투티", "text": "두 번째 기억까지 모였어. 이제 바로 로비로 돌아와. 비사의 기운이 강해지고 있어."}
	])


func hide_gaya_puzzle():
	gaya_puzzle_open = false
	gaya_puzzle_box.visible = false

	gaya_button_1.modulate = Color(1, 1, 1, 1)
	gaya_button_2.modulate = Color(1, 1, 1, 1)
	gaya_button_3.modulate = Color(1, 1, 1, 1)
	gaya_button_4.modulate = Color(1, 1, 1, 1)

	if not intro_playing and not confirm_open and not stone_puzzle_open and not rubbing_puzzle_open and not minhwa_puzzle_open and not final_puzzle_open:
		player.can_move = true


func start_rubbing_puzzle():
	rubbing_puzzle_open = true
	rubbing_can_input = false
	rubbing_current_order = []

	rubbing_puzzle_box.visible = true
	rubbing_puzzle_info.text = "잠시 나타나는 방향 순서를 기억하세요."
	rubbing_pattern_text.text = "↑  →  ↓  ←"
	rubbing_puzzle_result.text = ""

	interact_label.visible = false
	player.can_move = false

	await get_tree().create_timer(1.7).timeout

	if not rubbing_puzzle_open:
		return

	rubbing_can_input = true
	rubbing_pattern_text.text = "?  ?  ?  ?"
	rubbing_puzzle_info.text = "방향키로 같은 순서를 입력하세요. 입력: 0 / 4"


func handle_rubbing_puzzle_input():
	if not rubbing_can_input:
		return

	if Input.is_action_just_pressed("ui_up"):
		press_rubbing_direction("up")
	elif Input.is_action_just_pressed("ui_right"):
		press_rubbing_direction("right")
	elif Input.is_action_just_pressed("ui_down"):
		press_rubbing_direction("down")
	elif Input.is_action_just_pressed("ui_left"):
		press_rubbing_direction("left")


func press_rubbing_direction(direction: String):
	if not rubbing_puzzle_open or not rubbing_can_input:
		return

	rubbing_current_order.append(direction)
	rubbing_pattern_text.text = rubbing_order_to_arrow_text(rubbing_current_order)
	rubbing_puzzle_info.text = "방향키로 같은 순서를 입력하세요. 입력: " + str(rubbing_current_order.size()) + " / 4"

	if rubbing_current_order.size() >= 4:
		check_rubbing_puzzle_answer()


func rubbing_order_to_arrow_text(order: Array) -> String:
	var result := ""

	for i in range(order.size()):
		if order[i] == "up":
			result += "↑"
		elif order[i] == "right":
			result += "→"
		elif order[i] == "down":
			result += "↓"
		elif order[i] == "left":
			result += "←"

		if i < order.size() - 1:
			result += "  "

	return result


func check_rubbing_puzzle_answer():
	rubbing_can_input = false

	if rubbing_current_order == rubbing_correct_order:
		complete_rubbing_puzzle()
	else:
		rubbing_puzzle_result.text = "순서가 맞지 않아. 탁본의 문양이 다시 흐려졌다."
		await get_tree().create_timer(1.0).timeout
		reset_rubbing_puzzle()


func reset_rubbing_puzzle():
	rubbing_current_order = []
	rubbing_can_input = false
	rubbing_puzzle_info.text = "다시 기억하세요."
	rubbing_pattern_text.text = "↑  →  ↓  ←"
	rubbing_puzzle_result.text = ""

	await get_tree().create_timer(1.5).timeout

	if not rubbing_puzzle_open:
		return

	rubbing_can_input = true
	rubbing_pattern_text.text = "?  ?  ?  ?"
	rubbing_puzzle_info.text = "방향키로 같은 순서를 입력하세요. 입력: 0 / 4"


func complete_rubbing_puzzle():
	rubbing_memory_restored = true
	hide_rubbing_puzzle()
	update_story_progress_after_memory()
	start_dialogue([
		{"speaker": "후투티", "text": "좋아! 탁본 자료의 문양 순서가 되살아났어."},
		{"speaker": "후투티", "text": "세 번째 기억이 돌아왔어. 이제 마지막으로 민화의 기억을 되찾자."}
	])


func hide_rubbing_puzzle():
	rubbing_puzzle_open = false
	rubbing_can_input = false
	rubbing_puzzle_box.visible = false
	rubbing_pattern_text.text = ""
	rubbing_puzzle_result.text = ""

	if not intro_playing and not confirm_open and not stone_puzzle_open and not gaya_puzzle_open and not minhwa_puzzle_open and not final_puzzle_open:
		player.can_move = true


func start_minhwa_puzzle():
	minhwa_puzzle_open = true
	minhwa_current_order = []
	minhwa_selected_index = 0

	minhwa_puzzle_box.visible = true
	minhwa_puzzle_result.text = ""
	minhwa_puzzle_info.text = "← / → 로 민화 조각을 고르고 Space 또는 Enter로 선택하세요. 선택: 0 / 4"

	minhwa_button_1.disabled = false
	minhwa_button_2.disabled = false
	minhwa_button_3.disabled = false
	minhwa_button_4.disabled = false

	minhwa_button_1.text = ""
	minhwa_button_2.text = ""
	minhwa_button_3.text = ""
	minhwa_button_4.text = ""

	update_minhwa_button_focus()

	interact_label.visible = false
	player.can_move = false


func handle_minhwa_puzzle_input():
	if Input.is_action_just_pressed("ui_left"):
		move_minhwa_selection(-1)

	if Input.is_action_just_pressed("ui_right"):
		move_minhwa_selection(1)

	if Input.is_action_just_pressed("ui_accept"):
		press_minhwa_piece(minhwa_selected_index + 1)


func move_minhwa_selection(direction: int):
	minhwa_selected_index += direction

	if minhwa_selected_index < 0:
		minhwa_selected_index = 3

	if minhwa_selected_index > 3:
		minhwa_selected_index = 0

	update_minhwa_button_focus()


func update_minhwa_button_focus():
	minhwa_button_1.modulate = Color(1, 1, 1, 1)
	minhwa_button_2.modulate = Color(1, 1, 1, 1)
	minhwa_button_3.modulate = Color(1, 1, 1, 1)
	minhwa_button_4.modulate = Color(1, 1, 1, 1)

	minhwa_button_1.text = ""
	minhwa_button_2.text = ""
	minhwa_button_3.text = ""
	minhwa_button_4.text = ""

	if 1 in minhwa_current_order:
		minhwa_button_1.modulate = Color(0.45, 0.45, 0.45, 0.7)
	if 2 in minhwa_current_order:
		minhwa_button_2.modulate = Color(0.45, 0.45, 0.45, 0.7)
	if 3 in minhwa_current_order:
		minhwa_button_3.modulate = Color(0.45, 0.45, 0.45, 0.7)
	if 4 in minhwa_current_order:
		minhwa_button_4.modulate = Color(0.45, 0.45, 0.45, 0.7)

	var selected_piece = minhwa_selected_index + 1

	if not selected_piece in minhwa_current_order:
		if minhwa_selected_index == 0:
			minhwa_button_1.modulate = Color(1.35, 1.25, 0.75, 1)
		elif minhwa_selected_index == 1:
			minhwa_button_2.modulate = Color(1.35, 1.25, 0.75, 1)
		elif minhwa_selected_index == 2:
			minhwa_button_3.modulate = Color(1.35, 1.25, 0.75, 1)
		elif minhwa_selected_index == 3:
			minhwa_button_4.modulate = Color(1.35, 1.25, 0.75, 1)


func press_minhwa_piece(piece_number: int):
	if not minhwa_puzzle_open:
		return

	if piece_number in minhwa_current_order:
		minhwa_puzzle_result.text = "이미 선택한 조각이야. 다른 조각을 골라줘."
		return

	minhwa_current_order.append(piece_number)

	if piece_number == 1:
		minhwa_button_1.disabled = true
	elif piece_number == 2:
		minhwa_button_2.disabled = true
	elif piece_number == 3:
		minhwa_button_3.disabled = true
	elif piece_number == 4:
		minhwa_button_4.disabled = true

	minhwa_puzzle_info.text = "← / → 로 민화 조각을 고르고 Space 또는 Enter로 선택하세요. 선택: " + str(minhwa_current_order.size()) + " / 4"
	minhwa_puzzle_result.text = "선택한 순서: " + order_to_text(minhwa_current_order)

	move_to_next_available_minhwa_piece()

	if minhwa_current_order.size() >= 4:
		check_minhwa_puzzle_answer()


func move_to_next_available_minhwa_piece():
	for i in range(4):
		var check_index = (minhwa_selected_index + i) % 4
		var piece_number = check_index + 1

		if not piece_number in minhwa_current_order:
			minhwa_selected_index = check_index
			update_minhwa_button_focus()
			return

	update_minhwa_button_focus()


func check_minhwa_puzzle_answer():
	if minhwa_current_order == minhwa_correct_order:
		complete_minhwa_puzzle()
	else:
		minhwa_puzzle_result.text = "순서가 맞지 않아. 민화 조각들이 다시 흩어졌다."
		await get_tree().create_timer(1.0).timeout
		reset_minhwa_puzzle()


func reset_minhwa_puzzle():
	minhwa_current_order = []
	minhwa_selected_index = 0
	minhwa_puzzle_info.text = "다시 시도하세요. ← / → 로 고르고 Space 또는 Enter로 선택하세요. 선택: 0 / 4"
	minhwa_puzzle_result.text = ""

	minhwa_button_1.disabled = false
	minhwa_button_2.disabled = false
	minhwa_button_3.disabled = false
	minhwa_button_4.disabled = false

	update_minhwa_button_focus()


func complete_minhwa_puzzle():
	minhwa_memory_restored = true
	hide_minhwa_puzzle()
	hide_final_puzzle()
	update_story_progress_after_memory()

	start_dialogue([
		{"speaker": "후투티", "text": "좋아! 민화의 기억까지 되살아났어."},
		{"speaker": "후투티", "text": "이제 네 개의 기억이 모두 모였어."},
		{"speaker": "후투티", "text": "마지막 문을 열 준비가 되었어. 로비의 빗살무늬 유물로 가보자."}
	])


func hide_minhwa_puzzle():
	minhwa_puzzle_open = false
	minhwa_puzzle_box.visible = false

	minhwa_button_1.modulate = Color(1, 1, 1, 1)
	minhwa_button_2.modulate = Color(1, 1, 1, 1)
	minhwa_button_3.modulate = Color(1, 1, 1, 1)
	minhwa_button_4.modulate = Color(1, 1, 1, 1)

	if not intro_playing and not confirm_open and not stone_puzzle_open and not gaya_puzzle_open and not rubbing_puzzle_open:
		player.can_move = true


func start_final_puzzle():
	final_puzzle_open = true
	final_current_order = []
	final_selected_index = 0

	final_puzzle_box.visible = true
	final_puzzle_info.text = "기억을 원래 자리로 되돌릴 순서를 선택하세요. 선택: 0 / 4"
	final_puzzle_result.text = ""

	final_button_1.text = "석기 기억"
	final_button_2.text = "가야 기억"
	final_button_3.text = "탁본 기억"
	final_button_4.text = "민화 기억"

	final_button_1.disabled = false
	final_button_2.disabled = false
	final_button_3.disabled = false
	final_button_4.disabled = false

	update_final_button_focus()

	interact_label.visible = false
	player.can_move = false


func handle_final_puzzle_input():
	if Input.is_action_just_pressed("ui_left"):
		move_final_selection(-1)

	if Input.is_action_just_pressed("ui_right"):
		move_final_selection(1)

	if Input.is_action_just_pressed("ui_up"):
		move_final_selection(-2)

	if Input.is_action_just_pressed("ui_down"):
		move_final_selection(2)

	if Input.is_action_just_pressed("ui_accept"):
		press_final_memory(final_selected_index + 1)


func move_final_selection(direction: int):
	final_selected_index += direction

	if final_selected_index < 0:
		final_selected_index = 3

	if final_selected_index > 3:
		final_selected_index = 0

	update_final_button_focus()


func update_final_button_focus():
	final_button_1.modulate = Color(1, 1, 1, 1)
	final_button_2.modulate = Color(1, 1, 1, 1)
	final_button_3.modulate = Color(1, 1, 1, 1)
	final_button_4.modulate = Color(1, 1, 1, 1)

	if 1 in final_current_order:
		final_button_1.modulate = Color(0.45, 0.45, 0.45, 0.7)
	if 2 in final_current_order:
		final_button_2.modulate = Color(0.45, 0.45, 0.45, 0.7)
	if 3 in final_current_order:
		final_button_3.modulate = Color(0.45, 0.45, 0.45, 0.7)
	if 4 in final_current_order:
		final_button_4.modulate = Color(0.45, 0.45, 0.45, 0.7)

	var selected_memory = final_selected_index + 1

	if not selected_memory in final_current_order:
		if final_selected_index == 0:
			final_button_1.modulate = Color(1.35, 1.25, 0.75, 1)
		elif final_selected_index == 1:
			final_button_2.modulate = Color(1.35, 1.25, 0.75, 1)
		elif final_selected_index == 2:
			final_button_3.modulate = Color(1.35, 1.25, 0.75, 1)
		elif final_selected_index == 3:
			final_button_4.modulate = Color(1.35, 1.25, 0.75, 1)


func press_final_memory(memory_number: int):
	if not final_puzzle_open:
		return

	if memory_number in final_current_order:
		final_puzzle_result.text = "이미 되돌린 기억이야. 다른 기억을 선택해."
		return

	final_current_order.append(memory_number)

	if memory_number == 1:
		final_button_1.disabled = true
	elif memory_number == 2:
		final_button_2.disabled = true
	elif memory_number == 3:
		final_button_3.disabled = true
	elif memory_number == 4:
		final_button_4.disabled = true

	final_puzzle_info.text = "기억을 원래 자리로 되돌릴 순서를 선택하세요. 선택: " + str(final_current_order.size()) + " / 4"
	final_puzzle_result.text = "되돌린 순서: " + final_order_to_text(final_current_order)

	move_to_next_available_final_memory()

	if final_current_order.size() >= 4:
		check_final_puzzle_answer()


func move_to_next_available_final_memory():
	for i in range(4):
		var check_index = (final_selected_index + i) % 4
		var memory_number = check_index + 1

		if not memory_number in final_current_order:
			final_selected_index = check_index
			update_final_button_focus()
			return

	update_final_button_focus()


func final_order_to_text(order: Array) -> String:
	var result := ""

	for i in range(order.size()):
		if order[i] == 1:
			result += "석기"
		elif order[i] == 2:
			result += "가야"
		elif order[i] == 3:
			result += "탁본"
		elif order[i] == 4:
			result += "민화"

		if i < order.size() - 1:
			result += " → "

	return result


func check_final_puzzle_answer():
	if final_current_order == final_correct_order:
		complete_final_puzzle()
	else:
		final_puzzle_result.text = "순서가 맞지 않아. 빗살무늬 유물의 빛이 다시 흐려졌다."
		await get_tree().create_timer(1.0).timeout
		reset_final_puzzle()


func reset_final_puzzle():
	final_current_order = []
	final_selected_index = 0

	final_puzzle_info.text = "다시 시도하세요. 석기 → 가야 → 탁본 → 민화 순서로 기억을 되돌리세요. 선택: 0 / 4"
	final_puzzle_result.text = ""

	final_button_1.disabled = false
	final_button_2.disabled = false
	final_button_3.disabled = false
	final_button_4.disabled = false

	update_final_button_focus()


func complete_final_puzzle():
	final_memory_restored = true
	hide_final_puzzle()
	start_final_purification_event()


func hide_final_puzzle():
	final_puzzle_open = false
	final_puzzle_box.visible = false

	if has_node("UI/FinalPuzzleBox/FinalButton1"):
		final_button_1.modulate = Color(1, 1, 1, 1)
		final_button_2.modulate = Color(1, 1, 1, 1)
		final_button_3.modulate = Color(1, 1, 1, 1)
		final_button_4.modulate = Color(1, 1, 1, 1)

	if not intro_playing and not confirm_open and not stone_puzzle_open and not gaya_puzzle_open and not rubbing_puzzle_open and not minhwa_puzzle_open and not final_puzzle_open:
		player.can_move = true


func start_final_purification_event():
	final_purification_event_playing = true
	bisha_visible = true
	update_characters_for_area()

	player.can_move = false
	show_objective("목표: 비사의 타락을 정화하자")

	start_dialogue([
		{"speaker": "타락한 비사", "text": "흐려졌던 기억이... 다시 제자리를 찾고 있다."},
		{"speaker": "후투티", "text": "비사의 타락이 풀리고 있어!"},
		{"speaker": "타락한 비사", "text": "나는 기억을 지킨다고 믿었지만, 사실은 기억을 가두고 있었구나."},
		{"speaker": "후투티", "text": "괜찮아. 이제 다시 함께 박물관의 기억을 지키면 돼."},
		{"speaker": "비사", "text": "고맙다. 네가 박물관의 기억을 다시 이어주었다."},
		{"speaker": "후투티", "text": "이제 문이 열릴 거야. 출입문으로 나가자."}
	])


func finish_final_purification_event():
	final_purification_event_playing = false
	bisha_purified = true
	bisha_visible = false
	update_characters_for_area()
	show_objective("목표: 출입문으로 나가자")
	update_guide_arrows()

	if not intro_playing:
		player.can_move = true


func start_ending_sequence():
	if ending_started:
		return

	ending_started = true
	clear_interaction()
	player.can_move = false
	objective_label.visible = false
	hide_all_guide_arrows()

	intro_overlay.visible = true
	intro_black.color = Color(0, 0, 0, 0)
	intro_text.text = ""
	intro_text.modulate.a = 0.0

	var fade_in = create_tween()
	fade_in.tween_property(intro_black, "color:a", 1.0, 1.2)
	await fade_in.finished

	intro_text.text = "문이 열리는 소리와 함께,\n나는 정신없이 박물관 밖으로 뛰쳐나왔다.\n\n아... 꿈이었나?"
	var text_in = create_tween()
	text_in.tween_property(intro_text, "modulate:a", 1.0, 0.8)
	await text_in.finished

	await get_tree().create_timer(2.6).timeout

	var text_out = create_tween()
	text_out.tween_property(intro_text, "modulate:a", 0.0, 0.8)
	await text_out.finished

	intro_text.text = "무슨 일이었는지 제대로 이해할 틈도 없이,\n나는 집으로 호다닥 돌아갔다.\n\n하지만 이상하게도,\n박물관에서 들었던 목소리만큼은 선명하게 남아 있었다."
	var text_in_2 = create_tween()
	text_in_2.tween_property(intro_text, "modulate:a", 1.0, 0.8)
	await text_in_2.finished

	await get_tree().create_timer(3.0).timeout

	var text_out_2 = create_tween()
	text_out_2.tween_property(intro_text, "modulate:a", 0.0, 0.8)
	await text_out_2.finished

	intro_text.text = "후투티: 고마워. 네 덕분에 박물관의 기억이 다시 이어졌어.\n\n비사: 나 역시 감사를 전한다.\n다시는 기억을 가두지 않겠다.\n\n후투티: 언젠가 다시 행소박물관에 오게 된다면,\n그때는 낮의 우리를 만나게 될 거야."
	var text_in_3 = create_tween()
	text_in_3.tween_property(intro_text, "modulate:a", 1.0, 0.8)
	await text_in_3.finished

	await get_tree().create_timer(4.0).timeout

	var text_out_3 = create_tween()
	text_out_3.tween_property(intro_text, "modulate:a", 0.0, 0.8)
	await text_out_3.finished

	intro_text.text = "THE END\n\nSpace 또는 Enter를 누르면 처음 화면으로 돌아갑니다."
	var end_in = create_tween()
	end_in.tween_property(intro_text, "modulate:a", 1.0, 1.0)
	await end_in.finished

	ending_finished = true


func _on_start_button_pressed():
	start_game_from_menu()


func _on_help_button_pressed():
	toggle_help_text()


func _on_confirm_yes_pressed():
	confirm_accept()


func _on_confirm_no_pressed():
	hide_confirm()


func _on_gaya_button_1_pressed():
	press_gaya_piece(1)


func _on_gaya_button_2_pressed():
	press_gaya_piece(2)


func _on_gaya_button_3_pressed():
	press_gaya_piece(3)


func _on_gaya_button_4_pressed():
	press_gaya_piece(4)


func _on_minhwa_button_1_pressed():
	press_minhwa_piece(1)


func _on_minhwa_button_2_pressed():
	press_minhwa_piece(2)


func _on_minhwa_button_3_pressed():
	press_minhwa_piece(3)


func _on_minhwa_button_4_pressed():
	press_minhwa_piece(4)


func _on_final_button_1_pressed():
	press_final_memory(1)


func _on_final_button_2_pressed():
	press_final_memory(2)


func _on_final_button_3_pressed():
	press_final_memory(3)


func _on_final_button_4_pressed():
	press_final_memory(4)


func _on_stair_to_2f_body_entered(body):
	if body == player and current_area == "1f" and not intro_playing:
		go_to_2f()


func _on_stair_to_1f_body_entered(body):
	if body == player and current_area == "2f" and not intro_playing:
		go_to_1f_from_stair()


func _on_artifact_center_body_entered(body):
	if body == player and current_area == "1f" and not intro_playing:
		can_interact = true
		current_interaction = "center_artifact"
		interact_label.visible = true
		interact_label.text = "[E] 조사하기"


func _on_artifact_center_body_exited(body):
	if body == player and current_interaction == "center_artifact":
		clear_interaction()


func _on_artifact_stone_body_entered(body):
	if body == player and current_area == "stone_room" and not intro_playing:
		can_interact = true
		current_interaction = "stone_artifact"
		interact_label.visible = true
		interact_label.text = "[E] 조사하기"


func _on_artifact_stone_body_exited(body):
	if body == player and current_interaction == "stone_artifact":
		clear_interaction()


func _on_artifact_gaya_body_entered(body):
	if body == player and current_area == "gaya_room" and not intro_playing:
		can_interact = true
		current_interaction = "gaya_artifact"
		interact_label.visible = true
		interact_label.text = "[E] 조사하기"


func _on_artifact_gaya_body_exited(body):
	if body == player and current_interaction == "gaya_artifact":
		clear_interaction()


func _on_artifact_rubbing_body_entered(body):
	if body == player and current_area == "rubbing_room" and not intro_playing:
		can_interact = true
		current_interaction = "rubbing_artifact"
		interact_label.visible = true
		interact_label.text = "[E] 조사하기"


func _on_artifact_rubbing_body_exited(body):
	if body == player and current_interaction == "rubbing_artifact":
		clear_interaction()


func _on_artifact_minhwa_body_entered(body):
	if body == player and current_area == "minhwa_room" and not intro_playing:
		can_interact = true
		current_interaction = "minhwa_artifact"
		interact_label.visible = true
		interact_label.text = "[E] 조사하기"


func _on_artifact_minhwa_body_exited(body):
	if body == player and current_interaction == "minhwa_artifact":
		clear_interaction()


func _on_artifact_final_body_entered(body):
	if body == player and current_area == "1f" and not intro_playing:
		can_interact = true
		current_interaction = "final_artifact"
		interact_label.visible = true
		interact_label.text = "[E] 기억 되돌리기"


func _on_artifact_final_body_exited(body):
	if body == player and current_interaction == "final_artifact":
		clear_interaction()


func _on_hooty_body_entered(body):
	if body == player and current_area == "1f" and not intro_playing:
		can_interact = true
		current_interaction = "hooty"
		interact_label.visible = true
		interact_label.text = "[E] 대화하기"


func _on_hooty_body_exited(body):
	if body == player and current_interaction == "hooty":
		clear_interaction()


func _on_exit_door_body_entered(body):
	if body == player and current_area == "1f" and not intro_playing:
		can_interact = true
		current_interaction = "exit_door"
		interact_label.visible = true
		interact_label.text = "[E] 탈출하기"


func _on_exit_door_body_exited(body):
	if body == player and current_interaction == "exit_door":
		clear_interaction()


func _on_portal_stone_in_body_entered(body):
	if body == player and current_area == "1f" and not intro_playing:
		can_interact = true
		current_interaction = "enter_stone_room"
		interact_label.visible = true
		interact_label.text = "[E] 입장하기"


func _on_portal_stone_in_body_exited(body):
	if body == player and current_interaction == "enter_stone_room":
		clear_interaction()


func _on_portal_stone_out_body_entered(body):
	if body == player and current_area == "stone_room" and not intro_playing:
		can_interact = true
		current_interaction = "exit_stone_room"
		interact_label.visible = true
		interact_label.text = "[E] 나가기"


func _on_portal_stone_out_body_exited(body):
	if body == player and current_interaction == "exit_stone_room":
		clear_interaction()


func _on_portal_gaya_in_body_entered(body):
	if body == player and current_area == "2f" and not intro_playing:
		can_interact = true
		current_interaction = "enter_gaya_room"
		interact_label.visible = true
		interact_label.text = "[E] 입장하기"


func _on_portal_gaya_in_body_exited(body):
	if body == player and current_interaction == "enter_gaya_room":
		clear_interaction()


func _on_portal_gaya_out_body_entered(body):
	if body == player and current_area == "gaya_room" and not intro_playing:
		can_interact = true
		current_interaction = "exit_gaya_room"
		interact_label.visible = true
		interact_label.text = "[E] 나가기"


func _on_portal_gaya_out_body_exited(body):
	if body == player and current_interaction == "exit_gaya_room":
		clear_interaction()


func _on_portal_rubbing_in_body_entered(body):
	if body == player and current_area == "2f" and not intro_playing:
		can_interact = true
		current_interaction = "enter_rubbing_room"
		interact_label.visible = true
		interact_label.text = "[E] 입장하기"


func _on_portal_rubbing_in_body_exited(body):
	if body == player and current_interaction == "enter_rubbing_room":
		clear_interaction()


func _on_portal_rubbing_out_body_entered(body):
	if body == player and current_area == "rubbing_room" and not intro_playing:
		can_interact = true
		current_interaction = "exit_rubbing_room"
		interact_label.visible = true
		interact_label.text = "[E] 나가기"


func _on_portal_rubbing_out_body_exited(body):
	if body == player and current_interaction == "exit_rubbing_room":
		clear_interaction()


func _on_portal_minhwa_in_body_entered(body):
	if body == player and current_area == "2f" and not intro_playing:
		can_interact = true
		current_interaction = "enter_minhwa_room"
		interact_label.visible = true
		interact_label.text = "[E] 입장하기"


func _on_portal_minhwa_in_body_exited(body):
	if body == player and current_interaction == "enter_minhwa_room":
		clear_interaction()


func _on_portal_minhwa_out_body_entered(body):
	if body == player and current_area == "minhwa_room" and not intro_playing:
		can_interact = true
		current_interaction = "exit_minhwa_room"
		interact_label.visible = true
		interact_label.text = "[E] 나가기"


func _on_portal_minhwa_out_body_exited(body):
	if body == player and current_interaction == "exit_minhwa_room":
		clear_interaction()


func _on_portal_dean_office_in_body_entered(body):
	if body == player and current_area == "1f" and not intro_playing:
		can_interact = true
		current_interaction = "enter_dean_office"
		interact_label.visible = true
		interact_label.text = "[E] 입장하기"


func _on_portal_dean_office_in_body_exited(body):
	if body == player and current_interaction == "enter_dean_office":
		clear_interaction()


func _on_portal_dean_office_out_body_entered(body):
	if body == player and current_area == "dean_office" and not intro_playing:
		can_interact = true
		current_interaction = "exit_dean_office"
		interact_label.visible = true
		interact_label.text = "[E] 나가기"


func _on_portal_dean_office_out_body_exited(body):
	if body == player and current_interaction == "exit_dean_office":
		clear_interaction()


func _on_portal_mens_bathroom_1_in_body_entered(body):
	if body == player and current_area == "1f" and not intro_playing:
		can_interact = true
		current_interaction = "enter_mens_bathroom_1"
		interact_label.visible = true
		interact_label.text = "[E] 입장하기"


func _on_portal_mens_bathroom_1_in_body_exited(body):
	if body == player and current_interaction == "enter_mens_bathroom_1":
		clear_interaction()


func _on_portal_mens_bathroom_1_out_body_entered(body):
	if body == player and current_area == "mens_bathroom_1" and not intro_playing:
		can_interact = true
		current_interaction = "exit_mens_bathroom_1"
		interact_label.visible = true
		interact_label.text = "[E] 나가기"


func _on_portal_mens_bathroom_1_out_body_exited(body):
	if body == player and current_interaction == "exit_mens_bathroom_1":
		clear_interaction()


func _on_portal_mens_bathroom_2_in_body_entered(body):
	if body == player and current_area == "2f" and not intro_playing:
		can_interact = true
		current_interaction = "enter_mens_bathroom_2"
		interact_label.visible = true
		interact_label.text = "[E] 입장하기"


func _on_portal_mens_bathroom_2_in_body_exited(body):
	if body == player and current_interaction == "enter_mens_bathroom_2":
		clear_interaction()


func _on_portal_mens_bathroom_2_out_body_entered(body):
	if body == player and current_area == "mens_bathroom_2" and not intro_playing:
		can_interact = true
		current_interaction = "exit_mens_bathroom_2"
		interact_label.visible = true
		interact_label.text = "[E] 나가기"


func _on_portal_mens_bathroom_2_out_body_exited(body):
	if body == player and current_interaction == "exit_mens_bathroom_2":
		clear_interaction()
