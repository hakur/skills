# 单例模式（Singleton）

> 确保一个类在全局只有一个实例，并提供统一的访问方式。

## 适用信号

- 全局确实只需要一份的东西：配置入口、音频调度、进程级状态。
- 例如 `ConfigManager`、`SoundManager`、`GameManager`、`UIManager`；关键是“唯一”和“全局访问”都有实际需求。

## 结构

传统写法用私有静态字段保存实例、禁止外部构造，再提供公开的静态访问点。但 Godot 中大多数场景会直接使用 **Autoload**：项目设置把它注册为全局节点，引擎只创建一个实例，访问方便且符合节点生命周期。

## GDScript 示例（Godot 惯用写法）

```gdscript
# audio_director.gd
# 在“项目设置 → 全局 → 自动加载”中注册为 AudioDirector。
extends Node

var _music: AudioStreamPlayer

func _ready() -> void:
    _music = AudioStreamPlayer.new()
    add_child(_music)

func play_music(stream: AudioStream) -> void:
    _music.stream = stream
    _music.play()

# 其他脚本中直接使用全局单例名：
# AudioDirector.play_music(stream)
```

纯普通类也可以用 `static var` 保存唯一实例，但那要自己管理初始化；在需要节点生命周期、场景子节点或 `_ready()` 时，Autoload 更自然。普通类的静态单例通常只作为传统写法参考。

## 代价与边界

- 单例本质上可能变成全局可变状态：依赖隐藏在调用处，测试互相污染，生命周期不易追踪。
- 优先通过参数/构造器传递依赖；如果确实不得不用全局入口，让接口尽量窄，避免把它当服务定位器。
- 有多个实例并存的需求时不要用单例；Set 为 Autoload 前确认全局名唯一，并避免依赖自动加载初始化顺序。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.1.creational-patterns/10.7.1.1.singleton-pattern.html>
