# 适配器模式（Adapter）

> 将一个类的接口转换成客户端期望的另一个接口，使原本不兼容的类可以协作。

## 适用信号

- 旧系统或第三方库的接口与现有代码不匹配，又不想修改现有调用方或不能改第三方代码。
- 新旧 API、不同数据格式、GDScript 与 C# 边界之间需要转换层。
- 你只需要包装/转换接口，不想改被适配类本身。

## 结构

`Target` 是客户端期望的接口；`Adaptee` 是已有但接口不合的类；`Adapter` 实现 `Target`，在内部持有 `Adaptee`，把调用翻译过去。适配器只翻译，不改变对方的业务语义。

## GDScript 示例

假设旧钱包只提供“金币查询/消费”，新代码依赖 `Currency` 的“余额/支付”接口：

```gdscript
extends Node

class Currency:
    func balance() -> int: return 0
    func spend(_amount: int) -> bool: return false

class LegacyWallet:
    var coins := 30
    func get_coin_count() -> int: return coins
    func spend_coins(amount: int) -> bool:
        if coins < amount:
            return false
        coins -= amount
        return true

class LegacyWalletAdapter extends Currency:
    var _wallet: LegacyWallet

    func _init(wallet: LegacyWallet) -> void:
        _wallet = wallet

    func balance() -> int:
        return _wallet.get_coin_count()

    func spend(amount: int) -> bool:
        return _wallet.spend_coins(amount)

func _ready() -> void:
    var wallet := LegacyWallet.new()
    var currency: Currency = LegacyWalletAdapter.new(wallet)
    print(currency.balance(), currency.spend(10), currency.balance())  # 30 true 20
```

如果跨语言调用已有对应绑定，也可以用适配器把对方的方法/属性包装成当前语言期望的接口；确认热路径的转换成本，核心逻辑不要处处做多次无意义包装。

## 与相邻模式的区别

- **适配器 vs 装饰器**：适配器改变对外接口让两边能接上；装饰器保持同一个接口并叠加功能。
- **适配器 vs 外观**：适配器对准一个已有接口；外观是为整个复杂子系统设计一个简化新入口。
- **适配器 vs 桥接**：适配器常在事后兼容既有接口；桥接通常在设计中主动拆开两个会独立变化的部分。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.2.structural-patterns/10.7.2.1.adapter-pattern.html>
