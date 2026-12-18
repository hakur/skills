# 备忘录模式（Memento）

> 在不破坏对象封装的前提下，保存对象的内部状态，并在之后恢复到该状态。

## 适用信号

- 需要撤销/重做、历史快照、关卡回滚、AI 决策回退或游戏状态恢复。
- 不想把内部数据的管理和回滚逻辑插回原对象，也不愿把字段全部公开给外部。
- 与直接存盘不同，备忘录通常聚焦一个对象在一段历史内的状态快照；存档系统也可以是它的应用之一。

## 结构

`Originator`（原发器）拥有状态，能产出 `Memento`（备忘录）并在之后从它恢复；`Memento` 保存快照，对外不提供修改方法；`Caretaker`（管理者）只负责保存/取出备忘录，不检查内容。GDScript 没有真正的访问控制，`_` 仅是约定，需要团队自律。

## GDScript 示例

```gdscript
extends Node

class Memento:
    var _state: String
    func _init(state: String) -> void:
        _state = state

class TextEditor:
    var _text := ""
    func type(input: String) -> void: _text += input
    func get_text() -> String: return _text
    func save() -> Memento: return Memento.new(_text)
    func restore(memento: Memento) -> void: _text = memento._state

class History:
    var _stack: Array[Memento] = []
    func push(memento: Memento) -> void: _stack.append(memento)
    func pop() -> Memento:
        if _stack.is_empty():
            push_error("没有可以撤销的状态")
            return null
        return _stack.pop_back()

func _ready() -> void:
    var editor := TextEditor.new()
    var history := History.new()
    editor.type("Hello")
    history.push(editor.save())
    editor.type(" World!")
    print(editor.get_text())  # Hello World!
    var previous := history.pop()
    if previous != null:
        editor.restore(previous)
    print(editor.get_text())  # Hello
```

## Godot 落地与边界

- 快照里若有数组、字典、Resource 或子对象，明确要深拷贝还是共享；不要把可变引用原封不动塞进去，否则之后修改对象会连带改掉历史。
- 历史记录可能很大，限制栈长度或按需压缩；`Resource.duplicate(true)` 可用，但注意成本与特殊引用。
- GDScript 没有私有访问强制，保持 Memento 字段只读是纪律；不要为了方便让 Caretaker 到处解析和改它。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.3.behavioral-patterns/10.7.3.6.memento-pattern.html>
