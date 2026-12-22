# The General Arithmetic Operator $`\mathrm{M}(b,n)`$: commutative operations at every integer level and for every real base

**Clayton Ramos Pereira**

Working draft, December 22, 2026. The PDF and LaTeX versions are in `paper/`.

# Abstract

For a real base $`b>0`$, $`b\neq 1`$, we study the family of partial binary operations $`\mathrm{M}(b,n)`$, $`n\in\mathbb{Z}`$, that starts from addition at level $`0`$ and in which the logarithm to base $`b`$ carries each level to the level below. Level $`1`$ is multiplication, level $`2`$ is $`b^{\log_b x\,\log_b y}`$, and level $`-1`$ is $`\log_b(b^x+b^y)`$, which expresses the logarithm of a sum through the logarithms of its terms. For $`b=e`$, and recently for $`b>1`$, this family is known. We treat all bases, including $`0<b<1`$, in one notation, and prove the following. (1) The value in one base determines the value in another base only at the levels $`0`$, $`1`$ and $`2`$. (2) If four consecutive levels exist and give the same value on a pair of real numbers, then both numbers are $`2`$ and $`b=\sqrt2`$. (3) For $`b>1`$ we determine the limit of the operation as $`n\to-\infty`$: it is the larger operand if $`b>e^{1/e}`$, and otherwise the maximum of the two operands and the larger fixed point of $`t\mapsto b^t`$. (4) For $`0<b<1`$, real pairs on which the operation is defined exist at every negative level if and only if $`b\le 1/16`$. (5) On the extended complex numbers, exact neutral elements for the real numbers exist down to level $`-2`$ if $`b>1`$ and down to level $`-3`$ if $`0<b<1`$, and at no lower level. The last result motivates the Marta complex numbers, which keep the rectangular and the polar form of a number together.

**MSC 2020:** 39B12 (primary); 26A18, 33B10 (secondary).

**Keywords:** commutative hyperoperations, iterated logarithm, iterated exponential, log-sum-exp, neutral element, extended complex numbers.

# 1. Introduction

## 1.1. The logarithm of a sum

The logarithm turns a product into a sum: $`\log_b(xy)=\log_b x+\log_b y`$. This work began in 2002 with a question that a mathematics student put to the author: prove that there is, or that there is not, an operation $`*`$ such that

```math
\log_b(x+y)=\log_b x * \log_b y .
\tag{1}
```

In other words, can the logarithm of a sum be computed from the logarithms of its terms alone?

Throughout, a *base* is a real number $`b`$ with $`b>0`$ and $`b\neq 1`$. The answer to the question depends on whether $`*`$ is allowed to depend on the base. If it is not, the answer is negative, and two bases are enough to see it.

**Theorem 1.1.** Let $`k\neq l`$ be bases. There is no binary operation $`*`$ on $`\mathbb{R}`$ that satisfies (1) for all $`x,y>0`$ both with $`b=k`$ and with $`b=l`$.

*Proof.* Take $`x=y=1`$. Since $`\log_b 1=0`$ for every base, (1) gives $`\log_k 2=0*0=\log_l 2`$, that is, $`\ln 2/\ln k=\ln 2/\ln l`$. Hence $`k=l`$, a contradiction. $`\square`$

For example, $`0*0`$ would have to be $`\log_2 2=1`$ and also $`\log_4 2=1/2`$. The contradiction has a clear source: the numbers $`\log_b x`$ and $`\log_b y`$ do not say which base produced them, and an operation that receives only these numbers has lost the base. The way out is an operation that keeps the base as a parameter.

## 1.2. The answer, and the family it belongs to

For real $`x`$ and $`y`$, put

```math
x\mathbin{\mathrm{M}(b,-1)}y=\log_b\bigl(b^x+b^y\bigr).
\tag{2}
```

**Proposition 1.2.** For every base $`b`$ and all $`x,y>0`$,

```math
\log_b(x+y)=\log_b x\mathbin{\mathrm{M}(b,-1)}\log_b y .
\tag{3}
```

*Proof.* With $`X=\log_b x`$ and $`Y=\log_b y`$, the right-hand side is $`\log_b(b^X+b^Y)=\log_b(x+y)`$. $`\square`$

