# 外观模式（Facade）

> 为复杂子系统提供一个统一、简单的入口，让调用方不必理解内部的多个对象和步骤。

## 适用信号

- 启动游戏需要按顺序协调存档、界面、音频、场景等多个子系统，外面不想学这些细节。
- 一个子系统内部协作复杂，只想暴露少量高层 API（如“开始游戏”“退出到标题”）。
- 希望降低调用方与子系统内部的耦合，但不要求改变子系统内部。
- 如果一个类已经职责过多，不应拿“外观”当借口把它变成什么都做的上帝对象。

## 结构

`Facade` 持有或创建所需子系统，暴露简化方法，把请求编排并委托给对应子系统；`Subsystem` 各司其职，不依赖外观。调用方只认识 Facade。

## GDScript 示例

```gdscript
extends Node

class SaveSystem:
    func load_data() -> void: print("正在加载存档...")

class UIModule:
    func init_ui() -> void: print("初始化 UI 界面...")

class AudioManager:
    func play_bgm() -> void: print("播放背景音乐...")

class GameLauncher:
    var _save := SaveSystem.new()
    var _ui := UIModule.new()
    var _audio := AudioManager.new()

    func start_game() -> void:
        print("游戏正在启动...")
        _save.load_data()
        _ui.init_ui()
        _audio.play_bgm()
        print("启动完成！")

func _ready() -> void:
    var launcher := GameLauncher.new()
    launcher.start_game()
```

## 与相邻模式的区别

- **外观 vs 中介者**：外观是调用方到子系统的单向简化入口，子系统不一定知道外观；中介者让同事对象通过它相互通信，并在其中集中协调双向关系。
- **外观 vs 适配器**：适配器让一个已有接口适配另一套接口；外观是为整个子系统提供更方便的新高层接口。
- **外观 vs 命令**：外观通常同步地委托多个调用；命令把单个请求封装成可排队/撤销的对象。

## Godot 落地与边界

- 场景入口脚本、启动流程对象、Autoload 服务都可充当外观，但应只负责编排，实际工作留给各子系统。
- 不要把游戏规则都写进 Facade；它应薄而稳定，必要时通过信号或参数让子系统协作。
- 外观不会自动消除子系统之间的依赖，也不适合作为唯一允许访问子系统的教条限制。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.2.structural-patterns/10.7.2.5.facade-pattern.html>
