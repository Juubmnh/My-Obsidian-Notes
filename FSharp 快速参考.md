###### 基本数据类型
- \[\<Literal>] （编译时常量）
- infinity

###### 字符串
- <variable_name>: byte\[] = "<string_value>"B（ASCII 字符串）

###### 绑定
- let
- val
- mutable
- member
- member val
- do
- use \<ptr> = fixed \<expression>

###### 函数
- rec、\[\<TailCall>]
- and（相互递归）
- fun（lambda 表达式）
- |>
- >>、<<
- inline、\[\<InlineIfLambda>] *内联函数可以具有静态解析的类型参数*
- 可选参数（?\<param>）

###### 流程控制
- if ... then ... elif ... then ... else ...
- for ... in ... do ...
- for ... to/downto ... do ...
- while ... do ...

###### 模式匹配
- match \<expression> with | \<pattern> \[when_condition] -> <result_expression>
- 常量模式
- 标识符模式（Some/None、命名字段）*用分号分隔提取字段*
- 变量模式
- as 模式
- OR 模式（|）
- AND 模式（&）
- Cons 模式（head :: tail :: rest）
- 列表模式（\[ \_; \_; _ ]）
- 数组模式（\[| \_; \_; _ |]）
- 带圆括号模式
- 元组模式
- 记录模式
- 通配符模式
- 具有（编译时）类型注释的模式
- （运行时）类型测试模式（:? \<type> as \<identifier>）
- Null 模式（null、Null、NonNull、NonNullQuick）
- Nameof 模式
- guard 子句（when）*当保护覆盖联合模式时，防护将应用于所有模式*
- 活动模式（香蕉夹）
- 部分活动模式 (|\<pattern>|\_|) *部分活动模式返回 Some () 或 true 表示匹配*
- 参数化单例活动模式（\<params> \<match>）
- \[<return: Struct>] ... -> ValueSome \<value> ... -> ValueNone
- 空活动模式

###### 异常处理
- exception \<exception-type> of \<argument-type>
- try \<expression> with | \<pattern> \[when_condition] -> <result_expression>
- try \<expression1> finally \<expression2>
- use \<value> = \<expression>
- using \<expression>  \<function-or-lambda>
- raise \<expression>
- reraise
- failwith \<error-message-string>
- invalidArg \<parameter-name> \<error-message-string>
- assert \<condition>

###### 类型推理

- type \[accessibility-modifier] \<type-abbreviation> = \<type-name>
- op_Explicit、op_Implicit
- \<base> : <base_type> = upcast \<derived>
- \<base> = \<derived> :> <base_type>
- \<derived> : <derived_type> = downcast \<base>
- \<derived> = \<base> :> <derived_type>
- 'T、\^a
- 类型约束（:>）
- Null 约束
- 显式成员约束 *用逗号分隔*
- 构造函数约束（new）
- 值/引用类型约束 （struct/not struct）
- 枚举类型约束（enum<value_type>）
- 委托约束（delegate<arg1 * arg2 * ... , result>）
- 比较约束
- 非托管约束（unmanaged）
- or、and
- 可变类型 (\#\<type>)
- \[\<Measure>] type \<unit-name> \[ = \<measure> ]
- inref、outref、byref

###### 元组
- \[struct](element, ... , element) *不可隐式转换*
- fst、snd
- Option、ValueOption、Result

###### 集合
- seq { start ... step ... end }
- seq { for ... yield ... }、seq { for ... -> ... }
- seq { for ... yield! ... }
- type Ref<'a> = { mutable contents: 'a }

###### 记录
- 复制和更新表达式（{ }、{| |}）
```f#
[ attributes ]
type [accessibility-modifier] typename =
    [accessibility-modifier] { 
        [ mutable ] label1 : type1;
        [ mutable ] label2 : type2;
        ... 
    }
    [ member-list ]
```

###### 可区分联合
- .Is* 属性
```f#
[ attributes ]
type [accessibility-modifier] type-name =
    | case-identifier1 [of [ fieldname1 : ] type1 [ * [ fieldname2 : ] type2 ...]
    | case-identifier2 [of [ fieldname3 : ]type3 [ * [ fieldname4 : ] type4 ...]

    [ member-list ]
```

###### 类
```f#
// Class definition:
type [access-modifier] type-name [type-params] [access-modifier] ( parameter-list ) [ as identifier ] =
[ class ]
[ inherit base-type-name(base-constructor-args) ]
[ let-bindings ]
[ do-bindings ]
member-list
new() [ as identifier ] = type-name [type-params] then ...
...
[ end ]

// Mutually recursive class definitions:
type [access-modifier] type-name1 ...
and [access-modifier] type-name2 ...
...

// Interface declaration:
[ attributes ]
type [accessibility-modifier] interface-name =
    [ interface ]     [ inherit base-interface-name ...]
    abstract member1 : [ argument-types1 -> ] return-type1
    abstract member2 : [ argument-types2 -> ] return-type2
    ...
[ end ]

// Implementing, inside a class type definition:
interface interface-name with
    member self-identifier.member1argument-list = method-body1
    member self-identifier.member2argument-list = method-body2

// Implementing, by using an object expression:
[ attributes ]
let class-name (argument-list) =
    { new interface-name with
        member self-identifier.member1argument-list = method-body1
        member self-identifier.member2argument-list = method-body2
        [ base-interface-definitions ]
    }
    member-list

// Indexed property that can be read and written to
member self-identifier.Item
    with get(index-values) =
        get-member-body
    and set index-values values-to-set =
        set-member-body

// Indexed property can only be read
member self-identifier.Item
    with get(index-values) =
        get-member-body

// Indexed property that can only be set
member self-identifier.Item
    with set index-values values-to-set =
        set-member-body

// Overloading an operator as a class or record member.
static member (operator-symbols) (parameter-list) =
    method-body
// Overloading an operator at the global level
let [inline] (operator-symbols) parameter-list = function-body

// Intrinsic and optional extensions
type typename with
    member self-identifier.member-name =
        body
    ...

// Extension methods
[<Extension>]
type Extensions() =
    [<Extension>]
    static member extension-name (ty: typename, [args]) =
        body
    ...

// Abstract class syntax.
[<AbstractClass>]
type [ accessibility-modifier ] abstract-class-name =
[ inherit base-class-or-interface-name ]
[ abstract-member-declarations-and-member-definitions ]

// Abstract member syntax.
abstract member [method-name] : [type]
default [self-identifier].[method-name] [argument-list] = [method-body]
```

###### 结构
```f#
[ attributes ]
type [accessibility-modifier] type-name =
    struct
        type-definition-elements-and-members
    end

[ attributes ]
[<[IsByRefLike;] [IsReadOnly;] Struct>]
type [accessibility-modifier] type-name =
    type-definition-elements-and-members
```

###### 计算表达式
- seq、async、task、backgroundTask、lazy
```f#
expr { let! ... }
expr { and! ... }
expr { do! ... }
expr { yield ... }
expr { yield! ... }
expr { return ... }
expr { return! ... }
expr { match! ... }
```

###### 查询表达式
- query

###### 事件
- type \<delegate-typename> = delegate of \<type1> -> \<type2>

###### 外部函数
```f#
[<DllImport( arguments )>]
extern declaration
```