# 策略模式（Strategy）

> 把一组可互换的算法各自封装成策略，让上下文可以在运行时选择并更换具体算法。

## 适用信号

- 同一任务有多种算法，代码里用大段 `if/elif` 判断该用哪一种，且以后还会增加。
- 攻击方式、移动方式、排序算法、定价规则等经常变化，主体逻辑不应跟着改。
- 如果算法只有一段固定代码或只是简单可配置参数，不必急着造类。

## 结构

`Strategy` 定义统一算法接口；`ConcreteStrategy` 分别实现不同算法；`Context`（例子里是 `Hero`）持有策略引用，把具体工作委托给它。改变 `strategy` 就改变行为，Context 不需要知道算法内部。

## GDScript 示例

```gdscript
extends Node

class AttackStrategy:
    func attack() -> void: pass

class MeleeAttack extends AttackStrategy:
    func attack() -> void: print("近战攻击！")

class RangedAttack extends AttackStrategy:
    func attack() -> void: print("射箭！")

class MagicAttack extends AttackStrategy:
    func attack() -> void: print("释放火球术！")

class Hero:
    var strategy: AttackStrategy

    func _init(initial_strategy: AttackStrategy) -> void:
        strategy = initial_strategy

    func perform_attack() -> void:
        strategy.attack()

func _ready() -> void:
    var hero := Hero.new(MeleeAttack.new())
    hero.perform_attack()  # 近战攻击！
    hero.strategy = RangedAttack.new()
    hero.perform_attack()  # 射箭！
    hero.strategy = MagicAttack.new()
    hero.perform_attack()  # 释放火球术！
```

## Godot 落地与边界

- 只有一个可替换的函数时，`Callable` 属性通常更轻；需要多个相关方法或带配置的策略对象时再用类。可复用配置策略可做成 Resource。
- **策略 vs 状态**：策略通常由外部选择，策略自身不负责切到另一个策略；状态的内部逻辑常会触发 Context 的下一状态并管理转移。
- **策略 vs 桥接**：策略重点是运行时替换算法；桥接重点是拆分两个独立变化的层级，避免结构维度组合爆炸。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.3.behavioral-patterns/10.7.3.8.strategy-pattern.html>
