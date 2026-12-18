# 工厂方法模式（Factory Method）

> 把“该创建哪一个产品”的决定交给工厂，让调用方只依赖产品抽象。

## 适用信号

- 创建过程有多个步骤或条件，或对象有多种具体类型。
- 调用方不想知道具体类名、构造参数或切换实现的方式。
- 每次改类名、创建方式都要到处搜索替换。
- 例如按关卡生成不同敌人，按配置生成控件。

## 结构

GoF 的标准形式：`Product` 是抽象产品，`Slime`/`Goblin` 是具体产品；`EnemyFactory` 定义 `create_enemy()`，由不同具体工厂子类决定创建哪种产品。下面是一份更常见的**静态简单工厂**：一个 `match` 方法集中处理参数分支，意图同样是隔离创建；在游戏代码里两者都很常用，面试或学习中注意名称区别。

## GDScript 示例

```gdscript
extends Node

class Enemy:
    func attack() -> void: pass

class Slime extends Enemy:
    func attack() -> void: print("Slime 攻击！")

class Goblin extends Enemy:
    func attack() -> void: print("Goblin 突袭！")

class EnemyFactory:
    static func create_enemy(enemy_type: String) -> Enemy:
        match enemy_type:
            "slime":
                return Slime.new()
            "goblin":
                return Goblin.new()
            _:
                push_error("未知敌人类型: %s" % enemy_type)
                return null

func _ready() -> void:
    var enemy := EnemyFactory.create_enemy("goblin")
    if enemy != null:
        enemy.attack()
```

如果要严格实现 GoF 工厂方法，可让 `EnemyFactory` 定义 `func create_enemy() -> Enemy`，`SlimeFactory`、`GoblinFactory` 子类分别覆盖它；调用方只持有工厂抽象。新增产品时新增具体工厂，不必修改旧分支。

## Godot 落地与边界

- 真正在 Godot 创建节点时，工厂通常返回 `PackedScene.instantiate()` 得到的节点；记得设置 `owner`、初始位置等。复杂配置可以放在 Resource 中。
- 字符串类型容易拼错；可改用 `StringName`、枚举/常量或资源 ID，并在未知时给出明确错误。
- 如果只有一两个固定具体类、没有变化，直接实例化更简单；工厂会增加一层间接，但能换来清晰的创建边界。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.1.creational-patterns/10.7.1.2.factory-method.html>
