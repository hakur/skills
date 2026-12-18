# 代理模式（Proxy）

> 为真实对象提供一个代理，以控制对它的访问，可在访问前后加入懒加载、缓存、权限或日志。

## 适用信号

- 资源/远程服务创建或加载成本高，希望第一次用到时才加载，后续复用缓存。
- 访问前需要权限验证、限流、日志、计时等控制。
- 想让调用方保持相同接口、不知道背后是不是真实对象。

## 结构

`Subject` 定义公共接口；`RealSubject` 执行真正业务；`Proxy` 持有（或延迟创建）`RealSubject`，在把请求转给它之前/之后做控制。客户端只依赖 `Subject`。

## GDScript 示例

```gdscript
extends Node

class ImageLoader:
    func load_image(_path: String) -> Texture2D: return null

class RealImageLoader extends ImageLoader:
    func load_image(path: String) -> Texture2D:
        print("正在加载图片：%s" % path)
        return load(path) as Texture2D

class ImageLoaderProxy extends ImageLoader:
    var _real := RealImageLoader.new()
    var _cache: Dictionary = {}

    func load_image(path: String) -> Texture2D:
        if _cache.has(path):
            return _cache[path]
        var texture := _real.load_image(path)
        if texture != null:
            _cache[path] = texture
        return texture

func _ready() -> void:
    var proxy := ImageLoaderProxy.new()
    var first := proxy.load_image("res://icon.svg")  # 首次：真实加载
    var second := proxy.load_image("res://icon.svg")  # 命中缓存
    print(first == second)  # true
```

## Godot 落地与边界

- Godot 的 `ResourceLoader` 本身会缓存已加载资源；对于频繁请求、权限、远程/异步资源或想控制生命期时，代理才有额外价值。异步加载可用 `ResourceLoader.load_threaded_request()` 等内置机制。
- 手动缓存会持有强引用，注意可释放资源和内存上限；加载失败时不要把空结果当命中。
- 与**装饰器**区分：代理关心控制访问和生命周期；装饰器关心叠加职责。与**外观**区分：代理对单个主体保持同一接口；外观简化整个子系统。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.2.structural-patterns/10.7.2.4.proxy-pattern.html>
