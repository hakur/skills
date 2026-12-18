# 观察者模式（Observer）

> 定义对象间的一对多依赖：当一个对象状态变化时，所有依赖它的对象自动收到通知并更新。

## 适用信号

- 一处状态改变，多个系统/UI 需要响应：角色血量变化更新血条、成就系统、音效和动画等。
- 不想让发布者硬编码一堆具体监听类，希望观察者自由增减。
- 例如事件总线、属性变化通知、模型与界面的解耦。

## 结构

经典角色有 `Subject`（注册/移除/通知观察者）、`Observer`（统一 `update` 接口）和具体实现。在 Godot 中，`signal` + `Callable` 已经内建这套机制：信号就是发布者的通知口，连接的方法就是观察者，不需要为了观察者模式造 `Observer` 基类。

## GDScript 示例（Godot 首选：信号）

```gdscript
extends Node

class Idol:
    signal posted(message: String)

    func post(message: String) -> void:
        posted.emit(message)

class Fan:
    var name: String
    func _init(p_name: String) -> void:
        name = p_name
    func on_posted(message: String) -> void:
        print("%s 收到：%s" % [name, message])

func _ready() -> void:
    var idol := Idol.new()
    var fan_one := Fan.new("粉丝1号")
    var fan_two := Fan.new("粉丝2号")
    idol.posted.connect(fan_one.on_posted)
    idol.posted.connect(fan_two.on_posted)
    idol.post("新自拍")
    idol.posted.disconnect(fan_one.on_posted)
    idol.post("第二张自拍")
```

## Godot 落地与边界

- 信号发射会调用已连接的 `Callable`；发布者不知道、也不应依赖有多少观察者。需要断开时显式 `disconnect`，尤其是跨场景/长期对象，避免悬空引用和重复连接。
- 观察者要专心响应通知，不要在回调里反过来修改发布者导致事件风暴；需要过滤、节流或一次性通知时明确实现。
- 观察者是广播，不保证“只有第一个处理者生效”；需要择一处理用责任链，需要集中协调多个同事用中介者，需要队列/撤销用命令。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.3.behavioral-patterns/10.7.3.7.observer-pattern.html>
