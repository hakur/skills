# 迭代器模式（Iterator）

> 提供一种顺序访问集合元素的方法，同时不暴露集合的内部结构。

## 适用信号

- 集合内部结构复杂（树、图、分块存储），调用方只需要逐项访问。
- 想为同一个集合提供多种遍历顺序（正序、倒序、筛选、跳步），又不想把这些逻辑塞进集合。
- 如果你只是持有普通 Array/Dictionary，直接用内置遍历就好。

## 结构

`Iterator` 定义 `has_next()` / `next()` 等游标操作；`ConcreteIterator` 保存当前位置并访问集合；`Aggregate` 提供 `create_iterator()` 创建对应迭代器。客户端只依赖迭代器接口，不直接依赖集合内部字段。

## GDScript 示例

```gdscript
extends Node

class TreasureBox:
    var _items: Array[String] = ["Potion", "Gold", "Magic Stone"]

    func create_iterator() -> TreasureIterator:
        return TreasureIterator.new(self)

    class TreasureIterator:
        var _box
        var _index := 0

        func _init(box) -> void:
            _box = box

        func has_next() -> bool:
            return _index < _box._items.size()

        func next() -> String:
            if not has_next():
                push_error("迭代器已耗尽")
                return ""
            var item: String = _box._items[_index]
            _index += 1
            return item

func _ready() -> void:
    var box := TreasureBox.new()
    var iterator := box.create_iterator()
    while iterator.has_next():
        print(iterator.next())
```

## Godot 落地与边界

- 普通 `Array`、`Dictionary`、`range()` 与 `for` 已经是一等能力，别为了形式再封装一层迭代器。
- 自定义可迭代对象可以遵循 Godot 的迭代协议（`_iter_init` / `_iter_next` / `_iter_get`），让对象的遍历直接兼容 `for`；只有在需要独立迭代游标或多策略遍历时，才显出经典迭代器的价值。
- 每个迭代器保存自己的游标；遍历期间若集合被修改，要约定失效/跳过/重新开始的行为，否则容易出现隐蔽 bug。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.3.behavioral-patterns/10.7.3.4.iterator-pattern.html>
