# 状态模式（State）

> 让一个对象在内部状态改变时改变它的行为，并把各状态的行为封装到独立的类中。

## 适用信号

- 对象有明显状态机：待机、移动、攻击、受伤、连接中、已连接等。
- 大量条件分支不仅选择动作，还会决定下一步状态；状态专属数据/行为越堆越多。
- 例如角色行为状态机、网络连接、表单流程、动画与互动控制器。
- 状态很少且只有两三个条件分支时，枚举 + `match` 更轻；等状态转移复杂化再拆状态类。

## 结构

`Context`（例如 `Character`）持有当前 `State`；`State` 定义统一处理接口；`ConcreteState` 实现该状态下的行为，并可在处理后设置 Context 的下一状态。把“当前在哪、下一步去哪、此时能做什么”从大分支中拆出来。

## GDScript 示例

```gdscript
extends Node

class State:
    func handle(_owner) -> void: pass

class IdleState extends State:
    func handle(owner) -> void:
        print("站着待机")
        owner.state = WalkState.new()

class WalkState extends State:
    func handle(owner) -> void:
        print("慢悠悠走路")
        owner.state = AttackState.new()

class AttackState extends State:
    func handle(owner) -> void:
        print("挥砍！")
        owner.state = IdleState.new()

class Character:
    var state: State = IdleState.new()
    func update() -> void:
        state.handle(self)

func _ready() -> void:
    var hero := Character.new()
    hero.update()  # 待机
    hero.update()  # 走路
    hero.update()  # 攻击
```

## Godot 落地与边界

- 若主要是动画状态切换，优先考虑 `AnimationTree`/`AnimationNodeStateMachine` 等内建节点；它们专注动画过渡。若业务逻辑需要独立状态机，再把行为状态拆开。
- 每个 Context 使用自己的状态实例，除非状态对象确认无状态可共享；避免全局保存临时数据。
- 状态模式不是“把 `if/elif` 原样搬进每个类”：转移条件仍应集中可读、可测试；状态数量失控时可引入分层/子状态机或成熟库。
- **状态 vs 策略**：策略常由外部挑选且可互换；状态自己通常触发下一状态，并包含生命周期内的转移。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.3.behavioral-patterns/10.7.3.9.state-pattern.html>