There is no conflict with Theorem 1.1, because $`\mathbin{\mathrm{M}(2,-1)}`$ and $`\mathbin{\mathrm{M}(4,-1)}`$ are different operations: $`0\mathbin{\mathrm{M}(2,-1)}0=1`$ and $`0\mathbin{\mathrm{M}(4,-1)}0=1/2`$. We call (2) the *Marta operation*.

The step that leads from addition to the Marta operation can be repeated. Equation (3) says that the logarithm carries addition to $`\mathbin{\mathrm{M}(b,-1)}`$, just as it carries multiplication to addition. If we ask that the logarithm carry each operation to the one below it,

```math
\log_b\bigl(u\mathbin{\mathrm{M}(b,n)}v\bigr)=\log_b u\mathbin{\mathrm{M}(b,n-1)}\log_b v ,
\tag{4}
```

and that level $`0`$ be addition, we obtain an operation for every integer $`n`$. Level $`1`$ is multiplication, level $`2`$ is $`b^{\log_b x\,\log_b y}`$, and the levels below $`-1`$ are nested logarithms of sums of nested exponentials, for instance

```math
x\mathbin{\mathrm{M}(b,-2)}y=\log_b\log_b\bigl(b^{b^x}+b^{b^y}\bigr).
```

We call $`\mathbin{\mathrm{M}(b,n)}`$ the *General Arithmetic Operator*, or OGA, from its name in Portuguese, *Operador Geral Aritmético*. The letter $`\mathrm{M}`$ honours Marta, the author’s mother.

## 1.3. Related work

The idea of placing addition and multiplication on a ladder of operations joined by the logarithm is more than a century old.

#### Commutative hyperoperations.

Bennett [1] defined the operations of positive level with base $`e`$ by the recurrence (4), and asked whether the level can be made real or complex. Carroll [3] extended the chain, still with base $`e`$, to all integer levels. He proved that every operation of the chain is associative and commutative and distributes over the previous one, and gave the neutral elements of the levels $`-1`$ to $`3`$, with $`-\infty`$ at level $`-1`$. Jaramillo [7] studied the algebraic structure of these hyperoperations and of related sequences, and wrote level $`-1`$ with an arbitrary base in a remark. In three papers from 2026, Heiber [4, 5, 6] studies the family for the bases $`b=e^a`$ with $`a>0`$, that is, $`b>1`$, at all integer levels, with quasi-arithmetic means, branches of the complex logarithm, distributivity between distant levels and an extension to quaternions.

#### Level $`-1`$ in other fields.

With $`b=e`$, the function $`\log(e^x+e^y)`$ is the log-sum-exp function of numerical analysis and machine learning, where it serves as a smooth approximation of the maximum [2]. With a parameter $`h`$, the operation $`h\ln(e^{x/h}+e^{y/h})`$ tends to $`\max(x,y)`$ as $`h\to0^+`$. This is the Maslov dequantization, which joins ordinary arithmetic to max-plus, or tropical, algebra [10]. That limit moves the base and keeps the level. The limit studied in Section 7 moves the level and keeps the base.

#### Iterated exponentials.

The operations of high and low level are built from iterates of $`t\mapsto b^t`$. Their behaviour, with the critical bases $`e^{-e}`$ and $`e^{1/e}`$, is classical; Knoebel [9] gives a survey. Iterates of non-integer order, which Bennett had in mind, lead to functional equations such as $`\varphi(\varphi(x))=e^x`$, which Kneser [8] solved with a real analytic function. We do not treat non-integer levels here.

#### What is not claimed.

We claim no originality for the family $`\mathbin{\mathrm{M}(b,n)}`$ or for its basic properties. For $`b>1`$, the present work coincides with the papers above on the following points:

- the definition and the general formula [1, 3, 6];

- associativity, commutativity and distributivity between adjacent levels [3, 6];

- the neutral and absorbing elements of the first levels, and the fact that the neutral element of one level is the absorbing element of the next [3, 6];

- the real domains of the operations, with neutral elements as endpoints [5];

