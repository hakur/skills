# 原型模式（Prototype）

> 用已有实例作为原型，通过复制它来创建新对象，无需重新执行昂贵的初始化。

## 适用信号

- 初始化成本高（加载资源、构造复杂结构、计算属性），而多数内容相同、只改少数值。
- 想按当前状态克隆一份对象，或批量生成大量类似的敌人、弹幕、技能配置。
- 对象结构复杂、嵌套引用多，重新逐项设置容易漏。

## 结构

`Prototype` 定义 `clone()`；具体原型复制自身并返回新对象；使用者只调用 `clone()`，不关心内部如何构造。原型示例中简单字段可逐项复制，含数组/字典/子对象时应明确做深拷贝，避免新旧对象共享可变引用。

## GDScript 示例

```gdscript
extends Node

class EnemyData:
    var kind: StringName = &""
    var hp := 0
    var tags: Array[StringName] = []

    func clone() -> EnemyData:
        var copy := EnemyData.new()
        copy.kind = kind
        copy.hp = hp
        copy.tags = tags.duplicate()  # 独立数组，避免两个敌人共享标签列表
        return copy

func _ready() -> void:
    var proto := EnemyData.new()
    proto.kind = &"skeleton"
    proto.hp = 150
    proto.tags.append(&"undead")

    var copy := proto.clone()
    copy.hp = 80
    print(proto.hp, copy.hp)  # 150 80
```

## Godot 落地与边界

- Resource 自带 `duplicate()`；`duplicate(true)` 会递归复制子资源，但并非解决所有对象关系。自定义类通常显式实现 `clone()` 更可控。
- `Node.duplicate()` 可复制节点树，适合场景模板；注意它不会重新执行你预期的所有初始化，子节点、信号、外部引用需要检查。
- 要逐字段判断是复制值还是共享不可变资源；深拷贝成本高时，共享不变的只读资源、复制可变部分。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.1.creational-patterns/10.7.1.5.prototype-pattern.html>
