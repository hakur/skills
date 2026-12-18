# 组合优于继承（合成复用原则）

> 能把对象组合起来复用能力时，就不要用继承层层扩展。

## 什么时候先想到它

- 继承层级越来越深，却发现某角色需要“会飞但不会治疗”，只能继续改谱系。
- 父类一改，所有子类都受影响；子类还被塞进用不到的方法。
- 角色需要移动、攻击、治疗等多种能力的自由组合。

## 怎么做

- 先区分“是一个”和“有一种能力”：稳定的类型关系可继承，可拼装的能力用组件/策略对象组合。
- `Character` 持有 `MoveBehavior`、`AttackBehavior`、`HealBehavior` 等对象，把行为委托给它们；可空的能力在调用前判空。
- Godot 节点树本身天然支持组合：`Component` 作为子节点或 Resource 挂到宿主；有选择地使用，不要把所有数据都变成节点。
- 组合也有代价：对象数量更多，生命期、通信和调试路径要设计清楚；能力确实固定且简单时，继承可能更直接。

## 示例

下面为角色注入不同的移动/攻击行为，并可选注入治疗行为。会飞的角色只需换成 `FlyMovement`，不用改 `Character` 的继承树：

```gdscript
extends Node

class MoveBehavior:
    func move(_owner: Node3D) -> void: pass

class GroundMovement extends MoveBehavior:
    func move(owner: Node3D) -> void: owner.position.x += 1.0

class FlyMovement extends MoveBehavior:
    func move(owner: Node3D) -> void: owner.position.y += 1.0

class AttackBehavior:
    func attack(_owner: Node3D) -> void: pass

class HealBehavior:
    func heal(_owner: Node3D) -> void: pass

class Character extends Node3D:
    var movement: MoveBehavior
    var attack_behavior: AttackBehavior
    var heal_behavior: HealBehavior = null

    func _init(p_movement: MoveBehavior, p_attack: AttackBehavior, p_heal: HealBehavior = null) -> void:
        movement = p_movement
        attack_behavior = p_attack
        heal_behavior = p_heal

    func move() -> void:
        movement.move(self)

    func attack() -> void:
        attack_behavior.attack(self)

    func heal() -> void:
        if heal_behavior != null:
            heal_behavior.heal(self)
```

## Godot 落地与边界

- Unity 的 GameObject-Component 与 Godot 的 Node/Component 都是组合思路的典型；Godot 的节点、Resource、自定义子节点都可作为能力组件。
- 组件之间用信号或宿主提供的最小接口通信，避免组件彼此直接抓取整个场景树。
- 继承仍适合稳定且确实可替换的类型层次（如 `Enemy` → `Goblin`）；不要为了“避免继承”而把所有真正同质的多态也拆散。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.6.design-principles/10.6.7.composition-over-inheritance.html>