- the identity $`2\mathbin{\mathrm{M}(\sqrt2,n)}2=4`$ at every level [4, 6].

The coinciding results were obtained independently: the author learned of these papers only in December 2026, while reviewing the literature. Further points of contact are mentioned where they occur. The notation is specific to this work; it is chosen so that all integer levels and all bases, including $`0<b<1`$, can be treated uniformly.

## 1.4. Main results

The following results were not found in the literature we consulted. At most levels, $`\mathbin{\mathrm{M}(b,n)}`$ is not defined for all real operands, so we call a real pair $`(x,y)`$ *admissible* for $`(b,n)`$ if $`x\mathbin{\mathrm{M}(b,n)}y`$ exists as a real number.

The first result concerns the change of base. A *conversion* from $`b`$ to $`k`$ at level $`n`$, on a set of pairs admissible for both bases, is a function $`C`$ with $`x\mathbin{\mathrm{M}(k,n)}y=C\bigl(x\mathbin{\mathrm{M}(b,n)}y\bigr)`$ for all pairs of the set.

**Theorem A** (Section 6)**.** Let $`b\neq k`$ be bases. At levels $`0`$ and $`1`$ the identity is a conversion. At level $`2`$, if $`b`$ and $`k`$ lie on the same side of $`1`$, $`C(t)=t^{\log_k b}`$ is a conversion. At every other integer level there is no conversion on any nonempty open set of pairs admissible for both bases.

The second result says that the identity $`2\mathbin{\mathrm{M}(\sqrt2,n)}2=4`$ is the only one of its kind.

**Theorem B** (Section 7)**.** Let $`b`$ be a base and let $`x`$ and $`y`$ be real. If $`x\mathbin{\mathrm{M}(b,n)}y`$ exists and has the same value at four consecutive integer levels, then $`x=y=2`$ and $`b=\sqrt2`$, and the value is $`4`$ at every integer level.

Three consecutive levels are not enough. With $`x=3`$, $`y=3/2`$ and $`\ln b=\ln x\ln y/\ln(xy)`$, so that $`b=1.3446\ldots`$, the levels $`0`$, $`1`$ and $`2`$ all give $`9/2`$, but level $`3`$ gives $`3.2856\ldots`$

The third result gives the behaviour of the very low levels when $`b>1`$. For $`1<b\le e^{1/e}`$, let $`\beta_b`$ be the larger real fixed point of $`t\mapsto b^t`$, with $`\beta_b=e`$ when $`b=e^{1/e}`$.

**Theorem C** (Section 7)**.** Let $`b>1`$ and let $`x`$ and $`y`$ be real. Then

```math
\lim_{n\to-\infty} x\mathbin{\mathrm{M}(b,n)}y=
  \begin{cases}
    \max(x,y) & \text{if } b>e^{1/e},\\
    \max(x,y,\beta_b) & \text{if } 1<b\le e^{1/e}.
  \end{cases}
```

For $`b=e`$, Carroll [3] stated as probable that this limit is $`\max(x,y)`$. Theorem C confirms it, and shows that the answer changes at the critical base $`e^{1/e}`$.

For $`0<b<1`$ the negative levels behave in another way. From level $`-2`$ on, some pairs are not admissible, and for many bases no pair is admissible from some level on.

**Theorem D** (Section 8)**.** Let $`0<b<1`$, and let $`p`$ be the real number with $`b^p=p`$.

- \(i\) Every negative level has admissible real pairs if and only if $`b\le 1/16`$.

- \(ii\) A single real pair $`(x,y)`$ is admissible at all negative levels if and only if $`x=y=p`$ and $`b\le b^*`$, where $`b^*=c^{1/c}=0.0468\ldots`$ and $`c=0.3463\ldots`$ is the solution in $`(0,1)`$ of $`c^{\,c}=2c`$.

The fifth result concerns neutral elements. On the real numbers, the operation $`\mathbin{\mathrm{M}(b,n)}`$ has a neutral element for every $`n\ge0`$ and for no $`n<0`$. We pass to the set $`\overline{\mathbb{C}}`$ of the points $`a+ci`$ with $`a,c\in[-\infty,+\infty]`$, and define the operation there with the principal logarithm. A *neutral element for the reals* at level $`n`$ is a point $`w`$ of $`\overline{\mathbb{C}}`$ such that $`x\mathbin{\mathrm{M}(b,n)}w=x`$ for every real $`x`$.

