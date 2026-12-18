# 访问者模式（Visitor）

> 把作用于一组对象的新操作集中到独立的访问者对象中，让你在不修改元素类的情况下添加操作。

## 适用信号

- 对象结构稳定（元素种类很少变），但针对它的操作经常增加：打印、统计、序列化、编译检查等。
- 不想为每个新操作都去改每个元素类。
- 例如 AST 节点、稳定文档结构、复杂场景对象的多种导出/检查。
- 如果元素类型经常新增，或者只有一两个简单操作，用多态方法或类型匹配可能更简单；访问者会让每个新元素类型牵动所有访问者。

## 结构

`Element` 定义 `accept(visitor)`；每个 `ConcreteElement` 将调用转给访问者对应的方法（如 `visit_file(this)`，这就是双重分派）；`Visitor` 定义针对每种元素的访问方法；`ConcreteVisitor` 实现新操作。新增操作=新增一个 Visitor；新增元素类型=要扩展全部 Visitor。

## GDScript 示例

```gdscript
extends Node

class Visitor:
    func visit_file(_file) -> void: pass
    func visit_folder(_folder) -> void: pass

class Element:
    func accept(_visitor: Visitor) -> void: pass

class FileElement extends Element:
    var name := "file.txt"
    func accept(visitor: Visitor) -> void:
        visitor.visit_file(self)

class FolderElement extends Element:
    var name := "documents"
    func accept(visitor: Visitor) -> void:
        visitor.visit_folder(self)

class PrintVisitor extends Visitor:
    func visit_file(file) -> void: print("访问文件: ", file.name)
    func visit_folder(folder) -> void: print("访问文件夹: ", folder.name)

func _ready() -> void:
    var elements: Array = [FileElement.new(), FolderElement.new()]
    var visitor := PrintVisitor.new()
    for element in elements:
        element.accept(visitor)
```

## Godot 落地与边界

- GDScript 没有函数重载，访问者接口按元素类型使用不同方法名（`visit_file`、`visit_folder`）或在一个方法里按类型分支；失去的是静态重载检查，所以 `accept` 与 visitor 必须约定方法名一致。
- 常见替代是 `if element is Enemy` / `match` 或给元素加多态方法。若操作比结构更稳定，直接多态更好；访问者是“数据结构稳定、操作易增”时的权衡。
- 避免为了形式把简单遍历函数改成一组访问者类；先数一数是否真有很多操作需要共用稳定结构。

<https://godothub.com/oss/gdscript-tutorial/10.object-oriented-intro/10.7.design-patterns/10.7.3.behavioral-patterns/10.7.3.11.visitor-pattern.html>
