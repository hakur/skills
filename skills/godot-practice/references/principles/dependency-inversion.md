# 依赖倒置原则（DIP）

> 高层模块不依赖低层模块的具体实现，两者都依赖抽象；抽象不依赖细节，细节依赖抽象。

## 什么时候先想到它

- 核心玩法直接创建/调用音频、输入、存档、渲染等易变细节，换实现就要改核心。
- 单元测试必须启动真实场景、真实音频设备或服务器才能跑。
- 高层知道 `Mp3Player` 这个具体类，而它其实只关心“能播放”。

## 怎么做

- 在会变化的边界定义抽象（抽象基类或小接口），高层只持有抽象并调用其方法。
- 具体实现继承/实现抽象后，在组合根（入口、场景装配处）注入高层；不在高层里 `new` 具体低层。
- 只对真正需要替换或隔离测试的外部细节倒置；数据结构、内部纯算法不需要为每个都造接口。

## 示例

`AnimalFeeder` 不认识 `Cat` 或 `Dog`，只依赖抽象 `Animal`；具体动物从构造函数注入：

```gdscript
extends Node

class Animal:
    func eat() -> void: pass

class Cat extends Animal:
    func eat() -> void: print("猫猫在吃鱼")

class Dog extends Animal:
    func eat() -> void: print("狗狗在吃骨头")

class AnimalFeeder:
    var _animal: Animal

    func _init(animal: Animal) -> void:
        _animal = animal

    func feed() -> void:
        _animal.eat()

func _ready() -> void:
    AnimalFeeder.new(Cat.new()).feed()
```

同样的思路可以用于音频：`GameManager` 只依赖抽象的“音频后端”，MP3、OGG 或静音实现可以互相替换。

## Godot 落地与边界

- Godot 4.5+ 可用 `@abstract` 表达抽象；较低版本用普通基类的方法占位或鸭子类型，后者会失去一部分静态检查。
- 通过 `_init`、`setup()` 或场景装配处传入依赖；Autoload 直接全局取用会把依赖藏起来，降低可替换性与可测试性。
- “依赖倒置”不是“每个对象都必须有接口”。只在具体实现会变化、需要替换或隔离测试的地方设抽象。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.6.design-principles/10.6.5.dependency-inversion-principle.html>