**Theorem E** (Section 9)**.** Let $`k\ge1`$ be an integer. In $`\overline{\mathbb{C}}`$ there is a neutral element for the reals at level $`-k`$ if and only if $`k\le2`$, when $`b>1`$, or $`k\le3`$, when $`0<b<1`$.

For instance, with $`b>1`$ the point $`+\infty+(\pi/\ln b)\,i`$ is neutral at level $`-2`$; it appears, without a proof of neutrality, in [5]. What is lost below these levels is always an angle: of a zero, of an infinity, or of a number of turns that the rectangular form $`(a,c)`$ does not record. This leads to the *Marta complex numbers* of Section 10, which keep the rectangular and the polar form together.

## 1.5. Three guiding principles

Several choices in this work follow three principles, which we state because they explain the course of the paper.

- \(a\) Do not destroy information. The base is kept in $`\mathbin{\mathrm{M}(b,n)}`$ for this reason, and so are the angle and the turns in Section 10.

- \(b\) When there are two or more possibilities, keep all of them, under different names.

- \(c\) When a limitation appears, look for a definition that goes around it.

## 1.6. Organization and conventions

Section 2 defines the operator and computes its first levels. Section 3 studies the iterated logarithm and the iterated exponential, and Section 4 uses them to prove the general formula and the algebraic properties. Section 5 treats the neutral element, the inverse operation and the absorbing element, and Section 6 the change of base. Section 7 studies the level $`-1`$ and the lower levels for $`b>1`$, and Section 8 the negative levels for $`0<b<1`$. In Sections 2 to 8 all operands are real. Section 9 passes to the extended complex numbers and Section 10 to the Marta complex numbers. Section 11 lists open problems.

We write $`\ln`$ for the natural logarithm and $`\log_b x=\ln x/\ln b`$. Powers $`b^x`$ with real $`x`$ are the usual real powers, and nested powers are read from the top: $`b^{b^x}=b^{(b^x)}`$.

# 2. The operator $`\mathrm{M}(b,n)`$

## 2.1. Parameters and operands

The operator is written

```math
x\mathbin{\mathrm{M}(b,n)}y ,\qquad\text{or, in display,}\qquad x\underset{b}{\overset{n}{\mathbf{M}}}\,y ,
```

where the real number $`b>0`$, $`b\neq1`$, is the *base*, the integer $`n`$ is the *level*, and $`x`$ and $`y`$ are the *operands*. In Sections 2 to 8 the operands are real. As a function, the operator has four arguments, $`b`$, $`n`$, $`x`$ and $`y`$. With $`b`$ and $`n`$ fixed, $`\mathbin{\mathrm{M}(b,n)}`$ is a binary operation, possibly partial, and it is of this operation that we say that it is commutative or associative or that it has a neutral element. Outside the real numbers more than one rule of computation is possible, and further parameters are added after a bar, as in $`\mathbin{\mathrm{M}(b,n\,|\,s)}`$; they are not needed before Section 9.

## 2.2. Definition

A *partial binary operation* on $`\mathbb{R}`$ is a function from a subset of $`\mathbb{R}^2`$, its domain, to $`\mathbb{R}`$. We write $`\operatorname{Dom}(b,n)`$ for the domain of $`\mathbin{\mathrm{M}(b,n)}`$, and say that $`x\mathbin{\mathrm{M}(b,n)}y`$ *exists* when $`(x,y)\in\operatorname{Dom}(b,n)`$.

**Definition 2.1.** Fix a base $`b`$. The family $`\mathbin{\mathrm{M}(b,n)}`$, $`n\in\mathbb{Z}`$, consists of partial binary operations on $`\mathbb{R}`$ such that:

- \(i\) $`x\mathbin{\mathrm{M}(b,0)}y=x+y`$ for all real $`x`$ and $`y`$;

