# 装饰器模式（Decorator）

> 不修改对象本身，而是用相同接口的包装对象在运行时叠加职责。

## 适用信号

- 基础类已经稳定，不想为“可选功能的各种组合”派生大量子类。
- 想运行时添加或移除功能，并保持调用方使用的接口不变。
- 例如通知渠道叠加短信/微信、攻击加成叠加增益、数据流包装加密/压缩。

## 结构

`Component` 定义统一接口；`ConcreteComponent` 提供基础行为；`Decorator` 持有另一个 `Component` 并实现相同接口；`ConcreteDecorator` 在委托前后添加自己的逻辑。层层包装按调用顺序执行。

## GDScript 示例

```gdscript
extends Node

class Notifier:
    func send(_message: String) -> void: pass

class EmailNotifier extends Notifier:
    func send(message: String) -> void:
        print("发送邮件: %s" % message)

class NotifierDecorator extends Notifier:
    var _inner: Notifier
    func _init(inner: Notifier) -> void:
        _inner = inner
    func send(message: String) -> void:
        _inner.send(message)

class SmsNotifier extends NotifierDecorator:
    func send(message: String) -> void:
        super.send(message)
        print("发送短信: %s" % message)

class WeChatNotifier extends NotifierDecorator:
    func send(message: String) -> void:
        super.send(message)
        print("发送微信: %s" % message)

func _ready() -> void:
    var notifier: Notifier = EmailNotifier.new()
    notifier = SmsNotifier.new(notifier)
    notifier = WeChatNotifier.new(notifier)
    notifier.send("hello")  # 邮件 → 短信 → 微信
```

## 与相邻模式的区别

- **装饰器 vs 代理**：装饰器特意叠加职责，可以叠很多层；代理通常控制对真实主体的访问（懒加载、缓存、鉴权），两者都保持同一接口。
- **装饰器 vs 适配器**：适配器转换接口；装饰器保持接口。
- **装饰器 vs 继承**：形成的是运行时可变的组合链而非固定子类；代价是对象层次多、调试跳转多，顺序错误也会直接改变结果。

## Godot 落地与边界

- 如果只是一个可选行为且不存在功能组合爆炸，布尔参数或策略组件更简单。
- 对于节点，可用子节点/可叠加的组件实现；纯 GDScript 对象间可用接口式基类。包装链的释放/信号转发要明确由谁负责。
- 组合顺序最好显式且可测试，例如“基础 → 短信 → 微信”；不要靠隐式全局顺序。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.2.structural-patterns/10.7.2.3.decorator-pattern.html>
