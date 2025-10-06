extends Node2D

const CELL = preload("uid://bnbyoa0uhpjku")
var row_count : int = 45
var column_count : int = 80
var cell_width : int = 15

var cell_matrix : Array = []
var prev_cell_state : Array = []


func _ready() -> void:
	var rng = RandomNumberGenerator.new()
	for column in range(column_count):
		cell_matrix.push_back([])
		prev_cell_state.push_back([])
		for row in range(row_count):
			var cell = CELL.instantiate()
			self.add_child(cell)
			cell.position = Vector2(column * cell_width, row * cell_width)
			if rng.randi_range(0,1) or is_edge(column,row):
				cell.visible = false
				prev_cell_state[column].push_back(false)
			else:
				prev_cell_state[column].push_back(true)
			cell_matrix[column].push_back(cell)
	#print(prev_cell_state)

func _process(_delta: float) -> void:
	for column in range(column_count):
		for row in range(row_count):
			prev_cell_state[column][row] = cell_matrix[column][row].visible
	
	for column in range(column_count):
		for row in range(row_count):
			if !is_edge(column,row):
				cell_matrix[column][row].visible = get_next_state(column,row)
	#pass

func get_next_state(column, row):
	var current = prev_cell_state[column][row]
	var neighbors_alive = get_count_of_alive_neighbors(column,row)
	
	#death
	if current == true:
		if neighbors_alive > 3:
			return false
		elif neighbors_alive < 2:
			return false
	else:
		if neighbors_alive == 3:
			return true
	return current

func is_edge(column, row):
	return row == 0 or row == row_count - 1 or column == column_count - 1

func get_count_of_alive_neighbors(column, row):
	var count = 0
	for x in range(-1,2):
		for y in range(-1,2):
			if not (x == 0 and y == 0):
				if prev_cell_state[column + x][row + y]:
					count += 1
	return count
