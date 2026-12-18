# 创建型模式：把“怎么造”与“拿来用”分开

创建型模式封装对象创建，让创建过程可控、可扩展，避免调用方到处硬编码 `new` / `instantiate()` 和具体类型。在 Godot 中，场景实例化（`PackedScene.instantiate()`）和 Resource 配置已经是常用的创建手段；只有具体创建逻辑仍在反复变化时，才需要再包一层工厂或建造者。

| 模式 | 一句话 | 打开 |
|---|---|---|
| 单例 Singleton | 全局仅一个实例并提供访问点；Godot 中优先 Autoload | [单例](singleton.md) |
| 工厂方法 Factory Method | 由子类或专用工厂决定实例化哪个产品 | [工厂方法](factory-method.md) |
| 抽象工厂 Abstract Factory | 创建一族相关或相互依赖的产品 | [抽象工厂](abstract-factory.md) |
| 建造者 Builder | 把复杂对象的逐步构造过程独立出来 | [建造者](builder.md) |
| 原型 Prototype | 复制现有原型来创建新对象 | [原型](prototype.md) |

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.1.creational-patterns/>
