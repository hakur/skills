# 享元模式（Flyweight）

> 通过共享大量细粒度对象中的相同部分来减少内存占用，变化部分交由调用方单独保存。

## 适用信号

- 场景中会有成千上万个外观/类型相同的对象，内存或创建开销成为问题。
- 大多数状态可共享且通常不可变，只有坐标、颜色等少数外部状态每个实例不同。
- 例如弹幕类型、同款敌人配置、瓦片/图标、大量相同粒子。数量很小时不要过早优化。

## 结构

`Flyweight` 保存共享的**内在状态**（如贴图路径、伤害、模型资源），通常不可变；`ConcreteFlyweight` 是具体共享对象；`FlyweightFactory` 用键缓存并复用实例；**外部状态**（坐标、剩余时间等）由调用方在调用时传入。做到“共享数据与可变数据分开”。

## GDScript 示例

```gdscript
extends Node

class BulletType:
    var texture: Texture2D
    func _init(p_texture: Texture2D) -> void:
        texture = p_texture

class BulletFactory:
    var _cache: Dictionary = {}

    func get_type(id: StringName) -> BulletType:
        if not _cache.has(id):
            var path := "res://bullets/%s.png" % id
            _cache[id] = BulletType.new(load(path) as Texture2D)
        return _cache[id]

class Bullet:
    var position: Vector2
    var type: BulletType
    func _init(p_position: Vector2, p_type: BulletType) -> void:
        position = p_position
        type = p_type

func _ready() -> void:
    var factory := BulletFactory.new()
    var fireball_type := factory.get_type(&"fireball")
    var shots := [
        Bullet.new(Vector2(0, 0), fireball_type),
        Bullet.new(Vector2(10, 5), fireball_type),
    ]
    print(shots[0].type == shots[1].type)  # true，共享同一个类型对象
```

## Godot 落地与边界

- Godot 的 `Resource` 被多个地方引用时通常共享同一实例；共享的只读配置可做成资源。但不要在使用它的地方随意修改它的字段，否则所有使用者一起变。
- 海量同构可渲染对象优先考虑引擎内置批处理：`MultiMeshInstance3D`、TileMap、粒子系统等，比手写享元类更高效。
- 缓存要在内存收益与依然需要的开销之间权衡；外部状态不要无谓地复制到共享对象上。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.2.structural-patterns/10.7.2.6.flyweight-pattern.html>
