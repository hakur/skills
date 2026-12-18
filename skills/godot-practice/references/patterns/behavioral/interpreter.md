# 解释器模式（Interpreter）

> 为一种简单语言定义语法表示，并给出一套解释器来解释符合语法的语句。

## 适用信号

- 需要解析并求值规则表达式、数学公式、过滤条件、简单 DSL 或视觉小说脚本。
- 语法结构可以用表达式树表示，且变化不频繁。
- 例如 `5 + 3` 的抽象语法树：数字是终结符，加法是非终结符。
- 如果是完整编程语言、复杂语法或高性能文本解析，通常用成熟解析器/编译器工具，而不是手写解释器模式。

## 结构

`Expression` 定义 `interpret()`；`TerminalExpression`（如数字/变量）直接得到一个值；`NonTerminalExpression`（如加法）持有左右子表达式并递归求值。通常还需要一个解析器把文本转换成这棵表达式树；模式只覆盖“如何解释”，不自动提供词法/语法解析。

## GDScript 示例

```gdscript
extends Node

class MathExpression:
    func interpret() -> int: return 0

class NumberExpr extends MathExpression:
    var value: int
    func _init(p_value: int) -> void: value = p_value
    func interpret() -> int: return value

class AddExpr extends MathExpression:
    var left: MathExpression
    var right: MathExpression
    func _init(p_left: MathExpression, p_right: MathExpression) -> void:
        left = p_left
        right = p_right
    func interpret() -> int:
        return left.interpret() + right.interpret()

func _ready() -> void:
    var expr := AddExpr.new(NumberExpr.new(5), NumberExpr.new(3))
    print(expr.interpret())  # 8
```

## Godot 落地与边界

- Godot 内置 `Expression` 可以解析并求值简单的数学/表达式字符串；若需求正好是它支持的表达式，先用内置能力，不必手写语法树。
- 解释器模式扩展新运算符=新增表达式类；但每加一种语法/运算符都要配套解析和对所有需要的操作。语法类数量可能快速增长。
- 不要把 `Expression` 用于不可信输入或期待它提供完整沙箱；复杂规则引擎要考虑解析错误、输入长度、递归深度和资源限制。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.3.behavioral-patterns/10.7.3.3.interpreter-pattern.html>
