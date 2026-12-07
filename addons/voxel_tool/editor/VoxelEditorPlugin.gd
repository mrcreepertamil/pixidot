@tool
extends EditorPlugin

# Voxel Tool 插件入口: 注册 .vox 导入插件, 并自动添加运行时单例 VoxelTool.

var _import_plugin


func _enter_tree() -> void:
	_import_plugin = preload("res://addons/voxel_tool/import/VoxImportPlugin.gd").new()
	add_import_plugin(_import_plugin)
	add_autoload_singleton("VoxelTool", "res://addons/voxel_tool/VoxelTool.gd")


func _exit_tree() -> void:
	if _import_plugin != null:
		remove_import_plugin(_import_plugin)
		_import_plugin = null
	remove_autoload_singleton("VoxelTool")
