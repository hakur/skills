# 开闭原则（OCP）

> 对扩展开放，对修改封闭：通过增加新实现来扩展行为，尽量不改已经稳定的调用点。

## 什么时候先想到它

- 每增加一种敌人、技能、道具或 AI 行为，就要在一个大类里再加 `elif`。
- 同类功能越来越多，旧分支越来越不敢动。
- 游戏需要模组、配置表、技能资源等可插拔扩展。

## 怎么做

1. 找到稳定的变化轴（例如“敌人都会攻击”）。
2. 把变化点抽成基类或统一方法（如 `Enemy.attack()`），调用方只依赖它。
3. 新类型新增子类/组件，并在初始化或注册表里接上，不修改已有实现。
4. 开闭原则不等于永不修改：需求本身变化、公共契约调整、注册接线仍要改，只是受影响的区域更小。

## 示例

原来 `Enemy.attack()` 用 `if type == ... elif ...` 枚举所有敌人。改为统一契约后，`Dragon` 只是新增的实现：

```gdscript
extends Node

class Enemy:
    func attack() -> void: pass

class Goblin extends Enemy:
    func attack() -> void: print("Goblin attacks with a dagger!")

class Dragon extends Enemy:
    func attack() -> void: print("Dragon breathes fire!")

func _ready() -> void:
    for enemy: Enemy in [Goblin.new(), Dragon.new()]:
        enemy.attack()
```

技能系统同理：把 `Skill` 作为统一契约，`Fireball`、`IceBlast` 各自实现 `cast()`，系统通过注册表保存并调用，而不是维护不断变长的技能名称分支。

```gdscript
class Skill:
    func cast() -> void: pass

class Fireball extends Skill:
    func cast() -> void: print("Cast Fireball!")

class SkillBook:
    var _skills: Dictionary = {}

    func register(id: StringName, skill: Skill) -> void:
        _skills[id] = skill

    func use(id: StringName) -> void:
        if _skills.has(id):
            _skills[id].cast()
```

## Godot 落地与边界

- 让稳定调用方只依赖基类/接口，变体越多收益越大；只有两三个不会增长的枚举分支时，简单条件判断反而更易读。
- 数据驱动的资源（`.tres`）、技能列表、场景实例化都可用于注册具体实现；注册动作发生在边界层。
- 不要预先把每个可能的未来变化都抽象掉，只为已经出现或明确预期会反复出现的维度留插槽。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.6.design-principles/10.6.2.open-closed-principle.html>
