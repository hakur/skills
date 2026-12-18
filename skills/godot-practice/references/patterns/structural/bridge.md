# 桥接模式（Bridge）

> 把抽象部分与实现部分分离，使它们可以各自独立变化。

## 适用信号

- 一个功能有多个抽象维度（如多种形状）与多个实现维度（如多种渲染后端），继承组合会爆炸式增长。
- 抽象层只想定义“做什么”，具体实现可以替换而不影响抽象。
- 例如 `Circle × OpenGL/DirectX`、不同角色类型 × 不同移动后端、跨平台窗口实现。

## 结构

`Abstraction`（如 `Shape`）持有 `Implementor`（如 `Renderer`）的引用；`RefinedAbstraction`（如 `Circle`）扩展高层接口；`ConcreteImplementor`（`OpenGLRenderer`、`DirectXRenderer`）实现底层差异。两个继承层次通过组合连接，而不是为每种组合建一个子类。

## GDScript 示例

```gdscript
extends Node

class Renderer:
    func render_circle(_x: float, _y: float, _radius: float) -> void: pass

class OpenGLRenderer extends Renderer:
    func render_circle(x: float, y: float, radius: float) -> void:
        print("OpenGL 圆形 @(%s, %s) r=%s" % [x, y, radius])

class DirectXRenderer extends Renderer:
    func render_circle(x: float, y: float, radius: float) -> void:
        print("DirectX 圆形 @(%s, %s) r=%s" % [x, y, radius])

class Shape:
    var _renderer: Renderer
    func _init(renderer: Renderer) -> void: _renderer = renderer
    func draw() -> void: pass

class Circle extends Shape:
    var _x: float
    var _y: float
    var _radius: float

    func _init(x: float, y: float, radius: float, renderer: Renderer) -> void:
        super(renderer)
        _x = x
        _y = y
        _radius = radius

    func draw() -> void:
        _renderer.render_circle(_x, _y, _radius)

func _ready() -> void:
    var shape: Shape = Circle.new(10, 20, 5, OpenGLRenderer.new())
    shape.draw()
    shape = Circle.new(15, 25, 10, DirectXRenderer.new())
    shape.draw()
```

## Godot 落地与边界

- Godot 已内置渲染、音频和输入后端，通常不需要重造；桥接可用于自己的游戏规则层与平台服务，例如同一套成就提示逻辑配不同平台上报实现。
- 与**策略**的界线：桥接是结构性分离两个变化层次，让抽象与实现各自扩展；策略通常是在单一上下文里选择可互换的算法。两者结构相似，先看要解决的是结构扩张还是算法切换。
- 只有确实出现“两个维度独立增长”时才拆桥；只有一个实现或两个维度根本不变时，会平白增加间接层。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.2.structural-patterns/10.7.2.2.bridge-pattern.html>