- \(ii\) for every integer $`n`$ and all real $`x`$ and $`y`$, $`x\mathbin{\mathrm{M}(b,n-1)}y`$ exists if and only if $`b^x\mathbin{\mathrm{M}(b,n)}b^y`$ exists and is positive, and in that case

```math
\log_b\bigl(b^x\mathbin{\mathrm{M}(b,n)}b^y\bigr)=x\mathbin{\mathrm{M}(b,n-1)}y ;
  \tag{5}
```

- \(iii\) for every $`n\ge1`$, the operands and the values of $`\mathbin{\mathrm{M}(b,n)}`$ are positive.

In display, with $`x=\log_b(b^x)`$ and $`y=\log_b(b^y)`$ written out, the recurrence (5) takes the symmetric form

```math
\log_b\Bigl(b^x\underset{b}{\overset{n}{\mathbf{M}}}\,b^y\Bigr)
  =\log_b(b^x)\underset{b}{\overset{n-1}{\mathbf{M}}}\,\log_b(b^y) .
\tag{6}
```

On the real numbers (5) and (6) say the same thing. They differ on the complex numbers, where $`\log_b(b^x)`$ need not be equal to $`x`$, and there (6) is the correct form (Section 9).

**Remark 2.2** (Why condition (iii) is needed)**.** The recurrence speaks only of operands of the form $`b^x`$, which are positive. Without (iii) nothing would be said about the others. At level $`1`$, for example, the recurrence does not give $`(-2)\cdot(-3)=6`$. We call the domain fixed by Definition 2.1 the *natural domain*. Extending an operation beyond it is a separate choice, made in Section 5.

**Remark 2.3** (Provenance)**.** With base $`e`$ and positive levels, the recurrence is in Bennett [1]; with base $`e`$ and all integer levels, in Carroll [3]; with $`b>1`$ and all integer levels, in Heiber [6].

## 2.3. Going up and going down

Raising $`b`$ to both sides of (5) gives the operation of level $`n`$ from that of level $`n-1`$. Reading (5) from right to left gives the operation of level $`n-1`$ from that of level $`n`$:

```math
\begin{align}
  \text{ascent:}\quad  & u\mathbin{\mathrm{M}(b,n)}v=b^{\,\log_b u\mathbin{\mathrm{M}(b,n-1)}\log_b v},
     && n\ge1,\ u,v>0, \tag{7}\\
  \text{descent:}\quad & x\mathbin{\mathrm{M}(b,n-1)}y=\log_b\bigl(b^x\mathbin{\mathrm{M}(b,n)}b^y\bigr),
     && n\le0,\ x,y\in\mathbb{R}. \tag{8}
\end{align}
```

Each formula holds whenever one of its sides exists; in (8) this includes the condition that the argument of the logarithm be positive. Starting at addition, the ascent reaches all positive levels and the descent all negative ones. This is the content of the next theorem.

**Theorem 2.4** (existence and uniqueness)**.** For each base $`b`$ there is exactly one family of partial binary operations that satisfies Definition 2.1.

*Proof.* *Uniqueness.* Level $`0`$ is given by (i). We show that each level determines its neighbour farther from $`0`$.

Let $`n\ge1`$ and suppose that $`\mathbin{\mathrm{M}(b,n-1)}`$ is known. By (iii), a pair $`(u,v)`$ in $`\operatorname{Dom}(b,n)`$ has $`u,v>0`$ and a positive value. Write $`u=b^x`$ and $`v=b^y`$, with $`x=\log_b u`$ and $`y=\log_b v`$. Since the value is automatically positive, (ii) says that $`(u,v)\in\operatorname{Dom}(b,n)`$ if and only if $`(x,y)\in\operatorname{Dom}(b,n-1)`$, and (5) gives the value (7). Hence $`\mathbin{\mathrm{M}(b,n)}`$ is determined, with its domain.

Let $`n\le0`$ and suppose that $`\mathbin{\mathrm{M}(b,n)}`$ is known. Condition (ii) gives directly the domain and the values (8) of $`\mathbin{\mathrm{M}(b,n-1)}`$. By induction in both directions, all levels are determined.

