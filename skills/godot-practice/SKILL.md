---
name: godot-practice
description: >-
  面向 Godot 4 / GDScript 的面向对象设计实践。用于设计新模块、重构大类、降低耦合、在继承与组合间取舍、审查职责与依赖，以及按问题选择 GoF 创建型、结构型或行为型设计模式。适用于 GDScript、Godot 架构、SOLID、单一职责、开闭原则、依赖倒置、观察者模式等任务。先读本文件，按需加载 references 中的主题。
---

# Godot GDScript 设计实践

这里只做导航；细节放在 `references/`，不要一次全读。

## 工作流

1. **先诊断，不要先套模式。** 说清要解决的问题、会变化的部分和已有约束，优先最小改动。
2. **用原则筛选方向。** 从[设计原则总览](references/principles/README.md)找对应原则，只读命中的那一篇。
3. **仍需要模式时再选型。** 从[设计模式总览与选型](references/patterns/README.md)按症状找模式，只读相关的一篇，并一起看误用边界。
4. **按 Godot 的方式落地。** 先看引擎已有能力：节点树天然是组合结构，`signal` 是观察者的首选，Autoload 可承担进程级单例，`PackedScene.instantiate()` 与 Resource 可承担创建。模式只补引擎能力不够的地方。
5. **验证最小改动。** 检查子类能否替换基类，单测或最小场景能否通过；如果只增加了层级却没解决具体变化，退回更简单的写法。

## 不变量

- 组合优先于继承：可变能力做成组件或 Resource；继承只表达稳定、可替换的“是一个”关系。
- 依赖抽象，不依赖具体实现；抽象边界只放在真正会变化的地方，不要为每个类造接口。
- 职责集中、契约小；不要用“万能 Manager”或全局可变状态代替设计。
- 示例是教学骨架，接入时用项目已有类型、场景、资源和测试替换占位内容。

## 按需入口

- [设计原则索引：SRP、OCP、LSP、ISP、DIP、迪米特法则、组合优于继承](references/principles/README.md)
- [设计模式选型与总览：先按症状找，再打开单个模式](references/patterns/README.md)
  - [创建型：怎么创建对象](references/patterns/creational/README.md)
  - [结构型：如何组织对象与接口](references/patterns/structural/README.md)
  - [行为型：对象之间如何协作](references/patterns/behavioral/README.md)
