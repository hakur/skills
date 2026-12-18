# 迪米特法则（LoD，最少知识原则）

> 一个对象应尽可能少地了解其他对象的内部细节，只和直接协作者交互。

## 什么时候先想到它

- 出现 `player.get_weapon().get_ammo().decrease()` 这种一路穿过别人的链。
- 一个调用方知道三层对象的内部结构，中间任一层改动都会波及它。
- 为了扣一颗子弹，外部要直接修改“弹药”对象。

## 怎么做

- 让对象把自己的行为封装成有意图的方法，调用方说“开火”，不负责拆解内部步骤。
- 只调用自己的方法、直接持有的字段，以及方法参数等直接朋友提供的方法；不要伸手到朋友的朋友。
- 这是设计指南，不是“禁止任何点号链”。`Vector2` 等值对象的链式运算、Builder 的有意 fluent API 不是问题；要警惕的是泄露内部对象图。
- Godot 的 `get_parent().get_parent()` 这类硬路径也属于穿透结构，尽量用信号、接口或依赖注入替代。

## 示例

外部只调用 `player.fire()`；武器和弹药的内部动作由各自封装：

```gdscript
class Ammo:
    var count := 10
    func decrease() -> void:
        count -= 1

class Weapon:
    var _ammo := Ammo.new()
    func use() -> void:
        _ammo.decrease()

class Player:
    var _weapon := Weapon.new()
    func fire() -> void:
        _weapon.use()

func fire_once(player: Player) -> void:
    player.fire()  # 不去管 weapon 或 ammo 的内部细节
```

如果外部确实需要“剩余弹药”用于显示，让 `Player` 暴露只读查询或变更通知（如信号），而不是把 `_weapon._ammo.count` 公开给它。

## Godot 落地与边界

- 把高频跨层操作提炼成直接协作者上的方法，减少对内部字段的访问。
- 不是所有 getter 都不好：对公共数据暴露必要的只读查询是接口的一部分；问题在于强迫调用方理解并操纵内部结构。
- 过度包装也会产生大量搬运方法；仅当内部结构复杂、可能变化或值得隐藏时，加这层封装。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.6.design-principles/10.6.6.law-of-demeter.html>
