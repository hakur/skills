# 建造者模式（Builder）

> 把一个复杂对象的构建过程与最终表示分离，使同样的构建步骤可以产生不同配置的对象。

## 适用信号

- 对象不是 `new` 一下就好：步骤多、字段多、可选配置多，创建过程容易错乱。
- 同类对象有相同的组装流程，但每一步的细节不同（例如不同职业的角色、不同剧情事件）。
- 希望链式或分步表达，让调用处像配置清单一样可读。
- 若只是普通数据容器，Godot 的 Resource、字典或带默认值的构造参数可能更直接。

## 结构

`Product` 是被构建的复杂对象；`Builder` 声明并实现各构建步骤；`ConcreteBuilder` 产出特定配置；`Director`（可选）规定调用顺序。去掉 Director，让 Builder 自己提供 fluent 链式调用，通常更贴近游戏代码。

## GDScript 示例

```gdscript
extends Node

class Character:
    var job := ""
    var weapon := ""
    var armor := ""

    func summary() -> String:
        return "职业: %s, 武器: %s, 盔甲: %s" % [job, weapon, armor]

class CharacterBuilder:
    var _character := Character.new()

    func with_job(job: String) -> CharacterBuilder:
        _character.job = job
        return self

    func with_weapon(weapon: String) -> CharacterBuilder:
        _character.weapon = weapon
        return self

    func with_armor(armor: String) -> CharacterBuilder:
        _character.armor = armor
        return self

    func build() -> Character:
        return _character

func _ready() -> void:
    var knight := CharacterBuilder.new() \
        .with_job("骑士") \
        .with_weapon("长枪") \
        .with_armor("银甲") \
        .build()
    print(knight.summary())
```

## Godot 落地与边界

- 如果创建的是 `Resource`，导出属性、Resource 子类和 `.tres` 文件通常比代码 Builder 更 idiomatic；复杂程序化装配（如按步骤搭关卡、生成会话）才更需要 Builder。
- 相同步骤产出不同表示时，可让 Director 复用一套流程，分别传入不同 Builder。
- 明确 `build()` 的产物是否可重复使用；多次取用同一可变对象容易互相影响，必要时返回新对象或做校验。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.1.creational-patterns/10.7.1.4.builder-pattern.html>
