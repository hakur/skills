# 接口隔离原则（ISP）

> 客户端不应被强迫依赖它不使用的方法；契约应小而专。

## 什么时候先想到它

- 一个“胖基类/大接口”要求 `Warrior` 也实现 `cast_spell()`，只能抛出错误或留空。
- 调用方只需要“能受伤害”，却被交给拥有位置、背包、AI 等全部方法的对象。
- 改一个接口的方法会影响许多根本不使用它的实现。

## 怎么做

- 按客户端真正使用的能力拆契约，而不是把所有行为塞进 `Character`。
- GDScript 没有 `interface` 关键字：可用小型能力基类表达契约，更常用的是把行为做成组件（`MoveComponent`、`AttackComponent`、`SpellComponent`），按需组合。
- `has_method()` + 鸭子类型可以收窄契约，但它放弃静态类型保障，调用前需明确检查；优先让类型系统能表达边界。
- 接口隔离不是方法越少越好；同一个客户端稳定使用的一组方法应该留在一起。

## 示例

与其让所有角色继承都包含 `move/attack/cast_spell` 的基类，不如把行为做成小组件，只会近战的 `Warrior` 不依赖法术契约：

```gdscript
class MoveComponent:
    func move() -> void: print("移动")

class AttackComponent:
    func attack() -> void: print("攻击")

class SpellComponent:
    func cast() -> void: print("施法")

class Warrior:
    var move := MoveComponent.new()
    var attack := AttackComponent.new()

class Mage:
    var move := MoveComponent.new()
    var attack := AttackComponent.new()
    var spell := SpellComponent.new()
```

在需要多态的边界，可以再为“可攻击”抽出窄契约并让组件或角色实现；不要为了一个调用方给所有对象加上 `cast_spell()`。

## Godot 落地与边界

- Godot 单继承：一个角色类通常无法同时继承 `Attackable`、`Movable` 等多个“接口式基类”；组件化更贴合引擎。
- 信号的多路连接、节点组（group）也可以收窄“谁能收到事件”的边界，但不要用字符串松散地替代类型契约。
- 如果所有实现确实共同需要某组方法，把它拆成多个接口反而增加跳转成本；只在客户端需求不同的时候隔离。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.6.design-principles/10.6.4.interface-segregation-principle.html>
