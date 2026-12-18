# 模板方法模式（Template Method）

> 在基类中定义算法的固定骨架，把一些步骤延迟到子类实现。

## 适用信号

- 多个流程只有部分步骤不同，但整体顺序必须固定。
- 希望复用公共流程，又不想允许子类随意改乱顺序或漏掉必要步骤。
- 例如 AI 的“感知 → 判断 → 行动”、关卡加载的“准备 → 加载 → 收尾”、数据导出的“准备 → 转换 → 保存”。

## 结构

`AbstractClass` 的模板方法（如 `make_dish()`）固定调用顺序；其中共同的步骤直接实现，可变的步骤定义成可重写方法（可选给默认实现）。`ConcreteClass` 只实现需要变化的步骤。和策略的区别是：模板方法由父类掌控流程，子类填步骤；策略通常把整个算法委托给可替换对象。

## GDScript 示例

```gdscript
extends Node

class Cooking:
    func make_dish() -> void:
        prepare()
        cook()
        serve()

    func prepare() -> void: pass
    func cook() -> void: pass
    func serve() -> void: print("装盘上桌啦～")

class FriedRice extends Cooking:
    func prepare() -> void: print("准备米饭和蛋～")
    func cook() -> void: print("炒啊炒啊～锅气满满！")

func _ready() -> void:
    var dish := FriedRice.new()
    dish.make_dish()
```

## Godot 落地与边界

- Godot 会自动调用 `_ready()` 等生命周期方法；在基类的生命周期里调用一组约定好的钩子，本身就是模板方法。确保钩子顺序和初始化依赖明确。
- GDScript 没有真正 `private/protected` 方法约束；用 `_` 前缀与注释说明哪些是应重写的钩子，必要时在基类用 `@abstract`（Godot 4.5+）。
- 如果步与步之间需要动态组合/替换，策略/组合可能更灵活；模板方法适合“骨架固定、细节可变”的继承关系。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.3.behavioral-patterns/10.7.3.10.template-method-pattern.html>
