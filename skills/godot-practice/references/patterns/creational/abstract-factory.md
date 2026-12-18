# 抽象工厂模式（Abstract Factory）

> 提供接口来创建一系列相关或相互依赖的对象，而不指定具体类。

## 适用信号

- 一次需要一整套配套产品，而不是一个孤立产品。
- 多套风格/阵营/主题各自成套，混用会不协调。
- 例如同一 UI 主题下的按钮和窗口、同一阵营的士兵与建筑、同一关卡风格的背景与敌人。
- 如果只是创建一个产品，用工厂方法/简单工厂就够；如果只关心创建单个对象，不该升级成抽象工厂。

## 结构

抽象产品（如 `StyleButton`、`StyleWindow`）→ 各主题的具体产品族；抽象工厂 `ThemeFactory` 声明一组创建方法 → `ForestFactory`、`DesertFactory` 分别产出配套的一整族产品。新增主题只需新增一个完整工厂族；新增产品种类则要改所有工厂，这是它的主要代价。

## GDScript 示例

```gdscript
extends Node

class StyleButton:
    func click() -> void: pass

class StyleWindow:
    func open() -> void: pass

class ForestButton extends StyleButton:
    func click() -> void: print("森林风格按钮被点击！")

class ForestWindow extends StyleWindow:
    func open() -> void: print("森林风格窗口打开！")

class DesertButton extends StyleButton:
    func click() -> void: print("沙漠风格按钮被点击！")

class DesertWindow extends StyleWindow:
    func open() -> void: print("沙漠风格窗口打开！")

class ThemeFactory:
    func create_button() -> StyleButton: return null
    func create_window() -> StyleWindow: return null

class ForestFactory extends ThemeFactory:
    func create_button() -> StyleButton: return ForestButton.new()
    func create_window() -> StyleWindow: return ForestWindow.new()

class DesertFactory extends ThemeFactory:
    func create_button() -> StyleButton: return DesertButton.new()
    func create_window() -> StyleWindow: return DesertWindow.new()

func _ready() -> void:
    var factory: ThemeFactory = ForestFactory.new()
    var button := factory.create_button()
    var window := factory.create_window()
    button.click()
    window.open()
```

## Godot 落地与边界

- 当产品本身就是节点/资源时，可让具体工厂返回配套的 `PackedScene` 实例或预载 Resource；保证调用方始终使用抽象产品类型。
- Godot 的 `Theme` 资源可统一控件外观；只有当创建过程本身也很复杂、需要多个配套工厂时，抽象工厂才更有价值。
- 代入新“产品种类”会牵动所有工厂族，因此它适合产品结构稳定、家族经常切换的场景。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.1.creational-patterns/10.7.1.3.abstract-factory.html>
