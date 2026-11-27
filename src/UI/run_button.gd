extends Button

@onready var code_edit: CodeEdit = $"../CodeEdit"


func _on_pressed() -> void:
	var code: String = code_edit.text
	if code.strip_edges().is_empty():
		return

	var script := SafeGDScript.new()
	script.set_source_code(code)

	var node := Node.new()
	node.set_script(script)
	node.set("restrictions", true)
	node.set("execution_timeout", 200)
	node.set("memory_max", 16)

	# Add to tree first so _ready() fires
	add_child(node)

	# Pass the player node as the only thing the sandbox can touch
	#node.call("mod_init", { "player": player })
	node.call("mod_init")
