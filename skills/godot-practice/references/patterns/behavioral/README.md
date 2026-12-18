# 行为型模式：让对象协作，而不是互相纠缠

行为型模式关注对象之间如何分配职责、通信与变化：谁处理请求、算法如何切换、状态如何驱动行为、如何遍历/撤销/通知。先看 Godot 的 `signal`、`Callable`、状态和生命周期能力；它们能直接解决时，不必手写观察者或命令类。

| 模式 | 一句话 | 打开 |
|---|---|---|
| 责任链 Chain of Responsibility | 多个处理者依次尝试，直到有人处理请求 | [责任链](chain-of-responsibility.md) |
| 命令 Command | 把请求封装成对象，支持排队、日志、撤销 | [命令](command.md) |
| 解释器 Interpreter | 用表达式类解释一门小语言的语法 | [解释器](interpreter.md) |
| 迭代器 Iterator | 统一按顺序访问集合，而不暴露内部结构 | [迭代器](iterator.md) |
| 中介者 Mediator | 把多对象间复杂的交互集中到一个协调者 | [中介者](mediator.md) |
| 备忘录 Memento | 在不破坏封装的情况下保存并恢复状态 | [备忘录](memento.md) |
| 观察者 Observer | 一处变化时通知所有订阅者；Godot 首选信号 | [观察者](observer.md) |
| 策略 Strategy | 把可互换的算法封装起来，运行时切换 | [策略](strategy.md) |
| 状态 State | 内部状态变化时，对象的行为和转移也随之改变 | [状态](state.md) |
| 模板方法 Template Method | 父类规定流程骨架，子类实现变化步骤 | [模板方法](template-method.md) |
| 访问者 Visitor | 把作用于稳定元素结构的新操作封装到访问者 | [访问者](visitor.md) |

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.3.behavioral-patterns/>
