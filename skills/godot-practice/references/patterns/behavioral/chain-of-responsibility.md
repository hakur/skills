# 责任链模式（Chain of Responsibility）

> 让多个对象都有机会处理同一请求；发送者不知道最终是谁处理，请求沿处理者链传递。

## 适用信号

- 同一请求可能有多个候选处理者，需要逐层判断而不是写死在发送者里。
- 处理者集合或顺序需要动态配置。
- 例如日志分级、聊天机器人指令分发、审批/验证流程、按优先级逐级尝试的行为触发。
- 如果只是把一个事件通知给所有监听者，用观察者/信号；如果需要“依次尝试、命中即停”，才更像责任链。

## 结构

`Handler` 定义处理接口并持有可选的下一处理者 `next_handler`；`ConcreteHandler` 判断自己能否处理：能则处理，不能则把请求交给下一环。谁都可以成为链的一环，发送方只需调用链头。

## GDScript 示例

```gdscript
extends Node

class Handler:
    var next_handler: Handler = null

    func handle(_request: String) -> void:
        if next_handler != null:
            next_handler.handle(_request)

class LowHandler extends Handler:
    func handle(request: String) -> void:
        if request == "low":
            print("LowHandler handled it!")
        else:
            super.handle(request)

class HighHandler extends Handler:
    func handle(request: String) -> void:
        if request == "high":
            print("HighHandler handled it!")
        else:
            super.handle(request)

func _ready() -> void:
    var low := LowHandler.new()
    low.next_handler = HighHandler.new()
    low.handle("low")
    low.handle("high")
    low.handle("unknown")  # 没人处理，静默结束
```

## Godot 落地与边界

- 链的装配应集中、显式；链太长或顺序错误会导致请求落到错误的人手里。需要时让 `handle()` 返回是否已处理，未处理时给出明确结果。
- 对“沿场景树向上冒泡”的输入事件，Godot 的 GUI 输入传播已经内建；不要自己重复造一套，只有业务层的顺序判定/路由需要责任链。
- 责任链与装饰器都含“下一个对象”，但责任链是多个候选者竞争处理同一请求，装饰器是所有层都参与增强同一功能。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.3.behavioral-patterns/10.7.3.1.chain-of-responsibility.html>
