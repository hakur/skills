# 中介者模式（Mediator）

> 用一个中介对象集中封装一组对象之间的复杂交互，让它们只与中介者通信而不彼此直接引用。

## 适用信号

- 多个对象两两互相通知，关系网越来越复杂，改一个就牵动很多个。
- 想把通信/协调规则集中管理，让各对象专注自己的职责。
- 例如对话框控件联动、聊天室成员经房间转发消息、复杂多模块的局部交互。
- 若只是对象向所有订阅者广播事件，Godot 信号更轻；中介者适合需要集中决策的交互。

## 结构

`Mediator` 定义交互接口；`ConcreteMediator` 协调各 `Colleague` 的交互并据此通知；每个 Colleague 持有中介者并向它发送请求，不再直接调用其他同事。中介者知道所有同事，同事只认识中介者；反面是中介者可能膨胀成上帝对象。

## GDScript 示例

```gdscript
extends Node

class Mediator:
    func notify(_sender: Node, _event: StringName) -> void: pass

class DialogMediator extends Mediator:
    var _close_button: Button
    var _info_label: Label

    func _init(button: Button, label: Label) -> void:
        _close_button = button
        _info_label = label

    func notify(sender: Node, event: StringName) -> void:
        if sender == _close_button and event == &"click":
            _info_label.text = "按钮被禁用"
            _close_button.disabled = true

func _ready() -> void:
    var close_button := Button.new()
    close_button.text = "点我"
    add_child(close_button)
    var info_label := Label.new()
    info_label.text = "点击禁用按钮"
    add_child(info_label)

    var mediator := DialogMediator.new(close_button, info_label)
    close_button.pressed.connect(func() -> void: mediator.notify(close_button, &"click"))
```

## Godot 落地与边界

- 对“单向广播”优先用信号；中介者适合多个对象需要相互配合、按当前整体状态决定如何响应时。
- 中介者只做协调，不要把全部业务搬进去；当条件分支越来越多，可拆分为多个小协调者。
- 与**外观**区别：外观是外部客户端进入子系统的单向简化入口；中介者是子系统内部同事之间交互的中心化协调，同事会依赖它。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.3.behavioral-patterns/10.7.3.5.mediator-pattern.html>
