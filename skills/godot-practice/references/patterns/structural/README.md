# 结构型模式：把小部件组织成灵活的大结构

结构型模式关注类与对象如何组合、连接和共享，让系统易用、低耦合、可增删换装。Godot 的节点树、Resource 和场景实例化已经提供了组合和共享能力，先看引擎手段，再选模式。

| 模式 | 一句话 | 打开 |
|---|---|---|
| 适配器 Adapter | 把不兼容的接口转换成调用方期望的接口 | [适配器](adapter.md) |
| 桥接 Bridge | 分离抽象与实现，让两者独立变化 | [桥接](bridge.md) |
| 装饰器 Decorator | 保持接口不变，动态包裹并叠加职责 | [装饰器](decorator.md) |
| 代理 Proxy | 用同一接口的对象控制对真实对象的访问 | [代理](proxy.md) |
| 外观 Facade | 用统一简单入口屏蔽复杂子系统 | [外观](facade.md) |
| 享元 Flyweight | 共享不可变数据，分离外部状态以省内存 | [享元](flyweight.md) |
| 组合 Composite | 用树形结构统一处理单个对象与整体 | [组合](composite.md) |

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.2.structural-patterns/>
