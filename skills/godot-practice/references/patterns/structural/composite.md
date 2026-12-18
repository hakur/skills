# 组合模式（Composite）

> 把对象组成树形结构来表示“部分—整体”，使客户端能统一处理单个对象和组合对象。

## 适用信号

- 数据具有自然的层级：文件夹/文件、UI 容器/按钮、组织树、技能树、行为树。
- 希望调用方对“一个叶子”和“一组叶子”使用同一套操作（如 `display()`、`update()`）。
- 不想在调用处到处写 `if has children` 的特殊分支。

## 结构

`Component` 是叶子与容器共同实现的统一接口；`Leaf` 实现自己的操作；`Composite` 持有子组件列表，并把操作转发给每个子组件。客户端只持有 `Component`。

## GDScript 示例

Godot 的 `Node` 树本身就是组合结构；下面的自定义 `display()` 演示统一处理单个控件和面板：

```gdscript
extends Node

class UIComponent extends Node:
    func display(indent: int = 0) -> void:
        print(" ".repeat(indent) + name)

class UIButton extends UIComponent:
    func display(indent: int = 0) -> void:
        print(" ".repeat(indent) + "Button: " + name)

class UIPanel extends UIComponent:
    func display(indent: int = 0) -> void:
        print(" ".repeat(indent) + "Panel: " + name)
        for child in get_children():
            if child is UIComponent:
                child.display(indent + 2)

func _ready() -> void:
    var root := UIPanel.new()
    root.name = "Main"
    var start := UIButton.new()
    start.name = "Start"
    var settings := UIPanel.new()
    settings.name = "Settings"
    var audio := UIButton.new()
    audio.name = "Audio"
    settings.add_child(audio)
    root.add_child(start)
    root.add_child(settings)
    root.display()
```

## Godot 落地与边界

- 若树结构本身已是 Godot 场景，优先使用节点树/SceneTree API；不要为了“实现组合模式”再造一套重复的节点层级。只有业务上需要统一处理的领域树（并非节点树）才常需要自定义 Composite。
- 叶子与容器的接口真正相同时收益最大；如果客户端总在区分两者，说明统一接口可能并不成立。
- 明确子节点归属与释放；Godot 的 `add_child()` 已经处理节点生命周期，自定义对象需要自己管理。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.2.structural-patterns/10.7.2.7.composite-pattern.html>