*Existence.* Define level $`0`$ by (i). For $`n\ge1`$, define $`\mathbin{\mathrm{M}(b,n)}`$ by (7) on the pairs $`(u,v)`$ with $`u,v>0`$ and $`(\log_b u,\log_b v)\in\operatorname{Dom}(b,n-1)`$. For $`n\le0`$, define $`\mathbin{\mathrm{M}(b,n-1)}`$ by (8) on the pairs $`(x,y)`$ for which $`b^x\mathbin{\mathrm{M}(b,n)}b^y`$ exists and is positive. Condition (i) holds by construction, and (iii) holds because powers of $`b`$ are positive. For $`n\le0`$, (ii) is the definition of level $`n-1`$. For $`n\ge1`$, let $`x`$ and $`y`$ be real. By the definition of level $`n`$, $`(b^x,b^y)\in\operatorname{Dom}(b,n)`$ if and only if $`(x,y)\in\operatorname{Dom}(b,n-1)`$; the value is then $`b^{\,x\mathbin{\mathrm{M}(b,n-1)}y}`$, which is positive and whose logarithm is $`x\mathbin{\mathrm{M}(b,n-1)}y`$. This is (ii). $`\square`$

The proof is constructive but does not describe the domains. This is done in Section 4, with the iterated logarithm and the iterated exponential of Section 3. A version of Theorem 2.4 for an arbitrary pair of mutually inverse functions in the place of $`b^x`$ and $`\log_b x`$ has been checked in the proof assistant Lean 4; the file accompanies this paper.

## 2.4. The first levels

**Proposition 2.5.** For every base $`b`$, the operations of levels $`-2`$ to $`3`$ are as follows.

- \(a\) $`x\mathbin{\mathrm{M}(b,-2)}y=\log_b\log_b\bigl(b^{b^x}+b^{b^y}\bigr)`$. It exists for all real $`x`$ and $`y`$ if $`b>1`$, and exactly when $`b^{b^x}+b^{b^y}<1`$ if $`0<b<1`$.

- \(b\) $`x\mathbin{\mathrm{M}(b,-1)}y=\log_b(b^x+b^y)`$, for all real $`x`$ and $`y`$.

- \(c\) $`x\mathbin{\mathrm{M}(b,1)}y=xy`$, for $`x,y>0`$.

- \(d\) $`x\mathbin{\mathrm{M}(b,2)}y=b^{\log_b x\,\log_b y}`$, for $`x`$ and $`y`$ in $`D_2`$, where $`D_2=(1,\infty)`$ if $`b>1`$ and $`D_2=(0,1)`$ if $`0<b<1`$.

- \(e\) $`x\mathbin{\mathrm{M}(b,3)}y=b^{\,b^{(\log_b\log_b x)(\log_b\log_b y)}}`$, for $`x`$ and $`y`$ in $`D_3`$, where $`D_3=(b,\infty)`$ if $`b>1`$ and $`D_3=(b,1)`$ if $`0<b<1`$.

*Proof.* (b) In the descent (8) with $`n=0`$, the number $`b^x+b^y`$ is always positive.

\(a\) With $`n=-1`$ in (8), $`b^x\mathbin{\mathrm{M}(b,-1)}b^y=\log_b S`$ with $`S=b^{b^x}+b^{b^y}`$, and the condition is $`\log_b S>0`$. If $`b>1`$, this means $`S>1`$, which always holds, because $`b^{b^x}>b^0=1`$. If $`0<b<1`$, it means $`S<1`$.

\(c\) By the ascent (7) with $`n=1`$, $`b^{\log_b x+\log_b y}=b^{\log_b x}\,b^{\log_b y}=xy`$, for all $`x,y>0`$.

\(d\) By (7) with $`n=2`$ and (c), the operands must satisfy $`x>0`$ and $`\log_b x>0`$, that is, $`x\in D_2`$, and likewise for $`y`$. The value is $`b`$ raised to the product $`\log_b x\,\log_b y`$.

