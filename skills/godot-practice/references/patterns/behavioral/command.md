# 命令模式（Command）

> 把一次操作请求封装成独立对象，从而参数化调用者、排队执行、记录操作，并支持撤销/重做。

## 适用信号

- 请求发射者（按钮、输入映射）不应知道真正执行者是谁，且希望交换动作。
- 需要命令队列、按键重绑定、操作日志、撤销/重做、技能排队等。
- 例如点击遥控器按钮控制灯，或把不同技能封装为可撤销的操作。

## 结构

`Command` 定义统一 `execute()`（需要撤销时加 `undo()`）；`ConcreteCommand` 持有 `Receiver` 并调用它的具体方法；`Invoker`（按钮/遥控器）只持有命令并触发它；`Receiver` 是真正干活的对象。

## GDScript 示例

```gdscript
extends Node

class Command:
    func execute() -> void: pass

class Light:
    func turn_on() -> void: print("Light is ON")
    func turn_off() -> void: print("Light is OFF")

class LightOnCommand extends Command:
    var _light: Light
    func _init(light: Light) -> void: _light = light
    func execute() -> void: _light.turn_on()

class Remote:
    var _command: Command = null

    func set_command(command: Command) -> void:
        _command = command

    func press() -> void:
        if _command != null:
            _command.execute()

func _ready() -> void:
    var light := Light.new()
    var remote := Remote.new()
    remote.set_command(LightOnCommand.new(light))
    remote.press()
```

## Godot 落地与边界

- 简单按钮点击：Godot 的 `Button.pressed` 信号 + `Callable` 已经解耦又轻量，不需要造 Command 类。只有出现排队、日志、撤销、重放、宏等需求，对象化的收益才明显。
- 做撤销时，让每个命令保存恢复所需的状态（或由接收者返回状态快照）；或者把 `execute` 与 `undo` 成对测试。
- 可以用数组保存命令队列，由发起者按需逐步执行；注意异步命令的完成时机和失败回滚，别让“队列”变成隐式全局状态。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.3.behavioral-patterns/10.7.3.2.command-pattern.html>
