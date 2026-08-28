本文法不同于一般的英语语法，采用静态类型编程的思想，独特地阐释了一些英语概念。这些内容并非全都有语言学依据，大部分由作者创意性地定义与解释，可能与实际情况有很大出入。但是，相信了解了该文法的核心思想，将会对语言的学习与理解有进一步提升。

# 基本概念
我们将在这里规定一些本书用到的特殊用语。

> [!hint] 屈折基
> 一个词经过多个屈折变化形成的屈折词（组），分为助动变化、情态变化、否定变化

例如，starve 经过 -ing、not、be 变化屈折为 be not starving，stole 经过 -n、be、might 变化屈折为 might be stolen。

一个词除去屈折基的部分，指的是将用这些变化生成一个语义限制最少的动词性词组。例如，-ed 生成 done，could 生成 could 本身。

> [!hint] 原型
> 原型是指一个词除去其屈折辞（基）

在英语中，只有动词有屈折，它们的原型就是动词的一般现在时。我们规定没有屈折的成分的原型就是成分本身。

> [!hint] 系动词 Linking Verb
> 系动词是满足以下两个条件的动词：
> 1. $subject\ verb\langle N\rangle\ noun\Rightarrow\exists tense:\ subject=noun$
> 2. $subject\ verb\langle Adj\rangle\ attribute\Rightarrow\exists tense:\ subject=attribute\ subject$

不难验证，be 动词、变化动词、感官动词、持续动词都是系动词。

> [!hint] 价 Valency
> 价表示一个词加入完整句子中所需要的成分数量，价记作 $\operatorname{Val}(word)$，成价成分记作 $\langle argument\rangle$，一个词可以有多种成价组合

Prep. 一般为 1 价。Vi. 为 1 价，单宾语 Vt. 为 2 价，双宾语 Vt. 为 3 价。
动词的被动语态存在的充要条件是 $\operatorname{Val}(verb)>1$，且 $\operatorname{Val}(verb^P)=\operatorname{Val}(verb)-1$.

> [!hint] 槽 Slot
> 槽表示一个结构预留出来的位置，记作 $[slot]$

举例来说，SV 结构有 2 个槽，SVO 结构有 3 个槽，SVOC 结构有 4 个槽，等等。