\(e\) By (7) with $`n=3`$ and (d), the operands must satisfy $`x>0`$ and $`\log_b x\in D_2`$. If $`b>1`$, this is $`\log_b x>1`$, or $`x>b`$. If $`0<b<1`$, it is $`0<\log_b x<1`$, or $`b<x<1`$. The value is $`b`$ raised to $`b^{(\log_b\log_b x)(\log_b\log_b y)}`$. $`\square`$

Multiplication is not assumed in Definition 2.1. It is deduced from addition by one application of the recurrence. The base is a parameter of the operation, but it leaves no trace in the values of levels $`0`$ and $`1`$. From level $`2`$ on, and from level $`-1`$ down, it does: $`4\mathbin{\mathrm{M}(2,2)}8=2^{2\cdot3}=64`$ and $`4\mathbin{\mathrm{M}(4,2)}8=4^{1\cdot3/2}=8`$.

**Example 2.6.** With $`b=2`$:

```math
\begin{gathered}
  3\mathbin{\mathrm{M}(2,-1)}3=\log_2(8+8)=4,\qquad
  0\mathbin{\mathrm{M}(2,-2)}0=\log_2\log_2(2+2)=1,\\
  4\mathbin{\mathrm{M}(2,1)}8=2^{2+3}=32,\qquad
  16\mathbin{\mathrm{M}(2,3)}256=2^{\,2^{\,2\cdot3}}=2^{64}.
\end{gathered}
```

With $`b=1/2`$, the value $`(-2)\mathbin{\mathrm{M}(\tfrac12,-2)}(-2)=\log_{1/2}\log_{1/2}\tfrac18
=\log_{1/2}3=-1.5849\ldots`$ exists, because $`2\cdot(\tfrac12)^4=\tfrac18<1`$. But $`1\mathbin{\mathrm{M}(\tfrac12,-2)}1`$ does not exist, because $`2\cdot(\tfrac12)^{1/2}=1.4142\ldots>1`$. Section 8 studies this phenomenon.

| Level | Operation                                    | Domain, $`b>1`$ | Domain, $`0<b<1`$ | Neutral |  Value   |
|:-----:|:---------------------------------------------|:-------------:|:---------------:|:-------:|:--------:|
|  $`0`$  | $`x+y`$                                        | $`\mathbb{R}`$  |  $`\mathbb{R}`$   |   $`0`$   |  $`272`$   |
|  $`1`$  | $`xy`$                                         | $`(0,\infty)`$  |  $`(0,\infty)`$   |   $`1`$   |  $`4096`$  |
|  $`2`$  | $`b^{\log_b x\,\log_b y}`$                     | $`(1,\infty)`$  |     $`(0,1)`$     |   $`b`$   | $`2^{32}`$ |
|  $`3`$  | $`b^{\,b^{(\log_b\log_b x)(\log_b\log_b y)}}`$ | $`(b,\infty)`$  |     $`(b,1)`$     |  $`b^b`$  | $`2^{64}`$ |

Table 1. The levels $`0`$ to $`3`$ on their natural domains. The last column gives the value for the operands $`16`$ and $`256`$ with $`b=2`$.

Table 1 collects the levels $`0`$ to $`3`$. In each row the neutral element is checked directly: for instance, at level $`3`$, $`\log_b\log_b(b^b)=1`$, and therefore $`x\mathbin{\mathrm{M}(b,3)}b^b=b^{\,b^{\log_b\log_b x}}=x`$. At level $`-1`$ there is no neutral element on the real numbers, because $`b^x+b^y>b^x`$ implies $`x\mathbin{\mathrm{M}(b,-1)}y\neq x`$. The neutral elements are the subject of Sections 5, 9 and 10.

## 2.5. Level 2 and the ordinary power

The ordinary power is not commutative: $`2^3=8`$ and $`3^2=9`$. Level $`2`$ is a commutative operation closely related to it.

**Proposition 2.7.** Let $`x\in D_2`$.

- \(a\) If $`y\in D_2`$, then $`x\mathbin{\mathrm{M}(b,2)}y=x^{\log_b y}=y^{\log_b x}`$.

- \(b\) If $`y>0`$, then $`x^y=x\mathbin{\mathrm{M}(b,2)}b^y`$.

