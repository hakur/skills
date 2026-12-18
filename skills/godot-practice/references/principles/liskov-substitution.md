# 里氏替换原则（LSP）

> 所有引用基类的地方，都必须能透明地使用其子类，而不破坏调用方依赖的行为契约。

## 什么时候先想到它

- 某个子类重写了方法却抛出错误、什么都不做，保证不了基类承诺的事。
- 调用方不得不写 `if object is Merchant` 来避开“不能攻击的特殊角色”。
- 为了复用几行代码，把事实上不是同一种东西的类强行塞进继承树。

## 怎么做

- 继承表达“是一个”且能替代基类，不只是“能共享代码”。基类承诺了 `attack()`，任何可替换子类都应完成有意义的攻击。
- 看的是语义契约，不只是方法签名相同：`Warrior`、`Mage` 都可以在 `battle(Character)` 里被调用，`Merchant` 不能攻击就不该继承该基类。
- 无法替代时先缩小基类，再用组合/组件提供能力；GDScript 没有接口和多继承，不能照搬“实现多个接口”。
- 如果调用方只依赖契约，不依赖某个具体子类的额外行为，替换才是安全的。

## 示例

`Character` 承诺所有角色都能移动和攻击；`Warrior` 与 `Mage` 各自用不同方式满足契约：

```gdscript
class Character:
    func move() -> void:
        print("Character moves.")
    func attack() -> void:
        print("Character attacks.")

class Warrior extends Character:
    func attack() -> void:
        print("Warrior slashes with sword!")

class Mage extends Character:
    func attack() -> void:
        print("Mage casts Fireball!")

func battle(character: Character) -> void:
    character.move()
    character.attack()
```

反例是让不能攻击的商人继承 `Character`，在 `attack()` 里报错。即使语法允许，它也无法替换进 `battle()`。应把商人的移动能力与可攻击角色的契约分开，用 `MoveComponent` 和 `AttackComponent` 按需组合。

## Godot 落地与边界

- Godot 4.5+ 可用 `@abstract` 标明无法直接使用的基类契约；较低版本可用普通基类或鸭子类型，但静态约束会更弱。
- 节点类型继承也算契约；不要用临时 `push_error()` 或空实现敷衍基类承诺。
- 不要求日志文字、性能等所有细节完全相同，但可观察结果和异常语义不能违背调用方合理预期。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.6.design-principles/10.6.3.liskov-substitution-principle.html>
