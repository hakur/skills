# 单一职责原则（SRP）

> 一个类只应有一个引起它变化的原因，只对一类职责负责。

## 什么时候先想到它

- 一个 `Manager` 同时处理存档、切场景、AI、UI，任何需求都可能改它。
- 同一个类里混合了业务规则、显示格式、文件读写或网络连接。
- 测试一个方法要先伪造许多无关的系统。

## 怎么做

- 按“谁会要求修改它”划分职责，而不是按方法数量；一个职责可以自然包含几个紧密相关的方法。
- 让每个类只处理自己想清楚的那块，再通过组合、依赖注入或信号把它们接起来。
- 不要把“单一职责”误读成“每个函数一个类”。过度拆分同样会增加理解成本。

## 示例

起初的 `GameManager` 是“世界管理员”：存档、切场景、敌人 AI、界面更新都放在一起。下面按职责拆开，原来的入口只留协调工作。

```gdscript
extends Node

class SaveManager:
    func save_game() -> void: pass
    func load_game() -> void: pass

class SceneManager:
    func switch_scene() -> void: pass

class EnemyAI:
    func calculate() -> void: pass

class UIManager:
    func update_ui() -> void: pass
```

## Godot 落地与边界

- 存档读写、场景切换、界面显示、敌人决策本来就是不同变化源，通常值得分开。
- 节点脚本负责本节点的行为；跨节点流程交给协调对象或明确的子系统，不要让每个节点都持有全部引用。
- 拆分后仍需有一个地方安排流程；协调者只做编排，不把被拆出的业务又全部塞回来。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.6.design-principles/10.6.1.single-responsibility-principle.html>