*Proof.* (a) We have $`b^{\log_b x\,\log_b y}=\bigl(b^{\log_b x}\bigr)^{\log_b y}=x^{\log_b y}`$, and the other form follows by exchanging $`x`$ and $`y`$. (b) If $`y>0`$, then $`b^y>1`$ when $`b>1`$ and $`0<b^y<1`$ when $`0<b<1`$, so $`b^y\in D_2`$. By (a), $`x\mathbin{\mathrm{M}(b,2)}b^y=x^{\log_b(b^y)}=x^y`$. $`\square`$

For this reason we call level $`2`$ the *symmetric power*. The ordinary power is the symmetric power with the second operand replaced by $`b^y`$, and this replacement, made on one side only, is what breaks the symmetry. For example, $`3^2=3\mathbin{\mathrm{M}(2,2)}2^2=3\mathbin{\mathrm{M}(2,2)}4`$.

# 3. Iterated logarithm and iterated exponential

*[To be written.] Definitions, inversion, monotonicity, integer indices and composition, the domains $`D(b,n)`$ for $`b>1`$ and for $`0<b<1`$, critical bases.*

# 4. General formula and algebraic properties

*[To be written.] One formula for all integer levels, domains, descent by $`k`$ levels, commutativity, associativity, distributivity.*

# 5. Neutral element, inverse operation, absorbing element

*[To be written.] The neutral element $`I(b,n)`$, the inverse operation $`W(b,n)`$, the extension of the natural domain.*

# 6. Change of base

*[To be written.] Proof of Theorem A.*

# 7. Level $`-1`$ and the lower levels for $`b>1`$

*[To be written.] The Marta operation; proofs of Theorems B and C.*

# 8. Negative levels for $`0<b<1`$

*[To be written.] Proof of Theorem D; the deep levels in base $`1/16`$.*

# 9. The operator on the extended complex numbers

*[To be written.] Proof of Theorem E.*

# 10. The operator on the Marta complex numbers

*[To be written.] Definition, zeros and infinities, neutral elements at all levels.*

# 11. Conclusion and further work

*[To be written.] Open problems.*

# Use of AI tools

Generative AI assistants, among them Claude (Anthropic) and ChatGPT (OpenAI), were used in this work: to search the literature, to draft and check proofs, to run numerical checks, to write the Lean file and to prepare the English text. The questions, the operator and the direction of the work are the author’s, who takes full responsibility for the content.

# References

[1] Albert A. Bennett. Note on an operation of the third grade. *Annals of Mathematics*, 17(2):74–75, 1915.

[2] Pierre Blanchard, Desmond J. Higham, and Nicholas J. Higham. Accurately computing the log-sum-exp and softmax functions. *IMA Journal of Numerical Analysis*, 2020. doi:10.1093/imanum/draa038.

[3] Michael L. Carroll. The natural chain of binary arithmetic operations and generalized derivatives, 2001. Preprint, arXiv:math/0112050.

[4] Uwe Heiber. Complex idempotence, branch associators, and hypercomplex extensions of iterated logarithmic operation hierarchies, 2026. Preprint, arXiv:2612.12951.

[5] Uwe Heiber. Multi-step distributivity in iterated logarithmic operation hierarchies, 2026. Preprint, arXiv:2612.06038.

[6] Uwe Heiber. Operative representation of quasi-arithmetic means, complex branch structure, and covariant commutator defects in iterated logarithmic operation hierarchies, 2026. Preprint, arXiv:2611.27510.

[7] Juan Diego Jaramillo. Hyperoperations in exponential fields, 2021. Preprint, arXiv:2012.04093v2.

[8] Hellmuth Kneser. Reelle analytische Lösungen der Gleichung $`\varphi(\varphi(x))=e^x`$ und verwandter Funktionalgleichungen. *Journal für die reine und angewandte Mathematik*, 187:56–67, 1950.

[9] R. Arthur Knoebel. Exponentials reiterated. *American Mathematical Monthly*, 88(4):235–252, 1981.

[10] Grigory L. Litvinov. The Maslov dequantization, idempotent and tropical mathematics: a brief introduction. *Journal of Mathematical Sciences (New York)*, 140(3):426–444, 2007. arXiv:math/0507014.
