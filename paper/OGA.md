# The General Arithmetic Operator $`\mathrm{M}(b,n)`$: commutative operations at every integer level and for every positive real base

**Clayton Ramos Pereira**

Version 12, December 23, 2026. DOI: 10.5281/zenodo.25547356. The PDF and LaTeX versions are in `paper/`.

# Abstract

For a real base $`b>0`$, $`b\neq 1`$, we study the family of partial binary operations $`\mathrm{M}(b,n)`$, $`n\in\mathbb{Z}`$, that starts from addition at level $`0`$ and in which the logarithm to base $`b`$ carries each level to the level below. Level $`1`$ is multiplication, level $`2`$ is $`b^{\log_b x\,\log_b y}`$, and level $`-1`$ is $`\log_b(b^x+b^y)`$, which expresses the logarithm of a sum through the logarithms of its terms. For $`b=e`$, and recently for $`b>1`$, this family is known. We treat all bases, including $`0<b<1`$, in one notation, and prove the following. (1) On open sets of pairs of operands, the value in one base determines the value in another base only at the levels $`0`$, $`1`$ and, for bases on the same side of $`1`$, $`2`$. (2) If four consecutive levels exist and give the same value on a pair of real numbers, then both numbers are $`2`$ and $`b=\sqrt2`$. (3) For $`b>1`$ we determine the limit of the operation as $`n\to-\infty`$: it is the larger operand if $`b>e^{1/e}`$, and otherwise the maximum of the two operands and the larger fixed point of $`t\mapsto b^t`$. (4) For $`0<b<1`$, every negative level admits at least one real pair if and only if $`b\le 1/16`$. The pair may depend on the level. (5) On the extended complex numbers, exact neutral elements for the real numbers exist down to level $`-2`$ if $`b>1`$ and down to level $`-3`$ if $`0<b<1`$, and at no lower level. The last result motivates the Marta complex numbers, which keep the rectangular and the polar form of a number together, over the hyperreal numbers. There the exact neutral elements stop at the same levels, but neutral elements up to an infinitesimal exist at every negative level, and exact ones exist at every negative level when the logarithm also stores the object from which it was taken.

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

Bennett [3] defined the operations of positive level with base $`e`$ by the recurrence (4), and asked whether the level can be made real or complex. Carroll [5] extended the chain, still with base $`e`$, to all integer levels. He proved that every operation of the chain is associative and commutative and distributes over the previous one, and gave the neutral elements of the levels $`-1`$ to $`3`$, with $`-\infty`$ at level $`-1`$. Jaramillo [13] studied the algebraic structure of these hyperoperations and of related sequences, and wrote level $`-1`$ with an arbitrary base in a remark. In three papers from 2026, Heiber [10, 11, 12] studies the family for the bases $`b=e^a`$ with $`a>0`$, that is, $`b>1`$, at all integer levels, with quasi-arithmetic means, branches of the complex logarithm, distributivity between distant levels and an extension to quaternions.

#### Level $`-1`$ in other fields.

With $`b=e`$, the function $`\log(e^x+e^y)`$ is the log-sum-exp function of numerical analysis and machine learning, where it serves as a smooth approximation of the maximum [4]. With a parameter $`h`$, the operation $`h\ln(e^{x/h}+e^{y/h})`$ tends to $`\max(x,y)`$ as $`h\to0^+`$. This is the Maslov dequantization, which joins ordinary arithmetic to max-plus, or tropical, algebra [17]. That limit moves the base and keeps the level. The limit studied in Section 7 moves the level and keeps the base.

#### Iterated exponentials.

The operations of high and low level are built from iterates of $`t\mapsto b^t`$. Their behaviour, with the critical bases $`e^{-e}`$ and $`e^{1/e}`$, is classical; Knoebel [15] gives a survey. Towers of logarithms with an arbitrary starting value were studied by Toledo [22], whose results we meet in Section 3.7. Iterates of non-integer order, which Bennett had in mind, lead to functional equations such as $`\varphi(\varphi(x))=e^x`$, which Kneser [14] solved with a real analytic function. We do not treat non-integer levels here.

#### Arithmetics carried by a bijection.

Any bijection $`f`$ onto a set of real numbers carries the usual arithmetic to another set, with $`x\oplus y=f^{-1}(f(x)+f(y))`$ and $`x\odot y=f^{-1}(f(x)f(y))`$. Czachor [7] uses such arithmetics in physics, under the name of non-Diophantine arithmetics. By the general formula of Section 4, two neighbouring levels $`n`$ and $`n+1`$ are the operations $`\oplus`$ and $`\odot`$ of the iterated logarithm $`f=\mathrm{L}_{b,n}`$, for $`n\ge0`$ and on the domains given there. In that work there is one bijection and one pair of operations; here the bijection is iterated, and the subject is the whole ladder.

#### What is not claimed.

We claim no originality for the family $`\mathbin{\mathrm{M}(b,n)}`$ or for its basic properties. For $`b>1`$, the present work coincides with the papers above on the following points:

- the definition and the general formula [3, 5, 12];

- associativity, commutativity and distributivity between adjacent levels [5, 12];

- the neutral and absorbing elements of the first levels, and the fact that the neutral element of one level is the absorbing element of the next [5, 12];

- the real domains of the operations, with neutral elements as endpoints [11];

- the identity $`2\mathbin{\mathrm{M}(\sqrt2,n)}2=4`$ at every level [10, 12].

The coinciding results were obtained independently: the author learned of these papers only in December 2026, while reviewing the literature. Further points of contact are mentioned where they occur. The notation is specific to this work; it is chosen so that all integer levels and all bases, including $`0<b<1`$, can be treated uniformly.

## 1.4. Main results

The following results were not found in the literature we consulted. At the levels $`n\ge1`$, and for $`0<b<1`$ also at the levels $`n\le-2`$, $`\mathbin{\mathrm{M}(b,n)}`$ is not defined for all real operands. So we call a real pair $`(x,y)`$ *admissible* for $`(b,n)`$ if $`x\mathbin{\mathrm{M}(b,n)}y`$ exists as a real number.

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

For $`b=e`$, Carroll [5] stated as probable that this limit is $`\max(x,y)`$. Theorem C confirms it, and shows that the answer changes at the critical base $`e^{1/e}`$.

For $`0<b<1`$ the negative levels behave in another way. From level $`-2`$ on, some pairs are not admissible, and for many bases no pair is admissible from some level on.

**Theorem D** (Section 8)**.** Let $`0<b<1`$, and let $`p`$ be the real number with $`b^p=p`$.

- \(i\) Every negative level has admissible real pairs if and only if $`b\le 1/16`$.

- \(ii\) A single real pair $`(x,y)`$ is admissible at all negative levels if and only if $`x=y=p`$ and $`b\le b^*`$, where $`b^*=c^{1/c}=0.0468\ldots`$ and $`c=0.3463\ldots`$ is the solution in $`(0,1)`$ of $`c^{\,c}=2c`$.

More precisely, for each $`k\ge3`$ the bases with admissible pairs at level $`-k`$ form an interval $`(0,\gamma_k)`$, and $`\gamma_k`$ decreases to $`1/16`$ (Theorem 8.8).

The fifth result concerns neutral elements. On the real numbers, the operation $`\mathbin{\mathrm{M}(b,n)}`$ has a neutral element for every $`n\ge0`$ and for no $`n<0`$. We pass to the set $`\overline{\mathbb{C}}`$ of the points $`a+ci`$ with $`a,c\in[-\infty,+\infty]`$, and define the operation there with the principal logarithm. A *neutral element for the reals* at level $`n`$ is a point $`w`$ of $`\overline{\mathbb{C}}`$ such that $`x\mathbin{\mathrm{M}(b,n)}w=x`$ for every real $`x`$.

**Theorem E** (Section 9)**.** Let $`k\ge1`$ be an integer. In $`\overline{\mathbb{C}}`$ there is a neutral element for the reals at level $`-k`$ if and only if $`k\le2`$, when $`b>1`$, or $`k\le3`$, when $`0<b<1`$.

For instance, with $`b>1`$ the point $`+\infty+(\pi/\ln b)\,i`$ is neutral at level $`-2`$; it appears, without a proof of neutrality, in [11]. What is lost below these levels is always an angle: of a zero, of an infinity, or of a number of turns that the rectangular form $`(a,c)`$ does not record. This leads to the *Marta complex numbers* of Section 10, which keep the rectangular and the polar form together. In that set the exact neutral elements stop at the same levels (Theorem 10.16), but at every negative level there is an element that is neutral up to an infinitesimal (Theorem 10.17). An exact neutral element at every level is obtained when the logarithm also stores the object from which it was taken (Theorem 10.21). For $`k\ge1`$, the layered neutral element of level $`-k-1`$ is absorbing for the reals at level $`-k`$, as happens between neighbouring levels $`n\ge0`$ (Corollary 10.23).

## 1.5. Three guiding principles

Several choices in this work follow three principles, which we state because they explain the course of the paper.

- \(a\) Do not destroy information. The base is kept in $`\mathbin{\mathrm{M}(b,n)}`$ for this reason, and so are the angle and the turns in Section 10.

- \(b\) When there are two or more possibilities, keep all of them, under different names.

- \(c\) When a limitation appears, look for a definition that goes around it.

## 1.6. Organization and conventions

Section 2 defines the operator and computes its first levels. Section 3 studies the iterated logarithm and the iterated exponential, and Section 4 uses them to prove the general formula and the algebraic properties. Section 5 treats the neutral element, the inverse operation and the absorbing element, and Section 6 the change of base. Section 7 studies the level $`-1`$ and the lower levels for $`b>1`$, and Section 8 the negative levels for $`0<b<1`$. In Sections 2 to 8 all operands are real. Section 9 passes to the extended complex numbers and Section 10 to the Marta complex numbers. Section 11 sums up the results, lists open problems and returns briefly to complex bases.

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

Over the reals, (5) and (6) are equivalent. Neither holds in general for principal complex logarithms, so Section 9 defines ascent and descent separately.

**Remark 2.2** (Why condition (iii) is needed)**.** The recurrence speaks only of operands of the form $`b^x`$, which are positive. Without (iii) nothing would be said about the others. At level $`1`$, for example, the recurrence does not give $`(-2)\cdot(-3)=6`$. We call the domain fixed by Definition 2.1 the *natural domain*. Extending an operation beyond it is a separate choice, made in Section 5.

**Remark 2.3** (Provenance)**.** With base $`e`$ and positive levels, the recurrence is in Bennett [3]; with base $`e`$ and all integer levels, in Carroll [5]; with $`b>1`$ and all integer levels, in Heiber [12].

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

The proof is constructive but does not describe the domains. This is done in Section 4, with the iterated logarithm and the iterated exponential of Section 3.

Theorem 2.4 has been checked in the proof assistant Lean 4; the file accompanies this paper. It is proved there for an arbitrary pair of mutually inverse functions in the place of $`b^x`$ and $`\log_b x`$, and, with the library Mathlib, $`b^x`$ and $`\log_b x`$ are shown to be such a pair for every base $`b`$. The file also contains the other theorems and propositions of Sections 1 and 2, Theorems A to E among them, and the numbered results of the later sections. Each section says what has been checked, and Section 11.5 gives the exceptions.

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

## 2.6. Negative and complex bases

Can the base be a complex number? The recurrence does not forbid it. In this subsection only, choose a complex number $`\lambda\neq0`$ and put

```math
b=e^{\lambda},\qquad b^z=e^{\lambda z},\qquad
  \log_b w=\frac{\operatorname{Log}w}{\lambda}\quad(w\neq0),
```

where $`\operatorname{Log}`$ is the principal logarithm. For $`b>0`$ and $`\lambda=\ln b`$ these are the functions used so far. The number $`\lambda`$ says more than $`b`$, because $`\lambda`$ and $`\lambda+2\pi i`$ give the same $`b`$ and different powers. Negative bases are of this kind: for $`b=-\sqrt2`$ one can take $`\lambda=\tfrac12\ln2+\pi i`$. Level $`1`$ is still multiplication, since $`b^{\log_b x+\log_b y}=xy`$ for all nonzero complex $`x`$ and $`y`$. At level $`-1`$, with $`b=i`$ and $`\lambda=\pi i/2`$,

```math
2\mathbin{\mathrm{M}(i,-1)}2=\log_i\bigl(i^2+i^2\bigr)=\log_i(-2)=2-\frac{2\ln2}{\pi}\,i .
```

Two tools of this paper are lost, however. The complex numbers have no order compatible with their arithmetic, so the domains are no longer intervals with neutral elements as endpoints. Moreover, $`\log_b(b^z)`$ is equal to $`z`$ only up to an integer multiple of $`2\pi i/\lambda`$, and the operation depends on the branch chosen for each logarithm. With $`\lambda=\tfrac12\ln2+\pi i`$, for instance, $`b^2+b^2=4=b^4`$, so $`4`$ is one of the logarithms of $`b^2+b^2`$ to base $`b=-\sqrt2`$; but the principal logarithm gives $`2\mathbin{\mathrm{M}(b,-1)}2=0.0481\ldots-0.4360\ldots\,i`$. For these reasons the base is real and positive in the rest of the paper. Complex bases are left for further work (Section 11).

# 3. Iterated logarithm and iterated exponential

The operator $`\mathbin{\mathrm{M}(b,n)}`$ is built from repeated logarithms and repeated exponentials. This section studies the two functions by themselves: where they are defined, how they are composed, and what happens when the number of applications grows. The iteration of $`t\mapsto b^t`$ is classical, and the critical bases $`e^{-e}`$ and $`e^{1/e}`$, the limits of towers of powers and the cycle of order two that appear below can be found, with references, in Knoebel [15]. We give complete proofs, because the later sections use the exact form of the domains for every base.

## 3.1. Definitions

**Definition 3.1.** Let $`b`$ be a base and $`n\ge0`$ an integer. The *iterated exponential* $`\mathrm{P}_{b,n}`$ is the function on $`\mathbb{R}`$ given by

```math
\mathrm{P}_{b,0}(x)=x,\qquad \mathrm{P}_{b,n+1}(x)=b^{\,\mathrm{P}_{b,n}(x)} .
```

The *iterated logarithm* $`\mathrm{L}_{b,n}`$ is given by

```math
\mathrm{L}_{b,0}(x)=x,\qquad \mathrm{L}_{b,n+1}(x)=\log_b\bigl(\mathrm{L}_{b,n}(x)\bigr)
  \quad\text{when $\mathrm{L}_{b,n}(x)$ exists and is positive.}
```

The number $`n`$ is the *order*: it counts the applications. In display we also write

```math
\mathrm{P}_{b,n}(x)=\underset{b}{\overset{n}{\mathbf{P}}}\,x ,\qquad \mathrm{L}_{b,n}(x)=\underset{b}{\overset{n}{\mathbf{L}}}\,x ,
```

with the base below and the order above. The symbols recall $`\sum`$ and $`\prod`$, but no index runs over a set of values. In Portuguese the two functions are called *Potenciório* and *Logaritmório*.

Two warnings are in order. First, $`\mathrm{L}_{b,2}(x)`$ is $`\log_b(\log_b x)`$ and not $`(\log_b x)^2`$: for $`b=2`$ and $`x=16`$ the first is $`2`$ and the second is $`16`$. Second, in computer science the name *iterated logarithm* is also used for the function $`\log^*`$, which counts applications instead of performing them. The relation between the two is given in Section 3.8.

**Example 3.2.** Let $`b=2`$. For $`x=0`$ the values $`\mathrm{P}_{2,0}(x),\ldots,\mathrm{P}_{2,5}(x)`$ are $`0,1,2,4,16,65536`$. For $`x=65536`$ the values $`\mathrm{L}_{2,0}(x),\ldots,\mathrm{L}_{2,5}(x)`$ are $`65536,16,4,2,1,0`$, and $`\mathrm{L}_{2,6}(x)`$ does not exist, because $`0`$ has no logarithm.

We shall often use the images of $`0`$, and give them a name:

```math
I(b,n)=\mathrm{P}_{b,n}(0),\qquad n\ge0 .
\tag{9}
```

Thus $`I(b,0)=0`$, $`I(b,1)=1`$, $`I(b,2)=b`$ and $`I(b,3)=b^b`$. By Table 1 these are the neutral elements of the levels $`0`$ to $`3`$; Section 5 proves that $`I(b,n)`$ is the neutral element of $`\mathbin{\mathrm{M}(b,n)}`$ for every $`n\ge0`$. For $`n\ge1`$, $`I(b,n)=\mathrm{P}_{b,n-1}(1)`$ is the tower $`b^{b^{\cdot^{\cdot^{b}}}}`$ with $`n-1`$ letters $`b`$, that is, a value of *tetration*. The iterated exponential is more general, since it accepts any real operand.

**Notation for this section.** The base $`b`$ is fixed. We write

```math
E(x)=b^x,\quad \lambda=\ln b,\quad \mathrm{P}_n=\mathrm{P}_{b,n},\quad \mathrm{L}_n=\mathrm{L}_{b,n},\quad
  I_n=I(b,n),
```

and $`E^2=E\circ E`$. The function $`E`$ maps $`\mathbb{R}`$ bijectively onto $`(0,\infty)`$; it is increasing if $`b>1`$ and decreasing if $`0<b<1`$. Counting applications gives $`\mathrm{P}_m\circ\mathrm{P}_n=\mathrm{P}_{m+n}`$ for $`m,n\ge0`$.

## 3.2. Inversion and natural domains

The iterated exponential is defined on the whole line. The iterated logarithm is not, and its domain shrinks with each application. For $`n\ge0`$ put

```math
D(b,n)=\mathrm{P}_{b,n}(\mathbb{R}),\qquad\text{abbreviated } D_n .
```

**Theorem 3.3** (inversion)**.** The largest set of real numbers on which $`\mathrm{L}_n`$ is defined is $`D_n`$. The functions $`\mathrm{L}_n\colon D_n\to\mathbb{R}`$ and $`\mathrm{P}_n\colon\mathbb{R}\to D_n`$ are mutually inverse bijections. Hence $`\mathrm{L}_n(\mathrm{P}_n(x))=x`$ for every real $`x`$, while $`\mathrm{P}_n(\mathrm{L}_n(x))=x`$ holds exactly for $`x\in D_n`$.

*Proof.* We use induction on $`n`$. For $`n=0`$ both functions are the identity of $`\mathbb{R}`$. Suppose that the statement holds for $`n`$. The value $`\mathrm{L}_{n+1}(x)`$ exists if and only if $`x\in D_n`$ and $`t=\mathrm{L}_n(x)`$ is positive, that is, $`t=E(s)`$ for some real $`s`$. Since $`x=\mathrm{P}_n(t)`$, this means $`x=\mathrm{P}_n(E(s))=\mathrm{P}_{n+1}(s)`$ for some $`s`$, or $`x\in D_{n+1}`$. In that case $`\mathrm{L}_{n+1}(x)=\log_b t=s`$. So $`\mathrm{L}_{n+1}`$ undoes $`\mathrm{P}_{n+1}`$ and takes every real value. $`\square`$

**Proposition 3.4** (nesting)**.** For every $`n\ge0`$ we have $`D_{n+1}=E(D_n)=\mathrm{P}_n\bigl((0,\infty)\bigr)`$. The set $`D_{n+1}`$ is strictly contained in $`D_n`$, and

```math
D_n\setminus D_{n+1}=\mathrm{P}_n\bigl((-\infty,0]\bigr).
```

*Proof.* $`D_{n+1}=\mathrm{P}_{n+1}(\mathbb{R})`$ is $`E(\mathrm{P}_n(\mathbb{R}))`$ and also $`\mathrm{P}_n(E(\mathbb{R}))=\mathrm{P}_n((0,\infty))`$. Since $`\mathrm{P}_n`$ is injective, the rest of $`D_n`$ is the image of $`(-\infty,0]`$, which is not empty. $`\square`$

In words, a number admits $`n`$ logarithms and not one more exactly when the $`n`$-th logarithm is zero or negative.

## 3.3. The domains $`D(b,n)`$

All the domains are open intervals, and their finite endpoints are the numbers $`I_n`$ of (9).

**Theorem 3.5.** We have $`D_0=\mathbb{R}`$ and $`D_1=(0,\infty)`$ for every base. Moreover:

- \(a\) if $`b>1`$, then $`D_n=(I_{n-1},\infty)`$ for every $`n\ge1`$;

- \(b\) if $`0<b<1`$ and $`n\ge2`$, then $`D_n`$ is the open interval with endpoints $`I_{n-2}`$ and $`I_{n-1}`$: it is $`(I_{n-2},I_{n-1})`$ if $`n`$ is even and $`(I_{n-1},I_{n-2})`$ if $`n`$ is odd.

*Proof.* We use $`D_{n+1}=E(D_n)`$ and $`E(I_n)=I_{n+1}`$. First, $`D_1=E(\mathbb{R})=(0,\infty)`$.

\(a\) For $`n=1`$ this is $`D_1`$, because $`I_0=0`$. If $`D_n=(I_{n-1},\infty)`$, then, $`E`$ being continuous, increasing and unbounded, $`D_{n+1}=E(D_n)=(I_n,\infty)`$.

\(b\) Now $`E`$ is decreasing, and $`D_2=E((0,\infty))=(0,1)=(I_0,I_1)`$. If $`D_n`$ is the open interval with endpoints $`I_{n-2}`$ and $`I_{n-1}`$, its image is the open interval with endpoints $`I_{n-1}`$ and $`I_n`$. Since $`E`$ reverses the order, the endpoint that was on the left goes to the right, and the parity alternates. $`\square`$

The sets $`D_2`$ and $`D_3`$ agree with those of Proposition 2.5. For $`b=2`$ the domains $`D_1,\ldots,D_6`$ are the half-lines to the right of $`0,1,2,4,16`$ and $`65536`$. For $`b=0.4`$,

```math
D_2=(0,1),\quad D_3=(0.4,1),\quad D_4=(0.4,\,0.6931\ldots),\quad
  D_5=(0.5298\ldots,\,0.6931\ldots).
```

Figure 1 shows three bases.

![Figure 1](domains.png)

Figure 1. The domains D(b, n), 1 ≤ n ≤ 14, for three bases. For b = 1.3 the domains are half-lines (arrows) that shrink to [α<sub>b</sub>, ∞). For b = 0.4 they shrink to one point. For b = 0.03 they shrink to the interval [α, β]. The domain D(b, 1) is always a half-line. The dashed lines mark the endpoints of the intersection D(b, ∞) of Theorem 3.23.

**Corollary 3.6** (order of the numbers $`I_n`$)**.** If $`b>1`$, the sequence $`I_0,I_1,I_2,\ldots`$ is strictly increasing. If $`0<b<1`$, the terms of even index increase strictly, those of odd index decrease strictly, and every term of even index is smaller than every term of odd index.

*Proof.* If $`b>1`$, the only finite endpoint of $`D_{n+1}`$ is $`I_n`$, and the domains shrink strictly. Let $`0<b<1`$ and $`n\ge2`$. The intervals $`D_n`$ and $`D_{n+1}`$ share the endpoint $`I_{n-1}`$. Since $`D_{n+1}`$ is strictly contained in $`D_n`$, its other endpoint $`I_n`$ lies strictly between $`I_{n-2}`$ and $`I_{n-1}`$. By Theorem 3.5, the left endpoints are the terms of even index and the right endpoints those of odd index. As the intervals are nested, the former increase, the latter decrease, and every left endpoint lies below every right one. $`\square`$

**Remark 3.7.** For $`b>1`$ the domains, with neutral elements as endpoints, appear in Heiber [11]. We did not find the list of the domains for $`0<b<1`$ in the literature consulted.

## 3.4. Monotonicity, limits and shape

**Proposition 3.8** (derivatives)**.** For $`n\ge1`$ the functions $`\mathrm{P}_n`$ and $`\mathrm{L}_n`$ are differentiable on their domains, and

```math
\mathrm{P}_n'(x)=\lambda^n\prod_{k=1}^{n}\mathrm{P}_k(x),\qquad
  \mathrm{L}_n'(x)=\frac{1}{\lambda^n\prod_{k=0}^{n-1}\mathrm{L}_k(x)} .
```

Neither derivative vanishes. If $`b>1`$, both functions are strictly increasing. If $`0<b<1`$, both are strictly increasing for even $`n`$ and strictly decreasing for odd $`n`$.

*Proof.* From $`\mathrm{P}_k=E\circ\mathrm{P}_{k-1}`$ we get $`\mathrm{P}_k'=\lambda\,\mathrm{P}_k\,\mathrm{P}_{k-1}'`$, and the first formula follows by multiplying for $`k=1,\ldots,n`$. From $`\mathrm{L}_{k+1}=\log_b\circ\mathrm{L}_k`$ we get $`\mathrm{L}_{k+1}'=\mathrm{L}_k'/(\lambda\,\mathrm{L}_k)`$, which gives the second. For $`x\in\mathbb{R}`$ all $`\mathrm{P}_k(x)`$ with $`k\ge1`$ are positive, and for $`x\in D_n`$ all $`\mathrm{L}_k(x)`$ with $`k\le n-1`$ are positive. So both derivatives have the sign of $`\lambda^n`$, and $`D_n`$ is an interval. $`\square`$

**Corollary 3.9** (limits at the ends)**.** Let $`n\ge1`$.

- \(a\) If $`b>1`$, then $`\mathrm{P}_n(x)\to I_{n-1}`$ as $`x\to-\infty`$ and $`\mathrm{P}_n(x)\to+\infty`$ as $`x\to+\infty`$.

- \(b\) If $`0<b<1`$, then $`\mathrm{P}_n(x)\to I_{n-1}`$ as $`x\to+\infty`$. As $`x\to-\infty`$, $`\mathrm{P}_n(x)\to I_{n-2}`$ if $`n\ge2`$, and $`\mathrm{P}_1(x)\to+\infty`$.

No finite limit is attained.

*Proof.* A strictly monotone continuous function tends, at the two ends of $`\mathbb{R}`$, to the two ends of its image, which here is the open interval $`D_n`$ of Theorem 3.5. If $`b>1`$, $`\mathrm{P}_n`$ is increasing. If $`0<b<1`$ and $`n\ge2`$ is even, $`\mathrm{P}_n`$ is increasing and its left end is $`I_{n-2}`$; if $`n`$ is odd, it is decreasing and its right end is $`I_{n-2}`$. In both cases $`I_{n-2}`$ is the limit at $`-\infty`$ and $`I_{n-1}`$ the limit at $`+\infty`$. The case $`n=1`$ is clear. $`\square`$

So the graph of $`\mathrm{P}_n`$ has a horizontal asymptote at each finite endpoint of $`D_n`$, and the graph of $`\mathrm{L}_n`$ has a vertical one there. The speed of approach will be needed in Section 6.

**Proposition 3.10** (speed of approach)**.** Put $`c_0=1`$ and $`c_m=\mathrm{P}_m'(0)=\lambda^m I_1I_2\cdots I_m`$ for $`m\ge1`$, and let $`n\ge1`$. On the side on which $`b^x\to0`$,

```math
\frac{\mathrm{P}_n(x)-I_{n-1}}{b^x}\longrightarrow c_{n-1}\neq0 .
```

If $`0<b<1`$ and $`n\ge2`$, then $`\bigl(\mathrm{P}_n(x)-I_{n-2}\bigr)/E^2(x)\to c_{n-2}\neq0`$ as $`x\to-\infty`$.

*Proof.* Write $`\mathrm{P}_n(x)=\mathrm{P}_{n-1}(b^x)`$. When $`b^x\to0`$, the quotient is the difference quotient of $`\mathrm{P}_{n-1}`$ at $`0`$, and it tends to $`\mathrm{P}_{n-1}'(0)=c_{n-1}`$. In the second case write $`\mathrm{P}_n(x)=\mathrm{P}_{n-2}(E^2(x))`$, where $`E^2(x)\to0`$ as $`x\to-\infty`$, and argue in the same way. The $`c_m`$ are not zero by Proposition 3.8. $`\square`$

**Proposition 3.11** (convexity)**.** Let $`n\ge1`$. If $`b>1`$ or $`n=1`$, then $`\mathrm{P}_n`$ is strictly convex. If $`0<b<1`$ and $`n\ge2`$, then $`\mathrm{P}_n`$ has exactly one inflection point. The inflection point of $`\mathrm{P}_2`$ is at height $`1/e`$ for every base $`0<b<1`$.

*Proof.* By Proposition 3.8,

```math
\frac{\mathrm{P}_n''}{\mathrm{P}_n'}=\sum_{k=1}^{n}\frac{\mathrm{P}_k'}{\mathrm{P}_k}
  =\lambda\sum_{k=0}^{n-1}\mathrm{P}_k' .
\tag{10}
```

If $`b>1`$, every term is positive, so $`\mathrm{P}_n''>0`$. If $`n=1`$, $`\mathrm{P}_1''=\lambda^2b^x>0`$. Let $`0<b<1`$ and $`n\ge2`$.

*Existence.* The image of $`\mathrm{P}_n`$ lies in $`(0,1)`$. A function that is convex, or concave, and bounded on the whole line is constant. As $`\mathrm{P}_n`$ is not constant, $`\mathrm{P}_n''`$ changes sign.

*Uniqueness.* For a function $`f`$ with $`f'\neq0`$, let $`S(f)=f'''/f'-\tfrac32(f''/f')^2`$ be its Schwarzian derivative. Then $`S(E)=\lambda^2-\tfrac32\lambda^2<0`$, and the rule $`S(f\circ g)=(S(f)\circ g)\,(g')^2+S(g)`$ gives $`S(\mathrm{P}_n)<0`$ by induction. Put $`G=|\mathrm{P}_n'|^{-1/2}`$. A computation gives $`G''=-\tfrac12S(\mathrm{P}_n)\,G>0`$, so $`G'`$ is strictly increasing and vanishes at most once. Since $`G'=-\tfrac12(\mathrm{P}_n''/\mathrm{P}_n')\,G`$, the zeros of $`G'`$ are those of $`\mathrm{P}_n''`$.

*Height for $`n=2`$.* By (10), $`\mathrm{P}_2''=0`$ means $`1+\lambda b^x=0`$, that is, $`b^x=-1/\lambda`$. Then $`\mathrm{P}_2(x)=b^{-1/\lambda}=e^{-1}`$. $`\square`$

Since $`\mathrm{L}_n`$ is the inverse of $`\mathrm{P}_n`$, it has an inflection point exactly when $`\mathrm{P}_n`$ has one, at the reflected point of the graph. In particular, for $`0<b<1`$ the inflection of $`\mathrm{L}_2`$ is always at $`x=1/e`$.

## 3.5. Integer orders and composition

Logarithms and exponentials undo each other, and it is convenient to treat them as one family.

**Definition 3.12.** For $`n\ge1`$ put $`\mathrm{L}_{b,-n}=\mathrm{P}_{b,n}`$ and $`\mathrm{P}_{b,-n}=\mathrm{L}_{b,n}`$.

Then $`\mathrm{P}_{b,n}=\mathrm{L}_{b,-n}`$ for every integer $`n`$. A positive order of $`\mathrm{L}`$ undoes exponentials, a negative order applies them. For an integer $`n`$ write $`n^+=\max(n,0)`$. By Theorem 3.3, $`\mathrm{L}_n`$ is a bijection from $`D_{n^+}`$ onto $`D_{(-n)^+}`$, with inverse $`\mathrm{L}_{-n}`$.

Orders add under composition, but the sum of the orders does not show the domain. The two compositions $`b^{\log_b x}`$ and $`\log_b(b^x)`$ both have total order $`0`$; the first is defined for $`x>0`$ and the second for all real $`x`$.

**Theorem 3.13** (two orders)**.** Let $`m`$ and $`n`$ be integers and let $`k=\max(0,n,m+n)`$. For real $`x`$, the value $`\mathrm{L}_m(\mathrm{L}_n(x))`$ exists if and only if $`x\in D_k`$, and then $`\mathrm{L}_m(\mathrm{L}_n(x))=\mathrm{L}_{m+n}(x)`$.

*Proof.* *Case $`m,n\ge0`$.* These are $`m+n`$ successive logarithms, and the claim is Theorem 3.3 for the order $`m+n=k`$.

*Case $`m<0\le n`$.* The second step always exists, so the condition is $`x\in D_n`$, and $`k=n`$. Write $`x=\mathrm{P}_n(t)`$. The result is $`\mathrm{P}_{-m}(t)=\mathrm{L}_{m+n}(\mathrm{P}_n(t))`$, because the common exponentials cancel.

*Case $`n<0\le m`$.* The first step is $`\mathrm{P}_{-n}(x)`$, defined for every real $`x`$. If $`m\le-n`$, the $`m`$ logarithms undo $`m`$ of the $`-n`$ exponentials; everything exists, $`k=0`$, and the result is $`\mathrm{P}_{-n-m}(x)=\mathrm{L}_{m+n}(x)`$. If $`m>-n`$, there remain $`m+n`$ logarithms of $`x`$, which exist if and only if $`x\in D_{m+n}`$, and $`k=m+n`$.

*Case $`m,n<0`$.* These are $`-m-n`$ exponentials, defined everywhere, and $`k=0`$. $`\square`$

For several orders the domain depends only on the highest point of the path.

**Theorem 3.14** (several orders)**.** Let $`n_1,\ldots,n_r`$ be integers, let $`s_0=0`$ and $`s_j=n_1+\cdots+n_j`$, and let $`h=\max(s_0,s_1,\ldots,s_r)`$. The composition that applies $`\mathrm{L}_{n_1},\mathrm{L}_{n_2},\ldots,\mathrm{L}_{n_r}`$, in this order, exists at a real number $`x`$ if and only if $`x\in D_h`$, and its value is then $`\mathrm{L}_{s_r}(x)`$.

*Proof.* We use induction on $`r`$. For $`r=0`$ nothing is applied, $`h=0`$ and $`D_0=\mathbb{R}`$. Let $`h'`$ be the maximum for the first $`r-1`$ orders. By the induction hypothesis, the whole composition exists at $`x`$ if and only if $`x\in D_{h'}`$ and $`\mathrm{L}_{n_r}(\mathrm{L}_{s_{r-1}}(x))`$ exists. By Theorem 3.13 the second condition is $`x\in D_k`$ with $`k=\max(0,s_{r-1},s_r)`$. The domains are nested, so the two conditions together say that $`x\in D_{\max(h',k)}`$. Since $`0`$ and $`s_{r-1}`$ already enter in $`h'`$, $`\max(h',k)=\max(h',s_r)=h`$. The value is $`\mathrm{L}_{n_r}(\mathrm{L}_{s_{r-1}}(x))=\mathrm{L}_{s_r}(x)`$. $`\square`$

We call $`h`$ the *height* of the sequence of orders.

**Example 3.15.** Let $`b=2`$. The orders $`2,-3,1`$ have partial sums $`0,2,-1,0`$ and height $`2`$. The composition is the identity, but only on $`D(2,2)=(1,\infty)`$. The same orders taken as $`-3,1,2`$ have partial sums $`0,-3,-2,0`$ and height $`0`$, and give the identity of the whole line. At $`x=1/2`$ the second composition returns $`1/2`$, and the first one stops, because $`\log_2(1/2)=-1`$ has no real logarithm.

**Corollary 3.16** (changing the order)**.** Let $`s`$ be the sum of the orders $`n_1,\ldots,n_r`$ and $`p`$ the sum of the positive ones. Permuting the orders does not change the value where both compositions exist. The domain is largest, equal to $`D_{s^+}`$, when the negative orders are applied first, and smallest, equal to $`D_p`$, when the positive orders are applied first.

*Proof.* The value is $`\mathrm{L}_s(x)`$ in every case. The height is at least $`s^+`$, because $`0`$ and $`s`$ are partial sums, and at most $`p`$. With the negative orders first the partial sums go down from $`0`$ and then up to $`s`$, so $`h=s^+`$. With the positive orders first they go up to $`p`$ and then down, so $`h=p`$. $`\square`$

## 3.6. Fixed points, the cycle of order two, and the behaviour of the iterates

A real number $`p`$ is a *fixed point* of $`E`$ if $`b^p=p`$. Then $`p>0`$, and the equation is equivalent to $`\ln b=(\ln p)/p`$. The function $`(\ln p)/p`$ increases from $`-\infty`$ to $`1/e`$ on $`(0,e]`$ and decreases to $`0`$ on $`[e,\infty)`$, with positive values there. Hence $`E`$ has:

- one fixed point $`p`$, with $`0<p<1`$, if $`0<b<1`$;

- two fixed points $`\alpha_b<e<\beta_b`$, with $`\alpha_b>1`$, if $`1<b<e^{1/e}`$;

- one fixed point, equal to $`e`$, if $`b=e^{1/e}`$;

- no fixed point if $`b>e^{1/e}`$.

At a fixed point, $`E'(p)=\lambda p=\ln p`$.

For $`0<b<1`$ the function $`E`$ is decreasing, and it can also exchange two points.

**Lemma 3.17** (the cycle of order two)**.** Let $`0<b<1`$. There are real numbers $`\alpha<\beta`$ with $`E(\alpha)=\beta`$ and $`E(\beta)=\alpha`$ if and only if $`b<e^{-e}`$. In that case the pair $`(\alpha,\beta)`$ is unique and $`\alpha<p<\beta`$. With $`\zeta=\beta/\alpha>1`$,

```math
\beta=\zeta^{-1/(\zeta-1)},\qquad \alpha=\zeta^{-\zeta/(\zeta-1)},\qquad
  -\ln b=\frac{\ln\zeta}{\zeta-1}\,\zeta^{\zeta/(\zeta-1)} ,
\tag{11}
```

and $`b`$ is a strictly decreasing function of $`\zeta`$.

*Proof.* Put $`\kappa=-\ln b>0`$. As values of $`E`$, $`\alpha`$ and $`\beta`$ are positive, and the two equations are $`\ln\beta=-\kappa\alpha`$ and $`\ln\alpha=-\kappa\beta`$. Subtracting, $`\kappa(\beta-\alpha)=\ln\zeta`$. Since $`\beta-\alpha=\alpha(\zeta-1)`$, we get $`\kappa\alpha=\ln\zeta/(\zeta-1)`$, hence $`\ln\beta=-\ln\zeta/(\zeta-1)`$, and (11) follows. Conversely, for each $`\zeta>1`$ the formulas (11) define a cycle.

It remains to see which $`\kappa`$ occur. Differentiating (11),

```math
\frac{d}{d\zeta}\ln\kappa
  =\frac{1}{\zeta\ln\zeta}-\frac{\ln\zeta}{(\zeta-1)^2},
```

which is positive if and only if $`\zeta-1>\sqrt\zeta\,\ln\zeta`$. With $`\zeta=e^{2s}`$, $`s>0`$, this is $`\sinh s>s`$, which is true. Moreover $`\kappa\to e`$ as $`\zeta\to1`$ and $`\kappa\to\infty`$ as $`\zeta\to\infty`$. So $`\zeta\mapsto\kappa`$ is an increasing bijection from $`(1,\infty)`$ onto $`(e,\infty)`$, and $`\kappa>e`$ means $`b<e^{-e}`$. This gives existence, uniqueness and the last statement.

Finally, $`E(x)-x`$ is strictly decreasing and vanishes only at $`p`$. It is $`\beta-\alpha>0`$ at $`\alpha`$ and $`\alpha-\beta<0`$ at $`\beta`$. Hence $`\alpha<p<\beta`$. $`\square`$

For $`\zeta=2`$ the lemma gives $`b=1/16`$, $`\alpha=1/4`$ and $`\beta=1/2`$: indeed $`(1/16)^{1/4}=1/2`$ and $`(1/16)^{1/2}=1/4`$. This base plays a special role in Section 8.

**Corollary 3.18.** Let $`0<b<1`$. The fixed points of $`E^2`$ are $`\alpha`$, $`p`$ and $`\beta`$ if $`b<e^{-e}`$, and only $`p`$ if $`b\ge e^{-e}`$.

*Proof.* If $`E^2(t)=t`$ and $`E(t)\neq t`$, then $`t`$ and $`E(t)`$ form a cycle of order two, and Lemma 3.17 applies. $`\square`$

**Theorem 3.19** (behaviour of the iterates)**.** Let $`x`$ be real. As $`n\to\infty`$:

- \(a\) if $`0<b<e^{-e}`$ and $`x\neq p`$, the subsequences of $`\mathrm{P}_n(x)`$ with $`n`$ even and with $`n`$ odd converge, one to $`\alpha`$ and the other to $`\beta`$; the even one tends to $`\alpha`$ if $`x<p`$ and to $`\beta`$ if $`x>p`$;

- \(b\) if $`e^{-e}\le b<1`$, then $`\mathrm{P}_n(x)\to p`$;

- \(c\) if $`1<b<e^{1/e}`$, then $`\mathrm{P}_n(x)\to\alpha_b`$ for $`x<\beta_b`$ and $`\mathrm{P}_n(x)\to+\infty`$ for $`x>\beta_b`$;

- \(d\) if $`b=e^{1/e}`$, then $`\mathrm{P}_n(x)\to e`$ for $`x\le e`$ and $`\mathrm{P}_n(x)\to+\infty`$ for $`x>e`$;

- \(e\) if $`b>e^{1/e}`$, then $`\mathrm{P}_n(x)\to+\infty`$.

*Proof.* For an increasing continuous function $`f`$, the sequence of iterates of $`x`$ is monotone, does not cross a fixed point, and, if bounded, converges to a fixed point. It increases when $`f(x)>x`$ and decreases when $`f(x)<x`$.

\(a\) Apply this to $`f=E^2`$, whose fixed points are $`\alpha<p<\beta`$. For $`t\le0`$ we have $`E^2(t)>0\ge t`$, so $`E^2(t)>t`$ for all $`t<\alpha`$. For $`t\ge1`$ we have $`E^2(t)<1\le t`$, so $`E^2(t)<t`$ for all $`t>\beta`$. Since $`\ln p/p=\ln b<-e`$, we have $`p<1/e`$, and $`(E^2)'(p)=(\ln p)^2>1`$. Therefore $`E^2(t)-t`$ is positive on $`(p,\beta)`$ and negative on $`(\alpha,p)`$. The iterates of $`E^2`$ converge to $`\alpha`$ if $`x<p`$ and to $`\beta`$ if $`x>p`$. The odd terms are the images by $`E`$ of the even ones and converge to the other number.

\(b\) Put $`\kappa=-\ln b\in(0,e]`$ and $`w=\kappa b^x`$. Then $`(E^2)'(x)=\kappa\,we^{-w}\le\kappa/e\le1`$, with equality for at most one $`x`$. So $`E^2(x)-x`$ is strictly decreasing, and it vanishes only at $`p`$. The iterates of $`E^2`$ converge to $`p`$ from every $`x`$, and by continuity the odd terms converge to $`E(p)=p`$.

\(c\) The function $`E(x)-x`$ is strictly convex and vanishes at $`\alpha_b`$ and $`\beta_b`$. It is negative between them and positive outside. Now $`f=E`$ is increasing, and the claim follows; for $`x>\beta_b`$ the sequence increases and has no fixed point to converge to.

\(d\) Here $`E(x)=e^{x/e}`$ is strictly convex and its tangent at $`x=e`$ is the line $`y=x`$. So $`E(x)>x`$ for $`x\neq e`$. For $`x<e`$ the sequence increases and stays below $`e`$, and for $`x>e`$ it increases without a fixed point to converge to.

\(e\) $`E(x)-x`$ has no zero and is positive, so the sequence increases without a fixed point to converge to. $`\square`$

At the critical bases the convergence is slow.

**Proposition 3.20.** If $`b=e^{1/e}`$ and $`x<e`$, then $`n\bigl(e-\mathrm{P}_n(x)\bigr)\to2e`$. If $`b=e^{-e}`$ and $`x\neq1/e`$, then $`\sqrt n\,\bigl|\mathrm{P}_n(x)-1/e\bigr|\to\sqrt6/e`$.

*Proof.* In the first case put $`u=e-x`$. Then $`E(x)=e\cdot e^{-u/e}`$, and one step takes $`u`$ to $`u-u^2/(2e)+O(u^3)`$. Hence $`1/u`$ increases by $`1/(2e)+O(u)`$ at each step. Since $`u\to0`$, the average increase tends to $`1/(2e)`$, and $`1/(nu_n)\to1/(2e)`$. In the second case put $`h=x-1/e`$. Then $`E^2(x)=\exp(-e^{-eh})`$, and expanding, $`E^2`$ takes $`h`$ to $`h-(e^2/6)h^3+O(h^4)`$. Hence $`1/h^2`$ increases by $`e^2/3+O(h)`$ at each double step, and $`1/(n h_n^2)\to e^2/6`$ along the even $`n`$. Since $`E'(1/e)=-1`$, the same limit holds along the odd $`n`$. $`\square`$

## 3.7. The domain of all orders

Which real numbers admit any number of logarithms?

**Definition 3.21.** $`D(b,\infty)`$ is the intersection of all the domains $`D(b,n)`$ with $`n\ge0`$.

The symbol $`\infty`$ stands here for the intersection; it is not a level of the operator. For $`0<b<1`$ and $`n\ge2`$ write $`D_n=(u_n,v_n)`$.

**Lemma 3.22** (limits of the endpoints)**.** Let $`0<b<1`$. If $`b<e^{-e}`$, then $`u_n\to\alpha`$, $`v_n\to\beta`$ and $`u_n<\alpha<\beta<v_n`$ for every $`n\ge2`$. If $`b\ge e^{-e}`$, then $`u_n\to p`$, $`v_n\to p`$ and $`u_n<p<v_n`$ for every $`n\ge2`$.

*Proof.* By nesting, $`u_n`$ does not decrease, $`v_n`$ does not increase and $`u_n<v_n`$. So they converge to numbers $`u\le v`$. From $`D_{n+1}=E(D_n)`$ we have $`u_{n+1}=E(v_n)`$ and $`v_{n+1}=E(u_n)`$, and by continuity $`E(v)=u`$ and $`E(u)=v`$.

If $`b\ge e^{-e}`$, Lemma 3.17 excludes $`u<v`$. So $`u=v`$ is a fixed point of $`E`$, that is, $`p`$. If $`b<e^{-e}`$, the function $`E`$ maps $`[\alpha,\beta]`$ onto itself, so $`[\alpha,\beta]=\mathrm{P}_n([\alpha,\beta])\subset D_n`$ for all $`n`$, and $`u\le\alpha<\beta\le v`$. By the uniqueness in Lemma 3.17, $`u=\alpha`$ and $`v=\beta`$. The inequalities are strict because $`D_n`$ is open and contains $`\alpha`$ and $`\beta`$ in the first case and $`p=\mathrm{P}_n(p)`$ in the second. $`\square`$

**Theorem 3.23.** The set $`D(b,\infty)`$ is as follows.

| Base            | $`D(b,\infty)`$                                            |
|:----------------|:---------------------------------------------------------|
| $`0<b<e^{-e}`$    | $`[\alpha,\beta]`$, the interval of the cycle of order two |
| $`e^{-e}\le b<1`$ | $`\{p\}`$, the fixed point of $`t\mapsto b^t`$               |
| $`1<b<e^{1/e}`$   | $`[\alpha_b,\infty)`$, from the smaller fixed point on     |
| $`b=e^{1/e}`$     | $`[e,\infty)`$                                             |
| $`b>e^{1/e}`$     | empty                                                    |

*Proof.* Let $`0<b<1`$. A real $`x`$ is in $`D(b,\infty)`$ if and only if $`u_n<x<v_n`$ for all $`n\ge2`$. By Lemma 3.22 this means $`\alpha\le x\le\beta`$ in the first range and $`x=p`$ in the second.

Let $`b>1`$. By Theorem 3.5, $`x\in D(b,\infty)`$ if and only if $`x>I_n`$ for all $`n\ge0`$. The numbers $`I_n=\mathrm{P}_n(0)`$ increase strictly (Corollary 3.6). By Theorem 3.19 with $`x=0`$, they tend to $`\alpha_b`$ if $`b<e^{1/e}`$, to $`e`$ if $`b=e^{1/e}`$ and to $`+\infty`$ if $`b>e^{1/e}`$. In the first two cases $`x>I_n`$ for all $`n`$ if and only if $`x`$ is at least the limit. In the last case no $`x`$ is above all $`I_n`$. $`\square`$

For example, $`D(1/16,\infty)=[1/4,1/2]`$, $`D(0.4,\infty)=\{0.5850\ldots\}`$, $`D(\sqrt2,\infty)=[2,\infty)`$, and $`D(2,\infty)`$ is empty. As $`b`$ increases to $`e^{-e}`$, the ratio $`\zeta`$ of (11) tends to $`1`$, both $`\alpha`$ and $`\beta`$ tend to $`1/e`$, and the interval $`[\alpha,\beta]`$ closes continuously to a point. At the base $`e^{1/e}`$ the change is a jump, from $`[e,\infty)`$ to the empty set.

#### Provenance.

For $`b\le e^{1/e}`$ the content of Theorem 3.23 is known. Toledo [22] determined for which starting values the infinite tower of logarithms $`\cdots\log_b\log_b\log_bx`$ converges, and for which ones a term is not positive and the tower stops. The sets that he finds are those of the table. The proof above was written without knowledge of that paper. We keep it because the endpoints of the domains are used in Section 8.

**Corollary 3.24** (invariance)**.** $`E(D(b,\infty))=D(b,\infty)`$, and $`D(b,\infty)`$ is the largest set $`S`$ of real numbers with $`E(S)=S`$. On $`D(b,\infty)`$ every $`\mathrm{L}_n`$, $`n\in\mathbb{Z}`$, is a bijection of the set onto itself, and $`\mathrm{L}_m(\mathrm{L}_n(x))=\mathrm{L}_{m+n}(x)`$ holds for all integers $`m`$ and $`n`$ without restriction.

*Proof.* Since $`E`$ is injective, the image of the intersection is the intersection of the images $`E(D_n)=D_{n+1}`$, $`n\ge0`$, which is $`D(b,\infty)`$, because $`D_0=\mathbb{R}`$ adds no condition. If $`E(S)=S`$, then $`S=\mathrm{P}_n(S)\subset D_n`$ for all $`n`$. The rest follows from Theorem 3.13. $`\square`$

The set $`D(b,n)`$ will be, for $`n\ge0`$, the set of admissible operands of $`\mathbin{\mathrm{M}(b,n)}`$ (Section 4). For a fixed level it is never empty. The critical bases appear when the same operand is wanted at every level $`n\ge0`$: this is possible for no real number if $`b>e^{1/e}`$, and only for $`p`$ if $`e^{-e}\le b<1`$.

**Corollary 3.25** (uniform convergence)**.** Let $`0<b<1`$. The functions $`\mathrm{P}_n`$ converge uniformly on $`\mathbb{R}`$ if and only if $`b\ge e^{-e}`$. The limit is then the constant $`p`$, and $`|\mathrm{P}_n(x)-p|<|I_{n-1}-I_{n-2}|`$ for all real $`x`$ and all $`n\ge2`$.

*Proof.* For $`n\ge2`$, both $`\mathrm{P}_n(x)`$ and $`p=\mathrm{P}_n(p)`$ lie in the open interval $`D_n`$, whose length is $`|I_{n-1}-I_{n-2}|=v_n-u_n`$. If $`b\ge e^{-e}`$, this length tends to $`0`$ by Lemma 3.22. If $`b<e^{-e}`$ and $`x\neq p`$, the sequence $`\mathrm{P}_n(x)`$ does not converge, by Theorem 3.19. $`\square`$

## 3.8. How many logarithms a number admits

**Definition 3.26.** For real $`x`$, the *maximal order* $`\nu_b(x)`$ is the largest $`n\ge0`$ for which $`\mathrm{L}_{b,n}(x)`$ exists, and $`\nu_b(x)=\infty`$ if $`x\in D(b,\infty)`$.

By Proposition 3.4, $`\nu_b(x)=n`$ if and only if $`\mathrm{L}_n(x)`$ exists and is $`\le0`$, that is, $`x\in\mathrm{P}_n((-\infty,0])`$. For $`b>1`$ this gives $`\nu_b(x)=0`$ for $`x\le0`$ and

```math
\nu_b(x)=n\ge1\quad\Longleftrightarrow\quad I_{n-1}<x\le I_n .
```

In these terms, Theorem 3.14 says that a composition of height $`h`$ exists at $`x`$ if and only if $`h\le\nu_b(x)`$.

For $`b>1`$, the function $`\log^*_b(x)`$ of computer science is the smallest $`n\ge0`$ for which $`\mathrm{L}_n(x)`$ exists and is at most $`1`$, with the value $`\infty`$ if there is none.

**Proposition 3.27.** Let $`b>1`$. If $`x>0`$, then $`\nu_b(x)=\log^*_b(x)+1`$, with $`\infty+1=\infty`$. If $`x\le0`$, both numbers are $`0`$.

*Proof.* The case $`x\le0`$ is immediate. Let $`x>0`$ and suppose that $`\log^*_b(x)=k`$ is finite. Then $`\mathrm{L}_k(x)\le1`$, and this value is positive: it is $`x`$ if $`k=0`$, and the logarithm of $`\mathrm{L}_{k-1}(x)>1`$ if $`k\ge1`$. So one more logarithm exists and its value is $`\le0`$. It is the last one, and $`\nu_b(x)=k+1`$. If $`\log^*_b(x)=\infty`$, every logarithm that exists is greater than $`1`$, so the next one exists, and $`\nu_b(x)=\infty`$. $`\square`$

For example, with $`b=2`$ and $`x=16`$ the successive values are $`16,4,2,1,0`$, so $`\log^*_2(16)=3`$ and $`\nu_2(16)=4`$. With $`b=\sqrt2`$ and $`x=2`$ every value is $`2`$, and both numbers are infinite. For $`0<b<1`$ the stopping rule of $`\log^*`$ has no such meaning, since $`\log_b x<0`$ for $`x>1`$, and $`\nu_b`$ is the natural count.

All the theorems, propositions, lemmas and corollaries of this section have been checked in Lean 4 with Mathlib, for the real numbers. Theorem 3.3, Proposition 3.4, Theorem 3.14 and the invariance and maximality of $`D(b,\infty)`$ in Corollary 3.24 are proved there also in the abstract setting of Theorem 2.4.

Some proofs in the file are different from the ones above. In Theorem 3.19(b), $`\mathrm{P}_{n+2}(x)`$ lies between the endpoints of $`D_{n+2}`$, and both tend to $`p`$. In Lemma 3.17, a cycle of order two gives $`E^2`$ three fixed points, and so two points where its derivative is $`1`$; with $`\kappa=-\ln b`$ and $`w=\kappa b^x`$ this derivative is $`\kappa\,we^{-w}\le\kappa/e`$, and if $`\kappa\le e`$ it is equal to $`1`$ for at most one $`x`$. That $`b`$ decreases with $`\zeta`$ follows from a comparison of the domains in two bases (Section 8.3). In Proposition 3.11, the Schwarzian derivative is found at once, by induction on $`n`$:

```math
S(\mathrm{P}_n)=-\frac{\lambda^2}2\sum_{k=0}^{n-1}\bigl(\mathrm{P}_k'\bigr)^2 .
```

# 4. General formula and algebraic properties

The recurrence of Definition 2.1 joins neighbouring levels. To compute $`x\mathbin{\mathrm{M}(b,5)}y`$ from it alone, one has to pass through the levels $`4`$, $`3`$, $`2`$ and $`1`$. The general formula makes the whole way at once: it goes to level $`0`$ with an iterated logarithm, adds, and comes back with an iterated exponential. From it we obtain the exact domain of every level and the algebraic laws.

As in Section 3, the base $`b`$ is fixed, and we write $`\mathrm{P}_n=\mathrm{P}_{b,n}`$, $`\mathrm{L}_n=\mathrm{L}_{b,n}`$, $`D_n=D(b,n)`$, $`I_n=I(b,n)`$ and $`n^+=\max(n,0)`$. Orders of $`\mathrm{P}`$ and $`\mathrm{L}`$ may be negative (Definition 3.12).

## 4.1. One formula for all integer levels

**Theorem 4.1** (general formula)**.** Let $`n`$ be an integer, and let $`x`$ and $`y`$ be real. Then $`x\mathbin{\mathrm{M}(b,n)}y`$ exists if and only if $`x`$ and $`y`$ are in $`D_{n^+}`$ and the sum $`\mathrm{L}_n(x)+\mathrm{L}_n(y)`$ is in $`D_{(-n)^+}`$. In that case

```math
x\mathbin{\mathrm{M}(b,n)}y=\mathrm{L}_{-n}\bigl(\mathrm{L}_n(x)+\mathrm{L}_n(y)\bigr) .
\tag{12}
```

*Proof.* For each integer $`n`$ let $`\circ_n`$ be the partial operation given by the right-hand side of (12), defined exactly when it makes sense: $`\mathrm{L}_n(x)`$ and $`\mathrm{L}_n(y)`$ exist when $`x,y\in D_{n^+}`$, and $`\mathrm{L}_{-n}`$ is defined on $`D_{(-n)^+}`$. We show that the family $`\circ_n`$ satisfies Definition 2.1. By the uniqueness in Theorem 2.4, it is then the family $`\mathbin{\mathrm{M}(b,n)}`$.

Condition (i) is clear, because $`\mathrm{L}_0`$ is the identity. For $`n\ge1`$ the operands are in $`D_n`$ and the value is in $`\mathrm{P}_n(\mathbb{R})=D_n`$, and $`D_n\subset(0,\infty)`$. This is condition (iii).

For condition (ii), let $`n`$ be an integer and let $`x`$ and $`y`$ be real. By Theorem 3.13, applied to $`\mathrm{L}_n\circ\mathrm{L}_{-1}`$, the number $`b^x`$ is in $`D_{n^+}`$ if and only if $`x\in D_{(n-1)^+}`$, and then $`\mathrm{L}_n(b^x)=\mathrm{L}_{n-1}(x)`$. The same holds for $`y`$. So the operands $`b^x,b^y`$ at level $`n`$ and the operands $`x,y`$ at level $`n-1`$ satisfy the same condition and give the same sum

```math
s=\mathrm{L}_n(b^x)+\mathrm{L}_n(b^y)=\mathrm{L}_{n-1}(x)+\mathrm{L}_{n-1}(y) .
```

The value $`b^x\circ_n b^y=\mathrm{L}_{-n}(s)`$ exists and is positive if and only if $`\mathrm{L}_1(\mathrm{L}_{-n}(s))`$ exists. By Theorem 3.13, this happens if and only if $`s\in D_k`$ with $`k=\max(0,-n,1-n)=(1-n)^+`$, and then $`\log_b\bigl(b^x\circ_n b^y\bigr)=\mathrm{L}_{1-n}(s)`$. But $`s\in D_{(1-n)^+}`$ is the condition for the existence of $`x\circ_{n-1}y`$, and $`\mathrm{L}_{1-n}(s)`$ is its value. This is condition (ii). $`\square`$

Theorem 4.1 uses one operation only, addition. The level says how many logarithms are taken before the sum and how many exponentials after it; at the negative levels the two exchange places. Written out, it says the following.

**Corollary 4.2** (domains)**.**

- \(a\) If $`n\ge0`$, then $`x\mathbin{\mathrm{M}(b,n)}y`$ exists if and only if $`x,y\in D_n`$. Then

```math
x\mathbin{\mathrm{M}(b,n)}y=\mathrm{P}_n\bigl(\mathrm{L}_n(x)+\mathrm{L}_n(y)\bigr),
```

the value is in $`D_n`$, and $`\mathrm{L}_n\bigl(x\mathbin{\mathrm{M}(b,n)}y\bigr)=\mathrm{L}_n(x)+\mathrm{L}_n(y)`$.

- \(b\) If $`k\ge1`$, then $`x\mathbin{\mathrm{M}(b,-k)}y`$ exists if and only if $`\mathrm{P}_k(x)+\mathrm{P}_k(y)\in D_k`$, and then

```math
x\mathbin{\mathrm{M}(b,-k)}y=\mathrm{L}_k\bigl(\mathrm{P}_k(x)+\mathrm{P}_k(y)\bigr) .
```

- \(c\) The operation $`\mathbin{\mathrm{M}(b,-k)}`$, $`k\ge1`$, is defined for all real $`x`$ and $`y`$ if $`b>1`$ or $`k=1`$, and is not defined for all real $`x`$ and $`y`$ if $`0<b<1`$ and $`k\ge2`$.

*Proof.* Parts (a) and (b) are Theorem 4.1 for $`n\ge0`$ and for $`n=-k`$. For (c), let $`s=\mathrm{P}_k(x)+\mathrm{P}_k(y)`$. If $`b>1`$, then $`D_k=(I_{k-1},\infty)`$ with $`I_{k-1}\ge0`$ (Theorem 3.5), and $`s>\mathrm{P}_k(x)>I_{k-1}`$. If $`k=1`$, then $`D_1=(0,\infty)`$ and $`s>0`$. If $`0<b<1`$ and $`k\ge2`$, then $`D_k=(u_k,v_k)`$ is bounded, with $`0\le u_k<v_k`$. Choose $`t\in D_k`$ with $`t>v_k/2`$ and put $`x=y=\mathrm{L}_k(t)`$. Then $`s=2t>v_k`$, and $`s\notin D_k`$. $`\square`$

So the restriction changes sides with the sign of the level. At the levels $`n\ge1`$ the operands are restricted, and the value always exists. At the negative levels the operands are free, and it is the sum that must admit enough logarithms. Section 8 studies this condition for $`0<b<1`$.

**Corollary 4.3** (product form)**.** Let $`n\ge1`$ and $`x,y\in D_n`$. Then

```math
x\mathbin{\mathrm{M}(b,n)}y=\mathrm{P}_{n-1}\bigl(\mathrm{L}_{n-1}(x)\cdot\mathrm{L}_{n-1}(y)\bigr) .
```

*Proof.* The numbers $`X=\mathrm{L}_{n-1}(x)`$ and $`Y=\mathrm{L}_{n-1}(y)`$ are positive, because they have logarithms. By Corollary 4.2, the value is $`\mathrm{P}_{n-1}\bigl(b^{\log_bX+\log_bY}\bigr)=\mathrm{P}_{n-1}(XY)`$. $`\square`$

The form with a sum uses $`n`$ applications and the form with a product uses $`n-1`$. Seen from level $`n\ge0`$ through the coordinate $`\mathrm{L}_n`$, therefore, $`\mathbin{\mathrm{M}(b,n)}`$ is addition and $`\mathbin{\mathrm{M}(b,n+1)}`$ is multiplication of positive numbers.

**Example 4.4.** For $`4\mathbin{\mathrm{M}(2,2)}16`$ we have $`\mathrm{L}_{2,2}(4)=1`$ and $`\mathrm{L}_{2,2}(16)=2`$. The sum is $`3`$ and the value is $`\mathrm{P}_{2,2}(3)=2^{2^3}=256`$. For $`b=1/2`$ and the operands $`1/4`$ and $`1/16`$, the coordinates are $`-1`$ and $`-2`$, and $`\tfrac14\mathbin{\mathrm{M}(\tfrac12,2)}\tfrac1{16}=\mathrm{P}_{1/2,2}(-3)=(1/2)^8=1/256`$.

**Remark 4.5** (Provenance)**.** Formula (12) is in Carroll [5] for base $`e`$ and in Heiber [12] for $`b>1`$. The statement above adds the exact condition of existence on the real numbers, for every base.

## 4.2. Going down several levels

The general formula goes from level $`n`$ to level $`0`$. One can also stop on the way, or go beyond level $`0`$.

**Theorem 4.6** (descent by $`k`$ levels)**.** Let $`n`$ be an integer, $`k\ge0`$ and $`x,y\in D_k`$. The value $`\mathrm{L}_k(x)\mathbin{\mathrm{M}(b,n-k)}\mathrm{L}_k(y)`$ exists if and only if $`x\mathbin{\mathrm{M}(b,n)}y`$ exists and is in $`D_k`$. In that case

```math
\mathrm{L}_k\bigl(x\mathbin{\mathrm{M}(b,n)}y\bigr)=\mathrm{L}_k(x)\mathbin{\mathrm{M}(b,n-k)}\mathrm{L}_k(y) .
\tag{13}
```

*Proof.* We use induction on $`k`$. For $`k=0`$ there is nothing to prove. Suppose that the statement holds for $`k`$, and let $`x,y\in D_{k+1}`$. Put $`x'=\mathrm{L}_k(x)`$ and $`y'=\mathrm{L}_k(y)`$, which are positive, and $`m=n-k`$. By condition (ii) of Definition 2.1, $`\log_bx'\mathbin{\mathrm{M}(b,m-1)}\log_by'`$ exists if and only if $`x'\mathbin{\mathrm{M}(b,m)}y'`$ exists and is positive, and then it is the logarithm of $`x'\mathbin{\mathrm{M}(b,m)}y'`$. By the induction hypothesis, $`x'\mathbin{\mathrm{M}(b,m)}y'`$ exists if and only if $`z=x\mathbin{\mathrm{M}(b,n)}y`$ exists and is in $`D_k`$, and then it is equal to $`\mathrm{L}_k(z)`$. The number $`\mathrm{L}_k(z)`$ is positive if and only if $`z\in D_{k+1}`$, and its logarithm is $`\mathrm{L}_{k+1}(z)`$. $`\square`$

Read in the other direction, the theorem goes up: if $`x\mathbin{\mathrm{M}(b,n)}y`$ exists, then for every $`k\ge0`$

```math
\mathrm{P}_k(x)\mathbin{\mathrm{M}(b,n+k)}\mathrm{P}_k(y)=\mathrm{P}_k\bigl(x\mathbin{\mathrm{M}(b,n)}y\bigr) .
\tag{14}
```

Indeed, $`\mathrm{P}_k(x)`$ and $`\mathrm{P}_k(y)`$ are in $`D_k`$, and (13) applies to them at level $`n+k`$. The case $`k=n\ge0`$ of (13) is Corollary 4.2(a), the case $`k=1`$ is the recurrence, and $`n=0`$, $`k=1`$ is the logarithm of a sum, (3).

**Example 4.7.** Let $`b=2`$. Then $`16\mathbin{\mathrm{M}(2,3)}256=2^{64}`$. Two logarithms take the operands to $`2`$ and $`3`$ and the level to $`1`$, and in fact $`\mathrm{L}_{2,2}(2^{64})=6=2\cdot3`$.

The condition that the value be in $`D_k`$ cannot be dropped. Let $`b=1/2`$, $`n=0`$ and $`k=2`$. The operands $`x=y=0.9`$ are in $`D(\tfrac12,2)=(0,1)`$, but the sum $`1.8`$ is not. So $`\mathrm{L}_{1/2,2}(1.8)`$ does not exist, and neither does the operation of level $`-2`$ on the right-hand side of (13).

With $`n`$ logarithms the operation of level $`n`$ becomes addition. With one more logarithm it becomes the Marta operation.

**Corollary 4.8.** Let $`n\ge0`$ and $`x,y\in D_{n+1}`$. For every base,

```math
\mathrm{L}_{n+1}\bigl(x\mathbin{\mathrm{M}(b,n)}y\bigr)=\mathrm{L}_{n+1}(x)\mathbin{\mathrm{M}(b,-1)}\mathrm{L}_{n+1}(y) .
```

*Proof.* This is Theorem 4.6 with $`k=n+1`$. The right-hand side exists, because level $`-1`$ is defined for all real operands (Corollary 4.2(c)). $`\square`$

For $`n=0`$ this is (3). For $`n=1`$ it gives the double logarithm of a product, $`\log_b\log_b(xy)=\log_b\log_bx\mathbin{\mathrm{M}(b,-1)}\log_b\log_by`$, for $`x,y\in D_2`$.

## 4.3. Algebraic laws

For $`n\ge0`$ and $`x\in D_n`$ we call $`X=\mathrm{L}_n(x)`$ the *coordinate* of $`x`$ at level $`n`$. By Corollary 4.2(a), the coordinate of $`x\mathbin{\mathrm{M}(b,n)}y`$ is $`X+Y`$. Since $`\mathrm{L}_n`$ is injective, laws can be checked on the coordinates.

**Theorem 4.9.** Let $`n\ge0`$ and $`x,y,z\in D_n`$.

- \(a\) $`x\mathbin{\mathrm{M}(b,n)}y=y\mathbin{\mathrm{M}(b,n)}x`$.

- \(b\) $`\bigl(x\mathbin{\mathrm{M}(b,n)}y\bigr)\mathbin{\mathrm{M}(b,n)}z=x\mathbin{\mathrm{M}(b,n)}\bigl(y\mathbin{\mathrm{M}(b,n)}z\bigr)`$.

- \(c\) If $`x\mathbin{\mathrm{M}(b,n)}z=y\mathbin{\mathrm{M}(b,n)}z`$, then $`x=y`$.

- \(d\) $`x\mathbin{\mathrm{M}(b,n)}y`$ is continuous and strictly increasing in each operand.

- \(e\) $`x\mathbin{\mathrm{M}(b,n)}x=x`$ if and only if $`x=I_n`$.

*Proof.* Parts (a) to (c) are $`X+Y=Y+X`$, $`(X+Y)+Z=X+(Y+Z)`$ and the cancellation law of addition. For (d), $`\mathrm{L}_n`$ and $`\mathrm{P}_n`$ are continuous, and either both are increasing or both are decreasing (Proposition 3.8). For (e), $`X+X=X`$ means $`X=0`$, that is, $`x=\mathrm{P}_n(0)=I_n`$. $`\square`$

The ordinary power has neither of the first two properties: $`2^3\neq3^2`$, and $`(2^2)^3=64`$ while $`2^{(2^3)}=256`$. Level $`2`$ has both. By Proposition 2.7, what destroys them is the replacement of one of the two operands by $`b^y`$.

**Theorem 4.10** (group structure)**.** For every $`n\ge0`$, the set $`D_n`$ with the operation $`\mathbin{\mathrm{M}(b,n)}`$ is an abelian group, and $`\mathrm{L}_n`$ is an isomorphism onto $`(\mathbb{R},+)`$. The neutral element is $`I_n`$, and the inverse of $`x`$ is $`\mathrm{P}_n\bigl(-\mathrm{L}_n(x)\bigr)`$.

*Proof.* By Theorem 3.3, $`\mathrm{L}_n`$ is a bijection from $`D_n`$ onto $`\mathbb{R}`$, and it carries $`\mathbin{\mathrm{M}(b,n)}`$ to addition. The neutral element corresponds to $`0`$ and the inverse of $`x`$ to $`-\mathrm{L}_n(x)`$. $`\square`$

Taken alone, then, no level has an algebra of its own: all the groups $`\bigl(D(b,n),\mathbin{\mathrm{M}(b,n)}\bigr)`$, for all bases and all $`n\ge0`$, are isomorphic. What the family adds is the relation between levels.

**Theorem 4.11** (distributivity)**.** Let $`n\ge0`$ and $`x,y,z\in D_{n+1}`$. Then

```math
x\mathbin{\mathrm{M}(b,n+1)}\bigl(y\mathbin{\mathrm{M}(b,n)}z\bigr)
  =\bigl(x\mathbin{\mathrm{M}(b,n+1)}y\bigr)\mathbin{\mathrm{M}(b,n)}\bigl(x\mathbin{\mathrm{M}(b,n+1)}z\bigr) ,
```

and all the operations in this formula exist.

*Proof.* Let $`X`$, $`Y`$ and $`Z`$ be the coordinates at level $`n`$. They are positive, because $`x,y,z\in D_{n+1}`$. An element of $`D_n`$ is in $`D_{n+1}`$ exactly when its coordinate at level $`n`$ is positive. As $`Y+Z`$, $`XY`$ and $`XZ`$ are positive, all the operations exist. By Corollary 4.3, the operation $`\mathbin{\mathrm{M}(b,n+1)}`$ multiplies the coordinates at level $`n`$, and the formula is $`X(Y+Z)=XY+XZ`$. $`\square`$

For $`n=0`$ this is the usual distributive law $`x(y+z)=xy+xz`$. For $`n=1`$ it is $`x\mathbin{\mathrm{M}(b,2)}(yz)=\bigl(x\mathbin{\mathrm{M}(b,2)}y\bigr)\bigl(x\mathbin{\mathrm{M}(b,2)}z\bigr)`$ or, in ordinary powers, $`(yz)^w=y^wz^w`$ with $`w=\log_bx`$.

**Example 4.12.** Let $`b=2`$. At the levels $`2`$ and $`1`$, $`8\mathbin{\mathrm{M}(2,2)}(4\cdot16)=2^{3\cdot6}=262144`$, and $`\bigl(8\mathbin{\mathrm{M}(2,2)}4\bigr)\bigl(8\mathbin{\mathrm{M}(2,2)}16\bigr)=64\cdot4096=262144`$. At the levels $`3`$ and $`2`$, $`16\mathbin{\mathrm{M}(2,3)}\bigl(4\mathbin{\mathrm{M}(2,2)}16\bigr)=16\mathbin{\mathrm{M}(2,3)}256=2^{64}`$, and $`\bigl(16\mathbin{\mathrm{M}(2,3)}4\bigr)\mathbin{\mathrm{M}(2,2)}\bigl(16\mathbin{\mathrm{M}(2,3)}16\bigr)=16\mathbin{\mathrm{M}(2,2)}65536
=2^{4\cdot16}=2^{64}`$.

The group of level $`n`$ lives on $`D_n`$ and that of level $`n+1`$ on the smaller set $`D_{n+1}`$. This is not a defect of the choice of the domains.

**Theorem 4.13.** Let $`n>m\ge0`$. No set of real numbers is a group both for $`\mathbin{\mathrm{M}(b,m)}`$ and for $`\mathbin{\mathrm{M}(b,n)}`$, taken on their natural domains.

*Proof.* Suppose that $`S`$ is a group for both operations. The neutral element of $`S`$ for $`\mathbin{\mathrm{M}(b,m)}`$ is idempotent, so it is $`I_m`$ by Theorem 4.9(e). Since $`\mathbin{\mathrm{M}(b,n)}`$ is defined on all of $`S`$, we have $`S\subset D_n\subset D_{m+1}`$. But $`\mathrm{L}_m(I_m)=0`$ has no logarithm, so $`I_m\notin D_{m+1}`$, a contradiction. $`\square`$

For $`m=0`$ and $`n=1`$, the theorem says that $`0`$, the neutral element of addition, is outside the multiplicative group. Section 5 extends the operation of level $`n+1`$ to $`D_n`$, where $`I_n`$ becomes an absorbing element.

**Remark 4.14** (Negative levels)**.** The laws pass to the negative levels, with care for existence. Let $`k\ge1`$ and let $`x`$, $`y`$ and $`z`$ be real. The function $`\mathrm{P}_k`$ carries $`\mathbin{\mathrm{M}(b,-k)}`$ to addition and $`\mathbin{\mathrm{M}(b,-k+1)}`$ to multiplication, whenever the values exist. Hence $`\mathbin{\mathrm{M}(b,-k)}`$ is commutative and has the cancellation property. It is also associative in a strong sense: $`\bigl(x\mathbin{\mathrm{M}(b,-k)}y\bigr)\mathbin{\mathrm{M}(b,-k)}z`$ exists if and only if $`x\mathbin{\mathrm{M}(b,-k)}\bigl(y\mathbin{\mathrm{M}(b,-k)}z\bigr)`$ exists, and then they are equal. Indeed, both exist exactly when $`\mathrm{P}_k(x)+\mathrm{P}_k(y)+\mathrm{P}_k(z)\in D_k`$, because the three terms are positive and $`D_k`$ is an interval. The distributive law

```math
x\mathbin{\mathrm{M}(b,-k+1)}\bigl(y\mathbin{\mathrm{M}(b,-k)}z\bigr)
  =\bigl(x\mathbin{\mathrm{M}(b,-k+1)}y\bigr)\mathbin{\mathrm{M}(b,-k)}\bigl(x\mathbin{\mathrm{M}(b,-k+1)}z\bigr)
```

holds whenever both sides exist, which is always the case if $`b>1`$. If $`0<b<1`$, one side can exist without the other: for $`b=1/2`$, $`k=2`$, $`x=0`$ and $`y=z=1`$, the right-hand side is $`1`$ and the left-hand side does not exist.

**Remark 4.15** (Provenance)**.** For base $`e`$, associativity, commutativity and the distributivity between adjacent levels are in Carroll [5]; for $`b>1`$ see also Heiber [12]. Heiber [11] proves that the direct distributive law fails between levels at distance two or more.

All the theorems and corollaries of this section have been checked in Lean 4 with Mathlib, for the real numbers. Theorems 4.1, 4.6 and 4.11, Corollary 4.3 and parts (a), (b), (c) and (e) of Theorem 4.9 are proved there in the abstract setting described after Theorem 2.4. The laws of the negative levels in Remark 4.14 have been checked too, with the example in which only one side of the distributive law exists.

# 5. Neutral element, inverse operation, absorbing element

Addition has the neutral element $`0`$ and is undone by subtraction. Multiplication has the neutral element $`1`$, is undone by division, and has the absorbing element $`0`$. This section finds the corresponding objects at every level. The base $`b`$ is fixed, and the notation of Section 4 is kept.

## 5.1. The ladder of neutral elements

A number $`w`$ of $`D_n`$ is *neutral* for $`\mathbin{\mathrm{M}(b,n)}`$ if $`x\mathbin{\mathrm{M}(b,n)}w=x`$ for every $`x\in D_n`$.

**Theorem 5.1.** Let $`n\ge0`$.

- \(a\) $`I_n=\mathrm{P}_n(0)`$ is the only neutral element of $`\mathbin{\mathrm{M}(b,n)}`$.

- \(b\) $`I_0=0`$ and $`I_{n+1}=b^{I_n}`$.

- \(c\) Different levels have different neutral elements: if $`n>m\ge0`$, then $`I_n\neq I_m`$.

*Proof.* (a) By Theorem 4.10, $`I_n`$ is the neutral element of the group $`D_n`$, and a group has only one. (b) This is the definition of $`\mathrm{P}_{n+1}`$. (c) If $`\mathrm{P}_n(0)=\mathrm{P}_m(0)`$, then $`\mathrm{P}_{n-m}(0)=0`$, because $`\mathrm{P}_n=\mathrm{P}_m\circ\mathrm{P}_{n-m}`$ and $`\mathrm{P}_m`$ is injective. But $`n-m\ge1`$, and $`\mathrm{P}_{n-m}(0)`$ is a power of $`b`$, which is positive. $`\square`$

The neutral elements form a ladder, in which each step is one exponential:

```math
0,\quad 1,\quad b,\quad b^b,\quad b^{b^b},\ \ldots
```

For $`b=2`$ they are $`0,1,2,4,16,65536,\ldots`$, and for $`b=0.4`$ they are $`0`$, $`1`$, $`0.4`$, $`0.6931\ldots`$, $`0.5298\ldots`$, $`0.6153\ldots`$ By Corollary 3.6 the ladder is increasing if $`b>1`$ and alternating if $`0<b<1`$. By Theorem 3.19 with $`x=0`$, it converges if and only if $`e^{-e}\le b\le e^{1/e}`$. By Theorem 3.5, for $`n\ge1`$ the neutral element $`I_{n-1}`$ of one level is an endpoint of the domain $`D_n`$ of the next level. It is therefore the first point that is met when the domain is enlarged; we return to it in Section 5.5.

**Remark 5.2.** Part (c) is a property of this family and not of all operations. On $`\mathbb{R}`$, $`x+y`$ and $`\sqrt[3]{x^3+y^3}`$ are different operations with the same neutral element $`0`$.

Read downwards, the ladder is $`I_{n-1}=\log_bI_n`$, and it stops at $`I_0=0`$, which has no real logarithm. This is not an accident of the formula.

**Proposition 5.3.** Let $`k\ge1`$. For no real numbers $`x`$ and $`w`$ is $`x\mathbin{\mathrm{M}(b,-k)}w`$ equal to $`x`$ or to $`w`$. In particular, no real number is neutral, and none is absorbing, at a negative level.

*Proof.* By Corollary 4.2(b), $`x\mathbin{\mathrm{M}(b,-k)}w=x`$ would give $`\mathrm{P}_k(x)+\mathrm{P}_k(w)=\mathrm{P}_k(x)`$, that is, $`\mathrm{P}_k(w)=0`$. But $`\mathrm{P}_k`$ takes only positive values, because $`k\ge1`$. The other case is the same, by commutativity. $`\square`$

So the search for neutral elements at the negative levels has to leave the real numbers. It is the subject of Sections 9 and 10.

## 5.2. The inverse operation

**Definition 5.4.** Let $`n`$ be an integer, and let $`x`$ and $`y`$ be real. We write $`x\mathbin{\mathrm{W}(b,n)}y`$ for the real number $`z`$ such that

```math
z\mathbin{\mathrm{M}(b,n)}y=x ,
```

if there is exactly one.

Since $`\mathbin{\mathrm{M}(b,n)}`$ is commutative, one inverse operation is enough for each level. Its formula is that of $`\mathbin{\mathrm{M}(b,n)}`$ with a minus sign.

**Theorem 5.5.** Let $`n`$ be an integer, and let $`x`$ and $`y`$ be real. The equation $`z\mathbin{\mathrm{M}(b,n)}y=x`$ has at most one real solution $`z`$. It has one if and only if $`x`$ and $`y`$ are in $`D_{n^+}`$ and the difference $`\mathrm{L}_n(x)-\mathrm{L}_n(y)`$ is in $`D_{(-n)^+}`$. In that case

```math
x\mathbin{\mathrm{W}(b,n)}y=\mathrm{L}_{-n}\bigl(\mathrm{L}_n(x)-\mathrm{L}_n(y)\bigr) .
\tag{15}
```

*Proof.* By Theorem 4.1, the equation says that $`z,y\in D_{n^+}`$, that $`s=\mathrm{L}_n(z)+\mathrm{L}_n(y)`$ is in $`D_{(-n)^+}`$ and that $`\mathrm{L}_{-n}(s)=x`$. Since $`\mathrm{L}_{-n}`$ is a bijection from $`D_{(-n)^+}`$ onto $`D_{n^+}`$ with inverse $`\mathrm{L}_n`$, the last two conditions together say that $`x\in D_{n^+}`$ and $`s=\mathrm{L}_n(x)`$. So the equation is equivalent to $`x,y,z\in D_{n^+}`$ and $`\mathrm{L}_n(z)=\mathrm{L}_n(x)-\mathrm{L}_n(y)`$. As $`\mathrm{L}_n`$ maps $`D_{n^+}`$ bijectively onto $`D_{(-n)^+}`$, there is such a $`z`$ if and only if the difference is in $`D_{(-n)^+}`$, and then it is unique and given by (15). $`\square`$

If $`n\ge0`$, the condition on the difference is empty, and $`x\mathbin{\mathrm{W}(b,n)}y`$ exists for all $`x`$ and $`y`$ in $`D_n`$. If $`n=-k<0`$, the operands are free and the condition is $`\mathrm{P}_k(x)-\mathrm{P}_k(y)\in D_k`$. This can fail also for $`b>1`$. At level $`-1`$,

```math
x\mathbin{\mathrm{W}(b,-1)}y=\log_b(b^x-b^y)\qquad\text{exists if and only if } b^x>b^y .
```

At level $`-2`$ with $`b=2`$, $`1\mathbin{\mathrm{W}(2,-2)}0=\log_2\log_2(4-2)=0`$, while $`0\mathbin{\mathrm{W}(2,-2)}1`$ does not exist.

**Corollary 5.6** (recurrence)**.** Let $`n\ge0`$ and $`x,y\in D_n`$. Then $`b^x\mathbin{\mathrm{W}(b,n+1)}b^y=b^{\,x\mathbin{\mathrm{W}(b,n)}y}`$.

*Proof.* $`\mathrm{L}_{n+1}(b^x)=\mathrm{L}_n(x)`$, the same holds for $`y`$, and $`\mathrm{P}_{n+1}(t)=b^{\mathrm{P}_n(t)}`$. $`\square`$

Thus $`\mathbin{\mathrm{W}(b,n)}`$ satisfies the recurrence of $`\mathbin{\mathrm{M}(b,n)}`$. Starting from subtraction, it gives division at level $`1`$.

**Proposition 5.7** (laws of the inverse operation)**.** Let $`n\ge0`$ and $`x,y,z\in D_n`$.

- \(a\) $`\bigl(x\mathbin{\mathrm{M}(b,n)}y\bigr)\mathbin{\mathrm{W}(b,n)}y=x`$ and $`\bigl(x\mathbin{\mathrm{W}(b,n)}y\bigr)\mathbin{\mathrm{M}(b,n)}y=x`$.

- \(b\) $`x\mathbin{\mathrm{W}(b,n)}x=I_n`$ and $`x\mathbin{\mathrm{W}(b,n)}I_n=x`$.

- \(c\) $`\bigl(x\mathbin{\mathrm{W}(b,n)}y\bigr)\mathbin{\mathrm{W}(b,n)}z=x\mathbin{\mathrm{W}(b,n)}\bigl(y\mathbin{\mathrm{M}(b,n)}z\bigr)`$.

- \(d\) $`x\mathbin{\mathrm{W}(b,n)}y=y\mathbin{\mathrm{W}(b,n)}x`$ if and only if $`x=y`$.

- \(e\) $`\bigl(x\mathbin{\mathrm{W}(b,n)}y\bigr)\mathbin{\mathrm{W}(b,n)}z=x\mathbin{\mathrm{W}(b,n)}\bigl(y\mathbin{\mathrm{W}(b,n)}z\bigr)`$ if and only if $`z=I_n`$.

- \(f\) $`x\mathbin{\mathrm{W}(b,n)}y`$ is strictly increasing in $`x`$ and strictly decreasing in $`y`$.

*Proof.* Let $`X`$, $`Y`$ and $`Z`$ be the coordinates at level $`n`$. Parts (a) to (c) are $`X+Y-Y=X`$, $`X-Y+Y=X`$, $`X-X=0`$, $`X-0=X`$ and $`(X-Y)-Z=X-(Y+Z)`$. In (d), $`X-Y=Y-X`$ means $`X=Y`$. In (e), $`X-Y-Z=X-Y+Z`$ means $`Z=0`$. In (f), $`\mathrm{L}_n`$ and $`\mathrm{P}_n`$ are both increasing or both decreasing (Proposition 3.8), and $`X-Y`$ increases with $`X`$ and decreases with $`Y`$. $`\square`$

So $`\mathbin{\mathrm{W}(b,n)}`$ is neither commutative nor associative, and $`I_n`$ is neutral for it only on the right.

## 5.3. Inverse elements

For $`n\ge0`$ and $`x\in D_n`$, the *inverse* of $`x`$ at level $`n`$ is

```math
\mathrm{V}(b,n;x)=I_n\mathbin{\mathrm{W}(b,n)}x=\mathrm{P}_n\bigl(-\mathrm{L}_n(x)\bigr) .
```

It is the inverse of $`x`$ in the group of Theorem 4.10: the only $`w\in D_n`$ with $`x\mathbin{\mathrm{M}(b,n)}w=I_n`$.

**Corollary 5.8.** Let $`n\ge0`$ and $`x,y\in D_n`$.

- \(a\) $`x\mathbin{\mathrm{W}(b,n)}y=x\mathbin{\mathrm{M}(b,n)}\mathrm{V}(b,n;y)`$.

- \(b\) $`\mathrm{V}(b,n;\mathrm{V}(b,n;x))=x`$.

- \(c\) $`\mathrm{V}(b,n;x\mathbin{\mathrm{M}(b,n)}y)=\mathrm{V}(b,n;x)\mathbin{\mathrm{M}(b,n)}\mathrm{V}(b,n;y)`$.

- \(d\) $`\mathrm{V}(b,n;x)=x`$ if and only if $`x=I_n`$.

- \(e\) $`\mathrm{V}(b,n+1;b^x)=b^{\,\mathrm{V}(b,n;x)}`$.

*Proof.* In coordinates, the first four are $`X-Y=X+(-Y)`$, $`-(-X)=X`$, $`-(X+Y)=(-X)+(-Y)`$, and the fact that $`-X=X`$ only for $`X=0`$. The last is Corollary 5.6 with $`b^{I_n}=I_{n+1}`$. $`\square`$

Table 2 gives the first levels. At level $`1`$ the base disappears, as in multiplication. For $`0<b<1`$ nothing changes: with $`b=1/2`$, $`\tfrac14\mathbin{\mathrm{W}(\tfrac12,2)}\tfrac18=(\tfrac12)^{2/3}=0.6299\ldots`$, which is in $`D(\tfrac12,2)=(0,1)`$.

| Level | $`x\mathbin{\mathrm{W}(b,n)}y`$                             |             $`\mathrm{V}(b,n;x)`$             | $`256\mathbin{\mathrm{W}(2,n)}16`$ | $`\mathrm{V}(2,n;16)`$ |
|:-----:|:----------------------------------------------------------|:-------------------------------------------:|:--------------------------------:|:--------------------:|
|  $`0`$  | $`x-y`$                                                     |                    $`-x`$                     |              $`240`$               |        $`-16`$         |
|  $`1`$  | $`x/y`$                                                     |                    $`1/x`$                    |               $`16`$               |        $`1/16`$        |
|  $`2`$  | $`b^{\log_bx/\log_by}`$                                     |               $`b^{1/\log_bx}`$               |               $`4`$                |    $`1.1892\ldots`$    |
|  $`3`$  | $`\mathrm{P}_2\bigl(\mathrm{L}_2(x)/\mathrm{L}_2(y)\bigr)`$ | $`\mathrm{P}_2\bigl(1/\mathrm{L}_2(x)\bigr)`$ |          $`7.1029\ldots`$          |    $`2.6651\ldots`$    |

Table 2. The inverse operation and the inverse element at the levels $`0`$ to $`3`$. The last two columns have $`b=2`$.

## 5.4. The root and the logarithm

The ordinary power is not commutative, and so it has two inverse operations: the root, which recovers the base of the power, and the logarithm, which recovers the exponent. Both come from the single operation $`\mathbin{\mathrm{W}(b,2)}`$.

**Proposition 5.9.** Let $`x,w\in D_2`$ and $`y>0`$. Then

```math
x\mathbin{\mathrm{W}(b,2)}b^y=x^{1/y}\qquad\text{and}\qquad \log_b\bigl(x\mathbin{\mathrm{W}(b,2)}w\bigr)=\log_wx .
```

*Proof.* As $`b^y\in D_2`$, the first value is $`b^{\log_bx/y}=x^{1/y}`$. The second is $`\log_bx/\log_bw=\log_wx`$. $`\square`$

For example, $`8\mathbin{\mathrm{W}(2,2)}2^3=2`$ is the cube root of $`8`$, and $`8\mathbin{\mathrm{W}(2,2)}4=2^{3/2}`$, where $`3/2=\log_48`$.

## 5.5. Extension of the domain and the absorbing element

On a set $`S`$ on which $`\mathbin{\mathrm{M}(b,n)}`$ is defined for all pairs, an element $`A`$ is *absorbing* if $`x\mathbin{\mathrm{M}(b,n)}A=A`$ for every $`x\in S`$. There is at most one: if $`A`$ and $`A'`$ are absorbing, then $`A\mathbin{\mathrm{M}(b,n)}A'`$ is equal to both.

**Proposition 5.10.** For $`n\ge0`$, $`\mathbin{\mathrm{M}(b,n)}`$ has no absorbing element on its natural domain $`D_n`$.

*Proof.* If $`x\mathbin{\mathrm{M}(b,n)}A=A`$ for one $`x\in D_n`$, then $`\mathrm{L}_n(x)+\mathrm{L}_n(A)=\mathrm{L}_n(A)`$, so $`\mathrm{L}_n(x)=0`$ and $`x=I_n`$. But $`D_n`$ has other elements. $`\square`$

At level $`1`$ this is no contradiction with $`x\cdot0=0`$, since $`0`$ is not in $`D_1=(0,\infty)`$. To find the absorbing element, one has to enlarge the domain. For $`n\ge1`$, Corollary 4.3 gives

```math
x\mathbin{\mathrm{M}(b,n)}y=\mathrm{P}_{n-1}\bigl(\mathrm{L}_{n-1}(x)\cdot\mathrm{L}_{n-1}(y)\bigr)\qquad(x,y\in D_n),
\tag{16}
```

where both factors are positive. The right-hand side makes sense for factors of any sign, that is, for all $`x`$ and $`y`$ in the larger set $`D_{n-1}`$. We call it the *extended operation* of level $`n`$. In the rest of this subsection, $`\mathbin{\mathrm{M}(b,n)}`$ with $`n\ge1`$ also denotes the extended operation, which agrees with the former one on $`D_n`$; in the other sections the natural domain is kept. At level $`1`$ the extended operation is the multiplication of all real numbers. At level $`2`$ it is $`b^{\log_bx\,\log_by}`$ for all $`x,y>0`$.

**Theorem 5.11** (absorbing element)**.** Let $`n\ge1`$. The extended operation of level $`n`$ has exactly one absorbing element, and it is $`I_{n-1}`$, the neutral element of the previous level.

*Proof.* $`I_{n-1}`$ is in $`D_{n-1}`$, and $`\mathrm{L}_{n-1}(I_{n-1})=0`$. Hence, for every $`x\in D_{n-1}`$, $`x\mathbin{\mathrm{M}(b,n)}I_{n-1}=\mathrm{P}_{n-1}\bigl(\mathrm{L}_{n-1}(x)\cdot0\bigr)=\mathrm{P}_{n-1}(0)=I_{n-1}`$. We have seen that there is at most one. $`\square`$

The absorbing elements of the levels $`1`$, $`2`$, $`3`$ and $`4`$ are thus $`0`$, $`1`$, $`b`$ and $`b^b`$. For instance, $`16\mathbin{\mathrm{M}(2,3)}2=\mathrm{P}_{2,2}(2\cdot0)=2`$. The extension also puts two neighbouring levels on the same set.

**Theorem 5.12.** Let $`n\ge0`$. The set $`D_n`$, with $`\mathbin{\mathrm{M}(b,n)}`$ as addition and the extended operation $`\mathbin{\mathrm{M}(b,n+1)}`$ as multiplication, is a field, and $`\mathrm{L}_n`$ is an isomorphism from it onto the field $`\mathbb{R}`$. Its zero is $`I_n`$ and its unit is $`I_{n+1}`$.

*Proof.* $`\mathrm{L}_n`$ is a bijection from $`D_n`$ onto $`\mathbb{R}`$. It carries $`\mathbin{\mathrm{M}(b,n)}`$ to addition (Theorem 4.10) and, by (16) with $`n+1`$ in the place of $`n`$, it carries the extended $`\mathbin{\mathrm{M}(b,n+1)}`$ to multiplication. The numbers $`0`$ and $`1`$ correspond to $`\mathrm{P}_n(0)=I_n`$ and $`\mathrm{P}_n(1)=\mathrm{P}_n(b^0)=I_{n+1}`$. $`\square`$

This does not contradict Theorem 4.13. In a field, too, the zero has to be removed before multiplication gives a group.

**Corollary 5.13.** Let $`n\ge1`$. On $`D_{n-1}`$, with the extended operation $`\mathbin{\mathrm{M}(b,n)}`$:

- \(a\) if $`y\neq I_{n-1}`$, the only solution of $`z\mathbin{\mathrm{M}(b,n)}y=x`$ is $`z=\mathrm{P}_{n-1}\bigl(\mathrm{L}_{n-1}(x)/\mathrm{L}_{n-1}(y)\bigr)`$;

- \(b\) if $`y=I_{n-1}`$, every $`z`$ is a solution when $`x=I_{n-1}`$, and no $`z`$ is a solution when $`x\neq I_{n-1}`$;

- \(c\) exactly two elements are equal to their own inverse at level $`n`$, namely $`I_n`$ and $`\mathrm{P}_{n-1}(-1)`$;

- \(d\) $`\mathrm{V}(b,n-1;x)\mathbin{\mathrm{M}(b,n)}\mathrm{V}(b,n-1;y)=x\mathbin{\mathrm{M}(b,n)}y`$.

*Proof.* By Theorem 5.12 with $`n-1`$ in the place of $`n`$, these are statements about real numbers $`X`$, $`Y`$ and $`Z`$: the equation $`ZY=X`$ with $`Y\neq0`$; the equation $`Z\cdot0=X`$; the solutions of $`1/X=X`$; and the rule $`(-X)(-Y)=XY`$. $`\square`$

At level $`1`$, (a) is the division of real numbers, (b) describes $`0/0`$ and $`x/0`$, (c) gives $`1`$ and $`-1`$, and (d) is the rule of signs. At level $`2`$, (c) gives $`b`$ and $`1/b`$, and (d) says that the value does not change when both operands are replaced by their reciprocals.

Part (b) shows the cost of the absorbing element. From the value $`x\mathbin{\mathrm{M}(b,n)}I_{n-1}=I_{n-1}`$ the operand $`x`$ cannot be recovered. This loss of information is what the Marta complex numbers are meant to avoid.

**Remark 5.14** (Level $`0`$)**.** Addition has no absorbing element on $`\mathbb{R}`$. It has one after a single infinity is added: $`x+(-\infty)=-\infty`$ on $`\mathbb{R}\cup\{-\infty\}`$, and likewise with $`+\infty`$. Addition does not say which of the two should be chosen, but the ladder does. If the rule of Theorem 5.11 is to hold at level $`0`$, the absorbing element must be the neutral element of level $`-1`$, that is, $`\log_b0`$, which as a limit is $`-\infty`$ if $`b>1`$ and $`+\infty`$ if $`0<b<1`$. Section 9 makes this precise.

**Remark 5.15** (Provenance)**.** Carroll [5] gives the neutral elements of the levels $`-1`$ to $`3`$ for base $`e`$. For $`b>1`$, the neutral and the absorbing elements of the first levels, and the fact that the neutral element of one level is the absorbing element of the next, are in Heiber [12]. The formula of $`\mathbin{\mathrm{W}(b,n)}`$ follows directly from the general formula. We claim no originality for this section.

All the theorems, propositions and corollaries of this section have been checked in Lean 4 with Mathlib, for the real numbers. Theorem 5.1, Proposition 5.3, the case $`n\ge0`$ of Theorem 5.5, Proposition 5.10, the absorbing property in Theorem 5.11 and the distributive law in Theorem 5.12 are proved there in the abstract setting described after Theorem 2.4.

# 6. Change of base

For logarithms, one number is enough to change the base: $`\log_kx=\log_kb\,\log_bx`$. This section asks whether something similar holds for the operations $`\mathbin{\mathrm{M}(b,n)}`$, and proves Theorem A.

In the whole section $`b`$ and $`k`$ are two *different* bases, and we write

```math
\eta=\log_bk ,\qquad\text{so that}\qquad k=b^\eta,\quad \eta\neq0,\quad \eta\neq1 .
```

If $`b`$ and $`k`$ are on the same side of $`1`$, then $`\eta>0`$, and we also put $`r=\log_b\eta`$, which is not $`0`$. If they are on opposite sides of $`1`$, then $`\eta<0`$. As both bases appear together, we return to the full notation $`\mathrm{P}_{b,n}`$, $`\mathrm{L}_{b,n}`$, $`D(b,n)`$ and $`I(b,n)`$.

## 6.1. The question, and the levels where the answer is yes

Let $`A=x\mathbin{\mathrm{M}(b,n)}y`$ and $`B=x\mathbin{\mathrm{M}(k,n)}y`$ be the values of the same pair in the two bases. We ask whether $`B`$ can be computed from $`A`$ alone, without the operands. As in Section 1.4, a *conversion* from $`b`$ to $`k`$ at level $`n`$, on a set $`S`$ of pairs admissible for both bases, is a function $`C`$ with $`B=C(A)`$ for all pairs in $`S`$. Nothing else is asked of $`C`$, not even that it be continuous.

At level $`0`$ we have $`A=B=x+y`$, and at level $`1`$, $`A=B=xy`$. The base does not appear in the value, and the identity is a conversion.

**Proposition 6.1.** Let $`b`$ and $`k`$ be on the same side of $`1`$. If $`x`$ and $`y`$ are in $`D(b,2)=D(k,2)`$, then

```math
x\mathbin{\mathrm{M}(k,2)}y=\bigl(x\mathbin{\mathrm{M}(b,2)}y\bigr)^{\log_kb} .
```

*Proof.* $`\ln A=\log_bx\,\log_by\,\ln b=\ln x\,\ln y/\ln b`$, and likewise $`\ln B=\ln x\,\ln y/\ln k`$. Hence $`\ln B=(\ln b/\ln k)\ln A`$. $`\square`$

For example, $`4\mathbin{\mathrm{M}(2,2)}8=64`$ and $`4\mathbin{\mathrm{M}(4,2)}8=64^{\log_42}=8`$. If $`b`$ and $`k`$ are on opposite sides of $`1`$, the sets $`D(b,2)`$ and $`D(k,2)`$ are $`(1,\infty)`$ and $`(0,1)`$, and there are no common pairs. The extended operation of level $`2`$ (Section 5.5) is defined for all positive operands in every base, and for it the formula holds for any two bases, with the same proof.

## 6.2. The transition function

By Theorem 4.1, level $`n`$ is addition when it is seen through the coordinate $`\mathrm{L}_{b,n}`$. To compare two bases we compare their coordinates. For an integer $`n`$, let

```math
T_n=\mathrm{L}_{k,n}\circ\mathrm{L}_{b,-n} ,
```

defined at the real numbers where both steps exist. If $`x`$ is in both $`D(b,n^+)`$ and $`D(k,n^+)`$, then $`T_n`$ takes the coordinate $`\mathrm{L}_{b,n}(x)`$ of $`x`$ to its coordinate $`\mathrm{L}_{k,n}(x)`$. We call $`T_n`$ the *transition function*. For $`n\ge0`$ it satisfies

```math
T_{n+1}(t)=\log_k\bigl(T_n(b^t)\bigr) ,
\tag{17}
```

where one side exists if and only if the other does. The first ones are

```math
T_0(t)=t,\qquad T_1(t)=\frac t\eta,\qquad T_2(t)=\frac{t-r}{\eta} ,
\tag{18}
```

the last one for bases on the same side of $`1`$. Indeed, $`\log_k(b^t)=t/\eta`$ and $`\log_k(b^t/\eta)=\bigl(t-\log_b\eta\bigr)/\eta`$.

**Lemma 6.2.** Let $`n`$ be an integer. If there is a conversion on a nonempty open set $`S`$ of pairs admissible for both bases, then $`T_n`$ is affine on some open interval: $`T_n(t)=ct+d`$.

*Proof.* The map $`x\mapsto\mathrm{L}_{b,n}(x)`$ is a homeomorphism between open intervals. So the pairs of coordinates $`(X,Y)=\bigl(\mathrm{L}_{b,n}(x),\mathrm{L}_{b,n}(y)\bigr)`$ with $`(x,y)\in S`$ form an open set, which contains a product $`U\times V`$ of two open intervals. By Theorem 4.1, $`A`$ is a function of $`X+Y`$, and $`B`$ is an injective function of $`T_n(X)+T_n(Y)`$.

Let $`(X,Y)\in U\times V`$ and let $`s`$ be small. The pairs $`(X,Y)`$ and $`(X+s,Y-s)`$ have the same sum, hence the same $`A`$, hence, by hypothesis, the same $`B`$. So $`T_n(X+s)+T_n(Y-s)`$ does not depend on $`s`$. The function $`T_n`$ is differentiable, and taking the derivative at $`s=0`$ gives $`T_n'(X)=T_n'(Y)`$. Now fix $`Y`$ and let $`X`$ vary: $`T_n'`$ is constant on $`U`$. $`\square`$

By (18), $`T_0`$, $`T_1`$ and $`T_2`$ are affine, which is the reason why the levels $`0`$, $`1`$ and $`2`$ have conversions. It remains to show that no other $`T_n`$ is affine on an interval.

**Remark 6.3.** The method is that of the functional equations of Jensen and Pexider [1]. The lemma is close to a classical theorem on quasi-arithmetic means [9, Theorem 83]: two continuous strictly monotone functions generate the same mean if and only if each is an affine function of the other. What is specific to the family $`\mathbin{\mathrm{M}(b,n)}`$ is the study of the functions $`T_n`$, which follows.

## 6.3. The levels $`n\ge3`$

For $`n\ge3`$ there can be common pairs only if $`b`$ and $`k`$ are on the same side of $`1`$, because $`D(b,n)\subset D(b,2)`$. If both are greater than $`1`$, there always are. If both are smaller than $`1`$, there may be none: $`D(0.9,4)=(0.9,\,0.9095\ldots)`$ and $`D(0.1,4)=(0.1,\,0.7943\ldots)`$ are disjoint.

**Theorem 6.4.** Let $`n\ge3`$. There is no conversion from $`b`$ to $`k`$ on any nonempty open set of pairs admissible for both bases.

*Proof.* Suppose that there is one. Then $`b`$ and $`k`$ are on the same side of $`1`$, and $`\eta>0`$. By Lemma 6.2, $`T_n(t)=ct+d`$ on an open interval. Put $`m=n-1\ge2`$ and $`s=b^t`$. By (17), $`T_m(s)=k^{\,ct+d}`$, that is,

```math
T_m(s)=K s^{\gamma},\qquad K=k^d>0,\quad\gamma=c\eta ,
\tag{19}
```

on an open interval of positive numbers $`s`$.

Let $`J`$ be the set where $`T_m`$ is defined, that is, the set of the real $`s`$ with $`\mathrm{P}_{b,m}(s)\in D(k,m)`$. Since $`\mathrm{P}_{b,m}`$ is continuous and strictly monotone and $`D(k,m)`$ is an open interval, $`J`$ is an open interval. On $`J`$ the function $`T_m`$ is real analytic, as a composition of exponentials and logarithms. Hence (19) holds on the whole of $`J\cap(0,\infty)`$. Moreover, $`T_m`$ is strictly increasing, because $`\mathrm{P}_{b,m}`$ and $`\mathrm{L}_{k,m}`$ are both increasing or both decreasing (Proposition 3.8). So $`\gamma>0`$.

*Both bases greater than $`1`$.* As $`s\to\infty`$, $`\mathrm{P}_{b,m}(s)\to\infty`$, so $`J`$ is unbounded to the right. We show by induction that, for every $`j\ge2`$,

```math
T_j(t)=\frac{t-r}{\eta}+o(1)\qquad(t\to\infty).
```

For $`j=2`$ this is (18). If it holds for $`j`$, then by (17)

```math
T_{j+1}(t)=\log_k\Bigl(\frac{b^t}{\eta}+O(1)\Bigr)=\log_k\frac{b^t}{\eta}+o(1)=\frac{t-r}{\eta}+o(1) .
```

With $`j=m`$, (19) becomes $`Ks^\gamma=(s-r)/\eta+o(1)`$. Dividing by $`s`$ and letting $`s\to\infty`$, we get $`\gamma=1`$ and $`K=1/\eta`$. What remains is $`r=0`$, so $`\eta=1`$ and $`k=b`$, a contradiction.

*Both bases smaller than $`1`$.* First, $`J`$ contains $`(0,\infty)`$. Otherwise $`J`$ has an endpoint $`R`$ with $`0<R<\infty`$. When $`s\to R`$ in $`J`$, $`T_m(s)`$ tends to $`H=KR^\gamma`$. By continuity, $`\mathrm{P}_{k,m}(T_m(s))=\mathrm{P}_{b,m}(s)`$ gives $`\mathrm{P}_{k,m}(H)=\mathrm{P}_{b,m}(R)`$. So $`\mathrm{P}_{b,m}(R)\in D(k,m)`$ and $`R\in J`$, which is impossible, because $`J`$ is open. Therefore

```math
\mathrm{P}_{k,m}\bigl(Ks^\gamma\bigr)=\mathrm{P}_{b,m}(s)\qquad\text{for all } s>0 .
\tag{20}
```

Let $`s\to\infty`$. As $`\gamma>0`$, Corollary 3.9 gives $`I(k,m-1)=I(b,m-1)`$. Call this number $`w`$. Since $`m-1\ge1`$, $`w>0`$. Now let $`s\to0`$. By continuity, (20) gives $`\mathrm{P}_{k,m}(0)=\mathrm{P}_{b,m}(0)`$, that is, $`I(k,m)=I(b,m)`$, or $`k^w=b^w`$. As $`w>0`$, $`k=b`$, a contradiction. $`\square`$

At level $`3`$ the obstruction can be seen directly. With $`u=\mathrm{L}_{b,2}(x)`$ and $`v=\mathrm{L}_{b,2}(y)`$, Corollary 4.3 gives $`A=\mathrm{P}_{b,2}(uv)`$ and $`B=\mathrm{P}_{k,2}\bigl(T_2(u)\,T_2(v)\bigr)`$, where

```math
T_2(u)\,T_2(v)=\frac{uv-r(u+v)+r^2}{\eta^2} .
\tag{21}
```

The value $`A`$ fixes the product $`uv`$, but $`B`$ depends also on the sum $`u+v`$, which the product does not determine.

## 6.4. The negative levels

**Theorem 6.5.** Let $`n\le-1`$. There is no conversion from $`b`$ to $`k`$, on the same side of $`1`$ or not, on any nonempty open set of pairs admissible for both bases.

*Proof.* Put $`n=-m`$, $`m\ge1`$. Then $`T_n=\mathrm{P}_{k,m}\circ\mathrm{L}_{b,m}`$. If there is a conversion, Lemma 6.2, with $`t=\mathrm{P}_{b,m}(x)`$, gives

```math
\mathrm{P}_{k,m}(x)=c\,\mathrm{P}_{b,m}(x)+d
\tag{22}
```

for all $`x`$ in an open interval. Both sides are real analytic on $`\mathbb{R}`$, so (22) holds for every real $`x`$. As $`\mathrm{P}_{k,m}`$ is not constant, $`c\neq0`$.

*Same side of $`1`$.* Let $`x`$ tend to the side on which $`b^x\to0`$. There also $`k^x\to0`$. By Corollary 3.9, the two iterated exponentials tend to $`I(b,m-1)`$ and $`I(k,m-1)`$. Subtracting the limit of (22) from (22),

```math
\mathrm{P}_{k,m}(x)-I(k,m-1)=c\,\bigl(\mathrm{P}_{b,m}(x)-I(b,m-1)\bigr) .
```

By Proposition 3.10, the left-hand side divided by $`k^x`$ and the right-hand side divided by $`b^x`$ tend to numbers different from $`0`$. Hence $`(k/b)^x`$ has a finite limit different from $`0`$, which is possible only if $`k=b`$.

*Opposite sides of $`1`$.* Let $`x\to+\infty`$. By Corollary 3.9, the iterated exponential whose base is greater than $`1`$ tends to $`+\infty`$, and the other one has a finite limit. As $`c\neq0`$, this contradicts (22). $`\square`$

*Proof of Theorem A.* For the levels $`0`$ and $`1`$ the statement is clear, and for level $`2`$ it is Proposition 6.1. For the other levels it is Theorems 6.4 and 6.5. $`\square`$

Table 3 shows, for some levels, two pairs with the same value in one base and different values in the other.

| Level |  $`b`$  |  $`k`$  | Pair $`(x,y)`$                                  |      $`A`$       |        $`B`$        |
|:-----:|:-----:|:-----:|:----------------------------------------------|:--------------:|:-----------------:|
|  $`3`$  |  $`2`$  |  $`4`$  | $`(16,\,2^{64})`$                               |   $`2^{4096}`$   | $`2545.4561\ldots`$ |
|       |       |       | $`(256,\,65536)`$                               |   $`2^{4096}`$   |      $`65536`$      |
|  $`3`$  | $`0.4`$ | $`0.6`$ | $`(0.9,\,0.8)`$                                 | $`0.9678\ldots`$ |  $`0.9612\ldots`$   |
|       |       |       | $`(0.93,\,0.7598\ldots)`$                       | $`0.9678\ldots`$ |  $`0.9533\ldots`$   |
| $`-1`$  |  $`2`$  |  $`4`$  | $`(0,\,0)`$                                     |      $`1`$       |       $`0.5`$       |
|       |       |       | $`(\log_2\frac32,\,-1)`$                        |      $`1`$       |  $`0.6609\ldots`$   |
| $`-2`$  |  $`2`$  |  $`4`$  | $`(0,\,0)`$                                     |      $`1`$       |  $`0.2924\ldots`$   |
|       |       |       | $`(\log_2\log_2\frac52,\,\log_2\log_2\frac32)`$ |      $`1`$       |  $`0.4412\ldots`$   |

Table 3. Pairs with the same value $`A`$ in base $`b`$ and different values $`B`$ in base $`k`$.

**Remark 6.6.** At level $`-1`$ one can still pass from one base to the other by a change of scale:

```math
x\mathbin{\mathrm{M}(k,-1)}y=\tfrac1\eta\bigl[(\eta x)\mathbin{\mathrm{M}(b,-1)}(\eta y)\bigr] ,
```

because $`k^x=b^{\eta x}`$. This is not a conversion. The scale of the operands has to be changed too, and for that they must be known.

In short, at the levels $`0`$ and $`1`$ the base is invisible, and at level $`2`$ it only changes an exponent. At every other level the value in one base does not contain the value in another. This is the first reason to write the base in the symbol $`\mathbin{\mathrm{M}(b,n)}`$.

## 6.5. What is missing, and how to keep it

Outside the levels $`0`$, $`1`$ and $`2`$ the value $`A`$ alone is not enough. It is enough, however, to keep one more number. The first way is to keep one operand: by Theorem 5.5, for every level $`n`$ and every pair admissible for both bases,

```math
y=A\mathbin{\mathrm{W}(b,n)}x\qquad\text{and}\qquad B=x\mathbin{\mathrm{M}(k,n)}\bigl(A\mathbin{\mathrm{W}(b,n)}x\bigr) .
\tag{23}
```

The second way treats both operands alike.

**Theorem 6.7.** Let $`n\ge2`$ and $`x,y\in D(b,n)`$. Put $`u=\mathrm{L}_{b,n-1}(x)`$, $`v=\mathrm{L}_{b,n-1}(y)`$ and $`S=u+v`$. Then $`A`$ and $`S`$ determine $`x`$ and $`y`$ up to their order: $`u`$ and $`v`$ are the roots of

```math
z^2-Sz+\mathrm{L}_{b,n-1}(A)=0 .
```

If $`x`$ and $`y`$ are also in $`D(k,n)`$, then $`A`$ and $`S`$ determine $`B`$.

*Proof.* By Corollary 4.3, $`\mathrm{L}_{b,n-1}(A)=uv`$. So $`u`$ and $`v`$ have known sum and product, and the operands are $`\mathrm{P}_{b,n-1}(u)`$ and $`\mathrm{P}_{b,n-1}(v)`$. As $`\mathbin{\mathrm{M}(k,n)}`$ is commutative, the order does not matter for $`B`$. $`\square`$

**Corollary 6.8** (level $`3`$)**.** Let $`x`$ and $`y`$ be in $`D(b,3)`$ and in $`D(k,3)`$, and let $`S=\mathrm{L}_{b,2}(x)+\mathrm{L}_{b,2}(y)`$. Then

```math
B=\mathrm{P}_{k,2}\Bigl(\frac{\mathrm{L}_{b,2}(A)-rS+r^2}{\eta^2}\Bigr)
  \qquad\text{and}\qquad
  S=\frac{\mathrm{L}_{b,2}(A)+r^2-\eta^2\,\mathrm{L}_{k,2}(B)}{r} .
```

In particular, $`A`$ and $`B`$ together determine the pair up to its order.

*Proof.* The first formula is (21). Since $`r\neq0`$, it can be solved for $`S`$, and Theorem 6.7 gives the pair. $`\square`$

For $`b=2`$ and $`k=4`$ we have $`\eta=2`$ and $`r=1`$. In the first two rows of Table 3, $`\mathrm{L}_{2,2}(A)=12`$, and $`S`$ is $`8`$ and $`7`$. The formula gives $`B=\mathrm{P}_{4,2}(5/4)=4^{4^{5/4}}`$ and $`B=\mathrm{P}_{4,2}(3/2)=4^{4^{3/2}}=65536`$.

So, at level $`3`$, two bases together keep what each of them loses. The same happens at level $`-1`$.

**Proposition 6.9.** At level $`-1`$, for any two different bases, $`A`$ and $`B`$ determine the pair $`(x,y)`$ up to its order.

*Proof.* Put $`U=b^x`$ and $`V=b^y`$. Then $`A`$ gives $`U+V`$ and, as $`k^x=U^\eta`$, $`B`$ gives $`U^\eta+V^\eta`$. Let $`U+V=2\sigma`$ be fixed, and let $`\sigma+\delta`$ and $`\sigma-\delta`$, with $`0\le\delta<\sigma`$, be the larger and the smaller of $`U`$ and $`V`$. The derivative of $`(\sigma+\delta)^\eta+(\sigma-\delta)^\eta`$ with respect to $`\delta`$ is $`\eta\bigl[(\sigma+\delta)^{\eta-1}-(\sigma-\delta)^{\eta-1}\bigr]`$. As $`\eta\neq0`$ and $`\eta\neq1`$, it has constant sign for $`\delta>0`$. So $`U^\eta+V^\eta`$ determines $`\delta`$. $`\square`$

At the levels $`4`$ and $`-2`$, two bases are not always enough.

**Proposition 6.10.** At level $`4`$ with the bases $`1/4`$ and $`1/16`$, and at level $`-2`$ with the bases $`e^{32}`$ and $`e^{64}`$, there are two different unordered pairs with the same value in the first base and the same value in the second.

*Proof.* *Level $`4`$.* Let $`b=1/4`$ and $`k=1/16`$. By Theorem 3.5, $`D(b,4)=(\frac14,2^{-1/2})`$ and $`D(k,4)=(\frac1{16},2^{-1/4})`$, so the closure of the first interval is contained in the second. Hence $`T=\mathrm{L}_{k,4}\circ\mathrm{P}_{b,4}`$ is continuous and strictly increasing on $`\mathbb{R}`$, with finite limits $`a^-<a^+`$ at $`-\infty`$ and $`+\infty`$. Choose $`s`$ with $`2T(s)=a^-+a^+`$ and put $`g(t)=T(s-t)+T(s+t)`$ for $`t\ge0`$. Then $`g(t)\to a^-+a^+=g(0)`$ as $`t\to\infty`$. A continuous injective function on $`[0,\infty)`$ is strictly monotone and cannot have this property. So $`g(t_1)=g(t_2)`$ for some $`0\le t_1<t_2`$. The pairs formed by $`\mathrm{P}_{b,4}(s-t_i)`$ and $`\mathrm{P}_{b,4}(s+t_i)`$, $`i=1,2`$, are different, because the coordinates of the $`i`$-th pair in base $`b`$ differ by $`2t_i`$. By Corollary 4.2, they have the same value in base $`b`$, because the sum of the coordinates is $`2s`$, and the same value in base $`k`$, because there it is $`g(t_i)`$.

*Level $`-2`$.* Let $`b=e^{32}`$ and $`k=e^{64}`$. If $`u=\mathrm{P}_{b,2}(x)`$, then $`u>1`$, $`b^x=\frac1{32}\ln u`$ and $`k^x=(b^x)^2`$. So

```math
\mathrm{P}_{k,2}(x)=T(u)=e^{(\ln u)^2/16},\qquad
  T''(u)=\frac{T(u)}{64u^2}\bigl((\ln u)^2-8\ln u+8\bigr) .
```

Let $`s=e^2`$ and $`g(t)=T(s-t)+T(s+t)`$ for $`0\le t<s-1`$. Then $`g'(0)=0`$ and $`g''(0)=2T''(s)<0`$, while, as $`t\to s-1`$, $`T'(s-t)=T(s-t)\ln(s-t)/(8(s-t))\to0`$ and $`g'(t)\to T'(2s-1)>0`$. So $`g`$ first decreases and at the end increases, and it is not injective. If $`g(t_1)=g(t_2)`$ with $`t_1<t_2`$, the pairs formed by $`\mathrm{L}_{b,2}(s-t_i)`$ and $`\mathrm{L}_{b,2}(s+t_i)`$ are different and have the same values in both bases. All the values exist, since $`b,k>1`$. $`\square`$

This does not say that every choice of two bases fails.

**Remark 6.11** (Provenance)**.** Theorem A was not found in the literature we consulted, for $`b,k>1`$ or for other bases. Its proof uses only classical tools.

All the theorems, propositions, lemmas and corollaries of this section, Theorem A among them, have been checked in Lean 4 with Mathlib, for the real numbers. As above, the proof of Theorem A in the file shows first that the transition function is affine. At the levels $`n\ge3`$ it then compares the limits of the two sides of $`\mathrm{P}_{k,n}(ct+d)=\mathrm{P}_{b,n}(t)`$ on the whole line, without the interval $`J`$. In Proposition 6.10, at level $`-2`$, the file takes the pairs with $`u+v=64`$ instead of $`u+v=2e^2`$. With $`g(u)=T(u)+T(64-u)`$, the inequalities $`g(32)>g(1)`$ and $`g'(1)<0`$ are enough, and the second derivative is not needed.

# 7. Level $`-1`$ and the lower levels for $`b>1`$

We return to one fixed base $`b`$ and to the short notation $`E`$, $`\mathrm{P}_n`$, $`\mathrm{L}_n`$, $`D_n`$, $`I_n`$ and $`\lambda=\ln b`$ of Section 3. This section studies level $`-1`$ in every base, and then the levels below it for $`b>1`$, where the operation is defined for all real operands. In between, it proves Theorem B, which concerns all the levels together. Theorem C is proved at the end. The levels below $`-1`$ with $`0<b<1`$ are left to Section 8.

## 7.1. The Marta operation

Level $`-1`$ is $`x\mathbin{\mathrm{M}(b,-1)}y=\log_b(b^x+b^y)`$, and it exists for all real $`x`$ and $`y`$ in every base.

**Proposition 7.1** (laws)**.** Let $`b`$ be a base and let $`x`$, $`y`$ and $`a`$ be real.

- \(a\) The operation $`\mathbin{\mathrm{M}(b,-1)}`$ is commutative and associative on $`\mathbb{R}`$, and it is continuous and strictly increasing in each operand.

- \(b\) $`x\mathbin{\mathrm{M}(b,-1)}x=x+\log_b2`$. So $`\mathbin{\mathrm{M}(b,-1)}`$ has no idempotent and, in particular, no real neutral element and no real absorbing element.

- \(c\) $`a+\bigl(x\mathbin{\mathrm{M}(b,-1)}y\bigr)=(a+x)\mathbin{\mathrm{M}(b,-1)}(a+y)`$.

- \(d\) If $`r\neq0`$, then $`x\mathbin{\mathrm{M}(b^r,-1)}y=\tfrac1r\bigl[(rx)\mathbin{\mathrm{M}(b,-1)}(ry)\bigr]`$. In particular,

```math
x\mathbin{\mathrm{M}(1/b,-1)}y=-\bigl[(-x)\mathbin{\mathrm{M}(b,-1)}(-y)\bigr] .
```

*Proof.* Commutativity and associativity are in Remark 4.14. The functions $`E`$ and $`\mathrm{L}_1`$ are continuous and are both increasing or both decreasing, which gives the rest of (a). For (b), $`\log_b(2b^x)=x+\log_b2`$, and $`\log_b2\neq0`$. A neutral element $`w`$ would satisfy $`w\mathbin{\mathrm{M}(b,-1)}w=w`$, and so would an absorbing element. Part (c) is $`b^a(b^x+b^y)=b^{a+x}+b^{a+y}`$, and (d) follows from $`(b^r)^x=b^{rx}`$ and $`\log_{b^r}t=\frac1r\log_bt`$. $`\square`$

Part (c) is the distributive law of addition over the Marta operation, that is, of level $`0`$ over level $`-1`$. By (d), all the Marta operations are copies of a single one with the scale changed, and the bases $`b`$ and $`1/b`$ are exchanged by the reflection $`x\mapsto-x`$.

By translation, the value is known once it is known how much it exceeds the maximum.

**Proposition 7.2** (increment)**.** Let $`b>1`$ and $`g(d)=\log_b\bigl(1+b^{-d}\bigr)`$ for $`d\ge0`$. Then

```math
x\mathbin{\mathrm{M}(b,-1)}y=\max(x,y)+g\bigl(|x-y|\bigr) .
\tag{24}
```

The function $`g`$ is strictly decreasing, $`g(0)=\log_b2`$, and

```math
0<g(d)<\frac{b^{-d}}{\ln b} .
```

If $`0<b<1`$, then $`x\mathbin{\mathrm{M}(b,-1)}y=\min(x,y)-\log_{1/b}\bigl(1+b^{|x-y|}\bigr)`$.

*Proof.* Let $`x\ge y`$ and $`d=x-y`$. Then $`b^x+b^y=b^x(1+b^{-d})`$, which gives (24). The bounds are $`0<\ln(1+u)<u`$ with $`u=b^{-d}`$. The last statement follows from the case $`1/b>1`$ by the reflection of Proposition 7.1(d). $`\square`$

For $`b=10`$, $`3\mathbin{\mathrm{M}(10,-1)}3=3.3010\ldots`$ and $`3\mathbin{\mathrm{M}(10,-1)}1=3.0043\ldots`$. The logarithm of a sum is close to the larger logarithm, and the difference is at most $`\log_{10}2`$.

**Corollary 7.3** (limits in the base)**.** Let $`x`$ and $`y`$ be fixed real numbers. Then $`x\mathbin{\mathrm{M}(b,-1)}y`$ tends to $`\max(x,y)`$ as $`b\to\infty`$, to $`\min(x,y)`$ as $`b\to0^+`$, to $`+\infty`$ as $`b\to1^+`$ and to $`-\infty`$ as $`b\to1^-`$.

*Proof.* For $`b>1`$ the increment is at most $`\log_b2`$, which tends to $`0`$ as $`b\to\infty`$. As $`b\to1^+`$, $`\ln(b^x+b^y)\to\ln2`$ and $`\ln b\to0^+`$. The other two limits follow by reflection. $`\square`$

The first limit is the Maslov dequantization of Section 1.3, with $`h=1/\ln b`$.

#### The integer part.

For integers, the increment often disappears when the value is rounded down. Two bases mark where this happens.

**Proposition 7.4.** Let $`b>1`$ and let $`\varphi=(1+\sqrt5)/2`$.

- \(a\) $`\lfloor x\mathbin{\mathrm{M}(b,-1)}y\rfloor=\max(x,y)`$ for all integers $`x`$ and $`y`$ if and only if $`b>2`$.

- \(b\) $`\lfloor x\mathbin{\mathrm{M}(b,-1)}y\rfloor=\max(x,y)`$ for all integers $`x\neq y`$ if and only if $`b>\varphi`$.

- \(c\) Let $`N\ge2`$. The integer part of $`x_1\mathbin{\mathrm{M}(b,-1)}x_2\mathbin{\mathrm{M}(b,-1)}\cdots\mathbin{\mathrm{M}(b,-1)}x_N`$ is $`\max(x_1,\ldots,x_N)`$ for all integers $`x_1,\ldots,x_N`$ if and only if $`N<b`$.

*Proof.* Let $`m`$ be the maximum of the operands. The integer part of the value is $`m`$ if and only if the sum of the powers $`b^{x_j}`$ is less than $`b^{m+1}`$, because this sum is always at least $`b^m`$. The largest sum with maximum $`m`$ is $`Nb^m`$, attained when all the operands are $`m`$. This proves (c), and (a) is the case $`N=2`$. For two different integers, the largest sum is $`b^m+b^{m-1}`$, and it is less than $`b^{m+1}`$ if and only if $`b^2>b+1`$, that is, $`b>\varphi`$. $`\square`$

At the two limiting bases there is an equality: $`x\mathbin{\mathrm{M}(2,-1)}x=x+1`$ and $`x\mathbin{\mathrm{M}(\varphi,-1)}(x-1)=x+1`$. The second one is $`\varphi^x+\varphi^{x-1}=\varphi^{x+1}`$, the recurrence of the Fibonacci numbers.

## 7.2. The same value at several levels

It is well known that $`2+2=2\cdot2=4`$. With $`b=\sqrt2`$ the equality goes on through all the levels, because $`2`$ and $`4`$ are the two fixed points of $`t\mapsto(\sqrt2)^t`$. The same happens with more operands. As the operations are associative, no parentheses are needed. By induction on $`N`$, the value of $`N`$ operands $`x_1,\ldots,x_N`$ at level $`n`$ is, when it exists,

```math
\mathrm{L}_{-n}\bigl(\mathrm{L}_n(x_1)+\cdots+\mathrm{L}_n(x_N)\bigr) .
```

**Proposition 7.5.** Let $`N\ge2`$ be an integer.

- \(a\) If $`b^x=x`$ and $`b^{Nx}=Nx`$, then $`N`$ operands equal to $`x`$ give the value $`Nx`$ at every integer level.

- \(b\) The two conditions hold if and only if

```math
x=N^{1/(N-1)}\qquad\text{and}\qquad b=x^{1/x} ,
```

and the common value is then $`Nx=N^{N/(N-1)}`$.

- \(c\) If $`N`$ operands equal to $`x`$ give the same value at the levels $`0`$, $`1`$ and $`2`$, then $`x`$ and $`b`$ are the numbers of (b).

*Proof.* (a) The numbers $`x`$ and $`Nx`$ are two different fixed points of $`E`$, so $`b>1`$. They belong to all the domains, and $`\mathrm{L}_n(x)=x`$, $`\mathrm{L}_n(Nx)=Nx`$ for every integer $`n`$. The value at level $`n`$ is $`\mathrm{L}_{-n}`$ of the sum of $`N`$ terms equal to $`\mathrm{L}_n(x)=x`$, that is, $`\mathrm{L}_{-n}(Nx)=Nx`$.

\(b\) If $`b^x=x`$, then $`x>0`$, $`b=x^{1/x}`$ and $`b^{Nx}=x^N`$. So the second condition is $`x^N=Nx`$, that is, $`x^{N-1}=N`$. Conversely, with these $`x`$ and $`b`$, $`b^x=x`$ and $`b^{Nx}=x^N=Nx`$.

\(c\) The levels $`0`$ and $`1`$ give $`Nx=x^N`$ with $`x>0`$, so $`x^{N-1}=N`$. Put $`X=\log_bx`$, which is positive because $`x\in D_2`$. By Corollary 4.3, the logarithm of the value of level $`2`$ is $`X^N`$, and that of the value of level $`1`$ is $`NX`$. Hence $`X^{N-1}=N`$ and $`X=x`$, that is, $`b^x=x`$. Then $`b^{Nx}=x^N=Nx`$. $`\square`$

| $`N`$ | operand $`x`$              | base $`b`$                | common value $`Nx`$        |
|:---:|:-------------------------|:------------------------|:-------------------------|
| $`2`$ | $`2`$                      | $`\sqrt2=1.414213\ldots`$ | $`4`$                      |
| $`3`$ | $`\sqrt3=1.732050\ldots`$  | $`1.373197\ldots`$        | $`3\sqrt3=5.196152\ldots`$ |
| $`4`$ | $`4^{1/3}=1.587401\ldots`$ | $`1.337903\ldots`$        | $`4^{4/3}=6.349604\ldots`$ |

Table 4. $`N`$ equal operands with the same value at every integer level.

As $`b^x=x`$ and $`b^{Nx}=Nx`$ give $`x^{Nx}=(Nx)^x`$, the numbers $`x`$ and $`Nx`$ solve Euler’s equation $`u^v=v^u`$. For $`N=2`$ this is $`2^4=4^2`$.

If the operands may be different, three levels are not enough.

**Proposition 7.6.** For every $`x>1`$ there are exactly one $`y`$ and one base $`b`$ such that $`x\mathbin{\mathrm{M}(b,n)}y`$ has the same value at the levels $`0`$, $`1`$ and $`2`$. They are given by

```math
y=\frac{x}{x-1}\qquad\text{and}\qquad \ln b=\frac{\ln x\,\ln y}{\ln(xy)} ,
```

and $`b>1`$.

*Proof.* The levels $`0`$ and $`1`$ give $`x+y=xy`$, that is, $`(x-1)(y-1)=1`$, so $`y=x/(x-1)>1`$. By Proposition 2.5, the logarithm of the value of level $`2`$ is $`\ln x\,\ln y/\ln b`$. It must be equal to $`\ln(xy)`$, which gives $`b`$. As $`\ln b>0`$, $`x`$ and $`y`$ are in $`D_2=(1,\infty)`$, and level $`2`$ exists. $`\square`$

For $`x=3`$ we get $`y=3/2`$ and $`b=1.344686\ldots`$, the example that follows Theorem B. With a fourth level only one member of this family remains.

*Proof of Theorem B.* *The levels $`0`$, $`1`$, $`2`$ and $`3`$.* Let $`z`$ be the common value. As level $`3`$ exists, $`x,y\in D_3`$, so the numbers $`x`$, $`y`$, $`X=\mathrm{L}_1(x)`$, $`Y=\mathrm{L}_1(y)`$, $`A=\mathrm{L}_2(x)`$ and $`B=\mathrm{L}_2(y)`$ are positive. By Corollary 4.2(a) and Corollary 4.3, level $`n`$ adds the coordinates $`\mathrm{L}_n`$ and level $`n+1`$ multiplies them. For $`n=0,1,2`$ this gives

```math
x+y=z=xy,\qquad X+Y=\mathrm{L}_1(z)=XY,\qquad A+B=\mathrm{L}_2(z)=AB ,
```

that is,

```math
\frac1x+\frac1y=1,\qquad \frac1X+\frac1Y=1,\qquad \frac1A+\frac1B=1 .
\tag{25}
```

The first equality gives $`x>1`$. As $`X=\log_bx>0`$, it follows that $`b>1`$ and $`\lambda>0`$.

Put $`p=1/X`$. Then $`1/Y=1-p`$ and $`0<p<1`$. From $`x=b^X`$ and $`X=b^A`$ we get

```math
\frac1x=e^{-\lambda/p},\qquad \alpha:=\lambda A=\ln X=-\ln p ,
```

and likewise $`1/y=e^{-\lambda/(1-p)}`$ and $`\beta:=\lambda B=-\ln(1-p)`$, with $`\alpha,\beta>0`$. The third equality in (25) becomes $`\lambda/\alpha+\lambda/\beta=1`$, or $`\lambda=\alpha\beta/(\alpha+\beta)`$.

As $`1/p=e^{\alpha}`$ and $`1/(1-p)=e^{\beta}`$, the inequality between the weighted arithmetic and geometric means, with weights $`p`$ and $`1-p`$, gives

```math
\frac1x+\frac1y=p\,e^{\alpha-\lambda/p}+(1-p)\,e^{\beta-\lambda/(1-p)}\ \ge\ e^{\,p\alpha+(1-p)\beta-2\lambda} .
```

The exponent satisfies

```math
(\alpha+\beta)\bigl(p\alpha+(1-p)\beta-2\lambda\bigr)=p\alpha^2+(1-p)\beta^2-\alpha\beta
  =(\alpha-\beta)\bigl(p\alpha-(1-p)\beta\bigr) .
```

Suppose that $`p\neq\frac12`$. By symmetry we may take $`0<p<\frac12`$. Then $`\alpha>\beta`$. Moreover, $`p\alpha-(1-p)\beta=h(p)`$, where

```math
h(t)=-t\ln t+(1-t)\ln(1-t),\qquad h''(t)=-\frac1t+\frac1{1-t} .
```

On $`(0,\frac12)`$ we have $`h''<0`$, so $`h`$ is strictly concave there. It tends to $`0`$ as $`t\to0`$, and $`h(\frac12)=0`$. Hence $`h(p)>0`$. The exponent is therefore positive and $`1/x+1/y>1`$, which contradicts (25).

So $`p=\frac12`$ and $`X=Y=2`$. Then $`A=B`$, and (25) gives $`A=2`$. From $`b^A=X`$ we get $`b^2=2`$, so $`b=\sqrt2`$, and $`x=y=b^2=2`$.

*The levels $`j`$, $`j+1`$, $`j+2`$ and $`j+3`$, with $`j\ge1`$.* Let $`z`$ be the common value. As level $`j+3`$ exists, $`x`$, $`y`$ and $`z`$ are in $`D_{j+3}\subset D_j`$. By Theorem 4.6 with $`k=j`$, the operands $`\mathrm{L}_j(x)`$ and $`\mathrm{L}_j(y)`$ have the value $`\mathrm{L}_j(z)`$ at the levels $`0`$, $`1`$, $`2`$ and $`3`$. By the first case, $`b=\sqrt2`$ and $`\mathrm{L}_j(x)=\mathrm{L}_j(y)=2`$. Hence $`x=y=\mathrm{P}_j(2)=2`$.

*The levels $`j`$, $`j+1`$, $`j+2`$ and $`j+3`$, with $`j\le-1`$.* Let $`z`$ be the common value and $`k=-j`$. We apply Theorem 4.6 to the operands $`\mathrm{P}_k(x)`$ and $`\mathrm{P}_k(y)`$, which are in $`D_k`$, at the levels $`n=0,1,2,3`$. The value $`\mathrm{L}_k(\mathrm{P}_k(x))\mathbin{\mathrm{M}(b,n-k)}\mathrm{L}_k(\mathrm{P}_k(y))=x\mathbin{\mathrm{M}(b,n-k)}y`$ exists and is $`z`$. So $`\mathrm{P}_k(x)\mathbin{\mathrm{M}(b,n)}\mathrm{P}_k(y)`$ exists and is equal to $`\mathrm{P}_k(z)`$ for $`n=0,1,2,3`$. By the first case, $`b=\sqrt2`$ and $`\mathrm{P}_k(x)=\mathrm{P}_k(y)=2`$. Hence $`x=y=\mathrm{L}_k(2)=2`$.

Conversely, for $`x=y=2`$ and $`b=\sqrt2`$ the value is $`4`$ at every integer level, by Proposition 7.5 with $`N=2`$. $`\square`$

We do not know whether a similar statement holds for $`N\ge3`$ operands that are not supposed equal.

**Remark 7.7.** One can also fix the operands and ask for the base. For $`N\ge2`$ and $`k\ge1`$ there is exactly one base $`b>1`$ with which $`N`$ operands equal to $`2`$ give $`4`$ at level $`-k`$. We only mention these numbers here. At level $`-1`$ the base is $`\sqrt N`$, because $`Nb^2=b^4`$. For $`N=2`$ it is $`\sqrt2`$ at every level.

## 7.3. The levels $`-k`$ with $`b>1`$

From here to the end of the section $`b>1`$ and $`k\ge1`$. By Corollary 4.2,

```math
x\mathbin{\mathrm{M}(b,-k)}y=\mathrm{L}_k\bigl(\mathrm{P}_k(x)+\mathrm{P}_k(y)\bigr)
```

exists for all real $`x`$ and $`y`$. Like level $`-1`$, it stays above the maximum.

**Proposition 7.8.** Let $`x`$ and $`y`$ be real and let $`m=\max(x,y)`$.

- \(a\) $`m<x\mathbin{\mathrm{M}(b,-k)}y\le m\mathbin{\mathrm{M}(b,-k)}m`$, with equality only if $`x=y`$.

- \(b\) The set of the values is $`\mathbb{R}`$ if $`k=1`$, and $`(c_k,\infty)`$ with $`c_k=\mathrm{L}_k(2I_{k-1})`$ if $`k\ge2`$.

*Proof.* (a) The functions $`\mathrm{P}_k`$ and $`\mathrm{L}_k`$ are strictly increasing, and $`\mathrm{P}_k(m)<\mathrm{P}_k(x)+\mathrm{P}_k(y)\le2\mathrm{P}_k(m)`$, because the values of $`\mathrm{P}_k`$ are positive.

\(b\) By Corollary 3.9, the image of $`\mathrm{P}_k`$ is $`(I_{k-1},\infty)`$, so the sums $`\mathrm{P}_k(x)+\mathrm{P}_k(y)`$ fill $`(2I_{k-1},\infty)`$. If $`k=1`$, then $`I_0=0`$, and $`\mathrm{L}_1`$ takes $`(0,\infty)`$ onto $`\mathbb{R}`$. If $`k\ge2`$, then $`I_{k-1}>0`$. So $`2I_{k-1}`$ is in $`D_k=(I_{k-1},\infty)`$, and $`\mathrm{L}_k`$ takes $`(2I_{k-1},\infty)`$ onto $`(c_k,\infty)`$. $`\square`$

At level $`-2`$ the bound is $`c_2=\log_b\log_b2`$: $`0`$ for $`b=2`$, $`-0.4192\ldots`$ for $`b=3`$ and $`-0.5213\ldots`$ for $`b=10`$. Two numbers, however negative, have a value greater than $`c_2`$.

For the diagonal we write

```math
\Delta_k(x)=x\mathbin{\mathrm{M}(b,-k)}x-x .
```

By Proposition 7.8(a), $`\Delta_k(m)`$ is the largest increment over the maximum $`m`$.

**Proposition 7.9** (increment at level $`-k`$)**.** The increments on the diagonal have the following properties.

- \(a\) $`\Delta_1(x)=\log_b2`$ and, for $`k\ge2`$,

```math
\Delta_k(x)=\log_b\bigl(1+\Delta_{k-1}(b^x)\,b^{-x}\bigr) .
```

- \(b\) For $`k\ge2`$, $`\Delta_k`$ is positive and strictly decreasing. It tends to $`+\infty`$ as $`x\to-\infty`$ and to $`0`$ as $`x\to+\infty`$.

- \(c\) For all real $`x`$ and $`y`$, with $`m=\max(x,y)`$,

```math
0<x\mathbin{\mathrm{M}(b,-k)}y-m\le\Delta_k(m)<\frac1{\lambda^k\,\mathrm{P}_1(m)\,\mathrm{P}_2(m)\cdots\mathrm{P}_{k-1}(m)} ,
  \tag{26}
```

where the empty product, for $`k=1`$, is $`1`$.

*Proof.* (a) By condition (ii) of Definition 2.1, $`x\mathbin{\mathrm{M}(b,-k)}x=\log_b\bigl(b^x\mathbin{\mathrm{M}(b,-k+1)}b^x\bigr)=\log_b\bigl(b^x+\Delta_{k-1}(b^x)\bigr)`$.

\(b\) By induction, $`\Delta_{k-1}`$ is positive and does not increase, while $`b^{-x}`$ is positive and strictly decreasing. So the product in (a) is positive and strictly decreasing. As $`x\to-\infty`$, $`\Delta_{k-1}(b^x)\to\Delta_{k-1}(0)>0`$ and $`b^{-x}\to\infty`$. As $`x\to+\infty`$, $`\Delta_{k-1}(b^x)`$ is bounded and $`b^{-x}\to0`$.

\(c\) Only the last inequality needs a proof. Put $`s=\mathrm{P}_k(m)`$. By the mean value theorem there is $`\xi`$ in $`(s,2s)`$ with $`\Delta_k(m)=\mathrm{L}_k(2s)-\mathrm{L}_k(s)=s\,\mathrm{L}_k'(\xi)`$. By Proposition 3.8,

```math
\mathrm{L}_k'(\xi)=\frac1{\lambda^k\prod_{j=0}^{k-1}\mathrm{L}_j(\xi)}<\frac1{\lambda^k\prod_{j=0}^{k-1}\mathrm{L}_j(s)}
  =\frac1{\lambda^k\prod_{j=1}^{k}\mathrm{P}_j(m)} ,
```

because the $`\mathrm{L}_j`$ are increasing and $`\mathrm{L}_j(s)=\mathrm{P}_{k-j}(m)>0`$ for $`j<k`$. We multiply by $`s=\mathrm{P}_k(m)`$. $`\square`$

At level $`-1`$ the increment on the diagonal is constant, and this is why addition distributes over that level. From level $`-2`$ on it depends on $`x`$, and the translation property is lost: $`0\mathbin{\mathrm{M}(2,-2)}0=1`$, but $`1\mathbin{\mathrm{M}(2,-2)}1=\log_23=1.5849\ldots`$ is not $`2`$.

The rule for the integer part survives in part.

**Proposition 7.10.** Let $`k\ge1`$. There is a number $`r_k`$ such that $`\lfloor x\mathbin{\mathrm{M}(b,-k)}y\rfloor=\max(x,y)`$ for all integers $`x,y\ge0`$ if and only if $`b>r_k`$. Moreover, $`r_1=r_2=2`$, the sequence $`r_2,r_3,r_4,\ldots`$ is strictly decreasing, and it tends to $`e^{1/e}`$.

*Proof.* By Propositions 7.8 and 7.9, the increment over the maximum $`m\ge0`$ is positive and at most $`\Delta_k(m)\le\Delta_k(0)`$, with equality for $`x=y=0`$. So the rule holds if and only if $`\Delta_k(0)<1`$, that is, $`\mathrm{L}_k(2I_k)<1`$, or $`2I_k<\mathrm{P}_k(1)=I_{k+1}`$. Put $`d_k=I_k-I_{k-1}`$. As $`I_{k+1}=b^{I_k}`$ and $`I_k=b^{I_{k-1}}`$, the condition is

```math
\lambda d_k>\ln2 .
\tag{27}
```

We have $`I_0=0`$, $`d_1=1`$ and $`d_{k+1}=b^{I_{k-1}}\bigl(b^{d_k}-1\bigr)=I_k\bigl(b^{d_k}-1\bigr)`$. By induction, $`I_k`$ and $`d_k`$ are continuous nondecreasing functions of $`b`$ on $`(1,\infty)`$, and $`d_k>0`$. So $`\lambda d_k`$ is strictly increasing. It tends to $`0`$ as $`b\to1^+`$ and to $`\infty`$ as $`b\to\infty`$. Hence (27) means $`b>r_k`$, where $`r_k`$ is the only base with $`\lambda d_k=\ln2`$. For $`k=1`$ this is $`\ln b=\ln2`$, and for $`k=2`$ it is $`(b-1)\ln b=\ln2`$. Both give $`b=2`$.

If $`\lambda d_k\ge\ln2`$, then $`b^{d_k}-1\ge1`$ and $`\lambda d_{k+1}\ge\lambda I_k\ge\lambda d_k\ge\ln2`$. For $`k\ge2`$ the second inequality is strict, because $`I_{k-1}>0`$. With $`b=r_k`$ this gives $`r_{k+1}\le r_k`$, and $`r_{k+1}<r_k`$ if $`k\ge2`$.

Let $`b>e^{1/e}`$. Then $`I_k\to\infty`$ by Theorem 3.19, and $`d_{k+1}\ge\lambda I_k\,d_k`$. Choose $`k_0`$ with $`\lambda I_k\ge2`$ for all $`k\ge k_0`$. Then $`d_{k+1}\ge2d_k`$ for $`k\ge k_0`$, so $`d_k\to\infty`$ and $`b>r_k`$ for all large $`k`$. Let $`b\le e^{1/e}`$. Then $`I_k`$ converges, $`d_k\to0`$, and $`b<r_k`$ for all large $`k`$, hence for all $`k`$. So $`r_k>e^{1/e}`$ for all $`k`$, and the limit is $`e^{1/e}`$. $`\square`$

The next values are $`r_3=1.8207\ldots`$, $`r_4=1.7068\ldots`$ and $`r_5=1.6369\ldots`$. The critical base of Theorem C appears again: if $`b>e^{1/e}`$, the rule holds for the integers $`x,y\ge0`$ from some level down, and if $`b\le e^{1/e}`$, it holds at no level.

For negative integers the rule fails when $`k\ge2`$, since the values are greater than $`c_k`$. For example, $`(-2)\mathbin{\mathrm{M}(10,-2)}(-2)=-0.5071\ldots`$, whose integer part is $`-1`$.

## 7.4. The limit $`n\to-\infty`$

By (26), the value at level $`-k`$ approaches the maximum when the iterates $`\mathrm{P}_j(m)`$ are large. For the bases up to $`e^{1/e}`$ they need not be large, and then the limit is another one.

*Proof of Theorem C.* Let $`m=\max(x,y)`$ and $`z_k=x\mathbin{\mathrm{M}(b,-k)}y`$. We use the fixed points $`\alpha_b\le e\le\beta_b`$ of Section 3.6, with $`\alpha_b=\beta_b=e`$ if $`b=e^{1/e}`$.

*Case 1: $`b>e^{1/e}`$, or $`b\le e^{1/e}`$ and $`m>\beta_b`$, or $`b<e^{1/e}`$ and $`m=\beta_b`$.* The limit to be proved is $`m`$. The bound (26) is

```math
0<z_k-m<\frac1\lambda\prod_{j=1}^{k-1}\frac1{\lambda\mathrm{P}_j(m)} .
```

If $`b>e^{1/e}`$ or $`m>\beta_b`$, then $`\mathrm{P}_j(m)\to\infty`$ by Theorem 3.19, and the factors tend to $`0`$. If $`b<e^{1/e}`$ and $`m=\beta_b`$, every factor is $`1/(\lambda\beta_b)=1/\ln\beta_b`$, which is less than $`1`$ because $`\beta_b>e`$. In both situations the product tends to $`0`$, and $`z_k\to m`$.

*Case 2: $`1<b<e^{1/e}`$ and $`m<\beta_b`$, or $`b=e^{1/e}`$ and $`m\le e`$.* The limit to be proved is $`\beta_b`$. By Theorem 3.19, $`\mathrm{P}_k(x)`$ and $`\mathrm{P}_k(y)`$ tend to $`\alpha_b`$, and their sum tends to $`2\alpha_b`$. As $`\alpha_b>0`$, we can choose $`c`$ and $`C`$ with

```math
\alpha_b<c<2\alpha_b<C .
```

By Theorem 3.23, $`c`$ and $`C`$ are in all the domains $`D_k`$. For all large $`k`$ the sum is between $`c`$ and $`C`$, and then

```math
\mathrm{L}_k(c)<z_k<\mathrm{L}_k(C) .
```

It is enough to show that $`\mathrm{L}_k(t)\to\beta_b`$ for every $`t>\alpha_b`$. The function $`\mathrm{L}_1`$ is continuous and increasing, it takes $`(\alpha_b,\infty)`$ onto itself, and there its only possible fixed point is $`\beta_b`$. If $`\alpha_b<t<\beta_b`$, then $`b^t<t`$, so $`t<\mathrm{L}_1(t)`$, and the sequence $`\mathrm{L}_k(t)`$ increases, stays below $`\beta_b`$ and converges to $`\beta_b`$. If $`t>\beta_b`$, then $`b^t>t`$, so $`\mathrm{L}_1(t)<t`$, and the sequence decreases, stays above $`\beta_b`$ and converges to $`\beta_b`$. If $`t=\beta_b`$, it is constant.

In Case 1 the limit is $`m=\max(x,y)`$, which is $`\max(x,y,\beta_b)`$ when $`b\le e^{1/e}`$. In Case 2, $`\max(x,y,\beta_b)=\beta_b`$. $`\square`$

|    $`b`$    | $`(x,y)`$  |    $`k=1`$ |    $`k=2`$ |    $`k=3`$ |    $`k=5`$ |   $`k=10`$ | limit                  |
|:---------:|:--------:|---------:|---------:|---------:|---------:|---------:|:-----------------------|
|   $`1.3`$   | $`(0,0)`$  | $`2.6419`$ | $`4.9264`$ | $`6.3044`$ | $`7.4590`$ | $`7.8460`$ | $`\beta_b=7.8570\ldots`$ |
| $`\sqrt2`$  | $`(0,0)`$  | $`2.0000`$ | $`3.1699`$ | $`3.6500`$ | $`3.9297`$ | $`3.9982`$ | $`\beta_b=4`$            |
| $`\sqrt2`$  | $`(1,3)`$  | $`4.1699`$ | $`4.1457`$ | $`4.0973`$ | $`4.0339`$ | $`4.0014`$ | $`\beta_b=4`$            |
| $`e^{1/e}`$ | $`(0,0)`$  | $`1.8842`$ | $`2.8793`$ | $`3.2198`$ | $`3.3177`$ | $`3.1547`$ | $`e=2.7182\ldots`$       |
|    $`2`$    | $`(0,0)`$  | $`1.0000`$ | $`1.0000`$ | $`0.6644`$ | $`0.0319`$ |          | $`0`$                    |
|    $`e`$    | $`(-1,1)`$ | $`1.1269`$ | $`1.0329`$ | $`1.0000`$ |          |          | $`1`$                    |

Table 5. Values of $`x\mathbin{\mathrm{M}(b,-k)}y`$, rounded, and their limit as $`k\to\infty`$.

Table 5 shows the two situations. For $`b\le e^{1/e}`$ small operands are forgotten: any two numbers below $`\beta_b`$ lead to the same limit $`\beta_b`$. For $`b>e^{1/e}`$ the limit is the maximum. The sequence need not be monotone, and at the critical base it is slow: with $`(0,0)`$ it passes above $`e`$, and at $`k=100`$ it is still $`2.7722\ldots`$

For $`b=\sqrt2`$ the theorem agrees with Theorem B: the constant value of $`2\mathbin{\mathrm{M}(\sqrt2,n)}2`$ is $`4=\beta_{\sqrt2}`$.

**Remark 7.11** (Two roads to the maximum)**.** Corollary 7.3 and Theorem C both lead from addition to the maximum. In the first the level is fixed and the base grows. In the second the base is fixed and the level goes down. Only the second one meets an obstacle, the fixed points of $`t\mapsto b^t`$.

**Remark 7.12** (Provenance)**.** Level $`-1`$ with $`b=e`$ is the log-sum-exp function, and its bounds are classical [4]. For $`b=e`$, Carroll [5] gave the limit $`\max(x,y)`$ as probable. The identity $`2\mathbin{\mathrm{M}(\sqrt2,n)}2=4`$ at all levels is in Heiber [12], who also proposes, for complex arguments, the study of the levels as $`n\to\pm\infty`$ [11].

Theorem C is related to a question on means. If $`\mathrm{P}_k(x)+\mathrm{P}_k(y)`$ is replaced by half of it, the result is the quasi-arithmetic mean of $`x`$ and $`y`$ generated by $`\mathrm{P}_k`$. Pasteczka [18] characterized the sequences of generators whose means tend to the maximum. For increasing convex generators $`f_k`$ the condition is $`f_k'(q)/f_k'(p)\to\infty`$ whenever $`p<q`$. Here $`\mathrm{P}_k'(q)/\mathrm{P}_k'(p)=b^{\,\sum_{j<k}(\mathrm{P}_j(q)-\mathrm{P}_j(p))}`$. So the means tend to the maximum if $`b>e^{1/e}`$, but not if $`1<b<e^{1/e}`$ and the operands are below $`\beta_b`$, because then the sum in the exponent converges. The operation itself has no factor $`1/2`$, its values are above the maximum, and it is this difference that brings $`\beta_b`$ into the limit.

Theorem B, Theorem C and Proposition 7.5 for $`N\ge3`$ were not found in the literature we consulted.

All the theorems, propositions and corollaries of this section, with Theorems B and C, have been checked in Lean 4 with Mathlib, for the real numbers. Several proofs in the file are more elementary than the ones above.

- In Theorem B, the inequalities $`e^t\ge1+t`$ and $`\ln t<t-1`$ take the place of the inequality of the means and of the concavity of $`h`$.

- The proof of Theorem C does not use (26): with the notation above, if $`\mathrm{P}_k(m)\to\infty`$ and $`\varepsilon>0`$, then $`\mathrm{P}_k(m+\varepsilon)\ge2\mathrm{P}_k(m)`$ for all large $`k`$, which gives $`m<z_k\le m+\varepsilon`$ at once.

- The last inequality of (26) follows by induction, without the mean value theorem. By the recurrence of Proposition 7.9(a) and $`\ln(1+u)<u`$, $`\Delta_k(x)<\Delta_{k-1}(b^x)\,b^{-x}/\lambda`$ for $`k\ge2`$, and $`\mathrm{P}_j(b^x)=\mathrm{P}_{j+1}(x)`$.

- In Proposition 7.10, the difference $`\mathrm{P}_k(t+1)-\mathrm{P}_k(t)`$ does not decrease with $`t`$, and the rule is equivalent to $`\mathrm{P}_k(1)>2\,\mathrm{P}_k(0)`$.

# 8. Negative levels for $`0<b<1`$

In this section $`0<b<1`$ and $`k\ge1`$. We keep the notation of Section 3: $`E(x)=b^x`$, the domains $`D_k=(u_k,v_k)`$ for $`k\ge2`$, the fixed point $`p`$ of $`E`$ and, when $`b<e^{-e}`$, the cycle $`E(\alpha)=\beta`$, $`E(\beta)=\alpha`$ with $`\alpha<p<\beta`$. By Corollary 4.2(b),

```math
x\mathbin{\mathrm{M}(b,-k)}y=\mathrm{L}_k\bigl(\mathrm{P}_k(x)+\mathrm{P}_k(y)\bigr) ,
```

and a real pair $`(x,y)`$ is admissible at level $`-k`$ if and only if

```math
\mathrm{P}_k(x)+\mathrm{P}_k(y)\in D_k .
\tag{28}
```

For $`b>1`$ this always holds. For $`0<b<1`$ the domains are bounded from level $`-2`$ on, and the sum can leave them. We ask at which levels there are admissible pairs, for which bases they exist at every level, and whether one pair can serve for all levels.

## 8.1. When are there admissible pairs?

At level $`-1`$ every real pair is admissible, because $`D_1=(0,\infty)`$.

**Proposition 8.1.** Let $`k\ge2`$. There are admissible real pairs at level $`-k`$ if and only if $`2u_k<v_k`$. If there are none at level $`-k`$, there are none at the levels below it.

*Proof.* When $`x`$ and $`y`$ run through $`\mathbb{R}`$, the numbers $`\mathrm{P}_k(x)`$ and $`\mathrm{P}_k(y)`$ run through $`D_k=(u_k,v_k)`$, and their sum through $`(2u_k,2v_k)`$. As $`u_k\ge0`$ and $`v_k>0`$, this interval meets $`D_k`$ if and only if $`2u_k<v_k`$. The domains are nested, so $`u_k`$ does not decrease and $`v_k`$ does not increase. If $`2u_k\ge v_k`$, then $`2u_{k+1}\ge2u_k\ge v_k\ge v_{k+1}`$. $`\square`$

A given operand $`x`$ has a partner $`y`$ at level $`-k`$ if and only if $`\mathrm{P}_k(x)<v_k-u_k`$, because $`\mathrm{P}_k(y)`$ can be taken as close to $`u_k`$ as we wish. At level $`-2`$ every real number has a partner, since $`u_2=0`$ and $`\mathrm{P}_2(x)<1=v_2`$. For $`k\ge3`$ we have $`u_k>0`$, and there are always numbers without a partner.

By Theorem 3.5, $`D_2=(0,1)`$, $`D_3=(b,1)`$ and $`D_4=(b,b^b)`$. This settles the first levels.

**Proposition 8.2.** There are admissible real pairs at level $`-2`$ for every $`0<b<1`$, at level $`-3`$ if and only if $`b<1/2`$, and at level $`-4`$ if and only if $`b<c`$, where $`c=0.3463\ldots`$ is the solution in $`(0,1)`$ of $`c^{\,c}=2c`$.

*Proof.* The conditions $`2u_k<v_k`$ are $`0<1`$, $`2b<1`$ and $`2b<b^b`$. For $`0<t<1`$, taking logarithms,

```math
t^{\,t}>2t\quad\Longleftrightarrow\quad(1-t)(-\ln t)>\ln2 .
\tag{29}
```

The left-hand side of the second inequality is a product of two positive decreasing functions. It decreases strictly from $`+\infty`$ to $`0`$ on $`(0,1)`$, so it is equal to $`\ln2`$ at exactly one point $`c`$, and $`t^{\,t}>2t`$ if and only if $`t<c`$. $`\square`$

For $`b=0.4`$, for example, there are admissible pairs at level $`-3`$ but none from level $`-4`$ on. For $`\frac12\le b<1`$ the last level with admissible pairs is $`-2`$.

## 8.2. The threshold $`1/16`$

For which bases are there admissible pairs at every negative level? The pair may change from one level to another. As $`u_k`$ and $`v_k`$ have limits, the question becomes one about the ratio $`\beta/\alpha`$ of the cycle of order two.

**Theorem 8.3** (threshold)**.** There are admissible real pairs at every negative level if and only if $`b\le1/16`$.

*Proof.* Let $`b<e^{-e}`$ and $`\zeta=\beta/\alpha`$. By Lemma 3.17, $`b`$ is a strictly decreasing function of $`\zeta`$, and $`\zeta=2`$ corresponds to $`b=1/16`$, with $`\alpha=1/4`$ and $`\beta=1/2`$. As $`1/16<e^{-e}=0.0659\ldots`$, we have $`\zeta\ge2`$ if $`b\le1/16`$, and $`1<\zeta<2`$ if $`1/16<b<e^{-e}`$.

If $`b\le1/16`$, then $`2\alpha\le\beta`$. By Lemma 3.22, $`2u_k<2\alpha\le\beta<v_k`$ for every $`k\ge2`$, and Proposition 8.1 gives admissible pairs at every level.

If $`1/16<b<e^{-e}`$, then $`v_k-2u_k\to\beta-2\alpha=\alpha(\zeta-2)<0`$. If $`b\ge e^{-e}`$, then $`v_k-2u_k\to p-2p=-p<0`$. In both cases $`2u_k>v_k`$ for all large $`k`$, and there are no admissible pairs at those levels. $`\square`$

This is part (i) of Theorem D. The base $`1/16`$ itself is included: there $`v_k-2u_k`$ tends to $`0`$, but it is positive at every level, because $`u_k<1/4`$ and $`v_k>1/2`$.

**Example 8.4.** Let $`b=1/16`$. The function $`E`$ exchanges $`1/4`$ and $`1/2`$, and $`\frac14+\frac14=\frac12`$. Hence, for every integer $`m\ge1`$,

```math
\tfrac14\mathbin{\mathrm{M}(\tfrac1{16},-2m)}\tfrac14=\tfrac12\qquad\text{and}\qquad
  \tfrac12\mathbin{\mathrm{M}(\tfrac1{16},-(2m-1))}\tfrac12=\tfrac14 .
```

In both cases $`\mathrm{P}_k`$ takes the operand to $`1/4`$, and the sum is $`1/2`$, which belongs to all the domains. Then $`\mathrm{L}_k(1/2)`$ is $`1/2`$ if $`k`$ is even and $`1/4`$ if $`k`$ is odd.

**Remark 8.5** (An explicit pair)**.** For $`b\le1/16`$ a pair for each level can be written down without the cycle. Let $`a>0`$ be the solution of $`b^a=2a`$. Since $`b^{1/4}\le1/2`$, we have $`a\le1/4`$, and $`b^{2a}=(2a)^2\le a`$. So $`E`$ takes $`[a,2a]`$ onto an interval that contains $`[a,2a]`$. By induction $`[a,2a]\subset D_k`$ for every $`k`$, and $`x=y=\mathrm{L}_k(a)`$ is admissible at level $`-k`$, because the sum is $`2a`$. This is the argument used in the Lean file.

The same reasoning works for more operands.

**Corollary 8.6** ($`N`$ operands)**.** Let $`N\ge2`$ be an integer. At every negative level there are $`N`$ real operands for which the operation is defined if and only if $`b\le b_N`$, where

```math
b_N=N^{-N^{N/(N-1)}/(N-1)} .
```

*Proof.* By induction, the operation with $`N`$ operands exists at level $`-k`$ if and only if the sum of the $`\mathrm{P}_k(x_j)`$ is in $`D_k`$. The partial sums add no condition, because the terms are positive and each partial sum lies between one of its terms and the total. The total runs through $`(Nu_k,Nv_k)`$, and the condition of Proposition 8.1 becomes $`Nu_k<v_k`$. The proof of Theorem 8.3 applies with $`N`$ in the place of $`2`$, since $`\beta=N\alpha`$ means $`\zeta=N`$, and (11) gives $`-\ln b_N=\frac{\ln N}{N-1}N^{N/(N-1)}`$. For $`b\ge e^{-e}`$ the limit of $`v_k-Nu_k`$ is $`(1-N)p<0`$. $`\square`$

The first values are $`b_2=1/16`$, $`b_3=0.0575\ldots`$ and $`b_4=0.0531\ldots`$

**Remark 8.7** (Real and complex operands)**.** Theorem 8.3 is a statement about real operands. The barrier $`2u_k<v_k`$ exists only because $`\mathrm{P}_k(x)`$ stays in $`D_k`$ when $`x`$ is real. Section 9 returns to the question with complex operands and complex values.

## 8.3. The last level when $`b>1/16`$

For $`1/16<b<1`$ let $`K(b)`$ be the smallest $`k\ge2`$ with $`2u_k\ge v_k`$. By Proposition 8.1 and Theorem 8.3, $`K(b)`$ exists, and there are admissible pairs exactly at the levels $`-1,-2,\ldots,-(K(b)-1)`$. The computation is short: start with $`(u,v)=(0,1)`$ at $`k=2`$, replace $`(u,v)`$ by $`(b^v,b^u)`$ at each step, and stop when $`2u\ge v`$. Table 6 gives some values.

| $`b`$        | $`0.5`$ | $`0.4`$ | $`0.3`$ | $`0.2`$ | $`0.1`$ | $`0.07`$ | $`0.063`$ | $`0.0626`$ | $`\le0.0625`$ |
|:-----------|:-----:|:-----:|:-----:|:-----:|:-----:|:------:|:-------:|:--------:|:-----------:|
| last level | $`-2`$  | $`-3`$  | $`-4`$  | $`-5`$  | $`-12`$ | $`-32`$  | $`-111`$  |  $`-180`$  |    none     |

Table 6. The last level with admissible real pairs, $`-(K(b)-1)`$.

**Theorem 8.8.** For every $`k\ge3`$ there is a number $`\gamma_k`$ such that, for $`0<b<1`$, there are admissible real pairs at level $`-k`$ if and only if $`b<\gamma_k`$. The sequence $`\gamma_3,\gamma_4,\ldots`$ is strictly decreasing and tends to $`1/16`$.

*Proof.* *The condition.* For $`k\ge3`$ the endpoints of $`D_k`$ are the positive numbers $`I_{k-1}`$ and $`I_{k-2}`$. Put $`\mu=-\ln b`$ and $`J_j=\mu I_j`$. Then

```math
J_0=0,\qquad J_1=\mu,\qquad J_{j+1}=\mu e^{-J_j},\qquad \ln I_{j+1}=-J_j .
```

So $`2u_k<v_k`$ means $`w_{k-2}>\ln2`$, where $`w_j=|J_j-J_{j-1}|`$. By Corollary 3.6, a term $`J_j`$ with odd $`j`$ is larger than its neighbours. Let $`S_k`$ be the set of the $`\mu>0`$ with $`w_{k-2}>\ln2`$. It is open, and $`S_{k+1}\subset S_k`$ by Proposition 8.1.

*The derivative of $`w_{k-2}`$ with respect to $`\mu`$ is positive on $`S_k`$.* For $`k=3`$, $`w_1=\mu`$. Let $`k\ge4`$ and $`\mu\in S_k`$. As $`\mu\in S_4`$, we have $`\mu(1-e^{-\mu})>\ln2`$. The left-hand side increases with $`\mu`$, and at $`\mu=1`$ it is $`1-1/e<\ln2`$. So $`\mu>1`$. Let $`j\le k-3`$ be odd. As $`\mu\in S_{j+3}`$,

```math
\ln2<J_j-J_{j+1}=J_j-\mu e^{-J_j}<J_j-e^{-J_j} ,
```

and the last expression is at most $`1-1/e`$ if $`J_j\le1`$. So $`J_j>1`$. Now write $`J_j'`$ for $`\mu\,dJ_j/d\mu`$. Then $`J_1'=J_1`$ and $`J_{j+1}'=J_{j+1}(1-J_j')`$. By induction, for odd $`j\le k-3`$,

```math
J_j'\ge J_j>1\qquad\text{and}\qquad J_{j+1}'<0 .
```

The first inequality gives the second, and $`J_{j+1}'<0`$ gives $`J_{j+2}'>J_{j+2}`$. If $`k`$ is even, then $`w_{k-2}=J_{k-3}-J_{k-2}`$, with $`J_{k-3}'>1`$ and $`J_{k-2}'<0`$. If $`k\ge5`$ is odd, then $`w_{k-2}=J_{k-2}-J_{k-3}`$. The induction for the odd index $`j=k-4`$ gives $`J_{k-3}'<0`$, and so $`J_{k-2}'=J_{k-2}(1-J_{k-3}')>0`$. In both cases the derivative is positive.

*The interval.* If a component of $`S_k`$ had a finite right end $`\mu_0`$, then $`w_{k-2}`$ would increase along it from values greater than $`\ln2`$, and $`w_{k-2}(\mu_0)>\ln2`$, which would put $`\mu_0`$ in $`S_k`$. So $`S_k`$ has only one component, of the form $`(\mu_k,\infty)`$. It is not empty, by Theorem 8.3, and $`\mu_k\ge\ln2`$, because $`S_k\subset S_3`$. We put $`\gamma_k=e^{-\mu_k}`$.

*The sequence.* At $`b=\gamma_k`$ we have $`2u_k=v_k`$. In the passage to $`D_{k+1}`$ one endpoint moves strictly inwards (Corollary 3.6), so $`2u_{k+1}>v_{k+1}`$, and this remains true near $`\gamma_k`$. Hence $`\gamma_{k+1}<\gamma_k`$. By Theorem 8.3, $`\gamma_k>1/16`$ for all $`k`$, and if $`b>1/16`$, then $`b\ge\gamma_k`$ for all large $`k`$. So the limit is $`1/16`$. $`\square`$

By Proposition 8.2, $`\gamma_3=1/2`$ and $`\gamma_4=0.3463\ldots`$. The next values are $`\gamma_5=0.2342\ldots`$, $`\gamma_6=0.1944\ldots`$ and $`\gamma_7=0.1581\ldots`$, and $`\gamma_{30}=0.0710\ldots`$. With $`\gamma_2=1`$, we have $`K(b)=k`$ exactly when $`\gamma_k\le b<\gamma_{k-1}`$. In particular, $`K(b)`$ does not decrease when $`b`$ decreases, and $`K(b)\to\infty`$ as $`b\to1/16`$ from the right.

## 8.4. One pair for all negative levels

In Theorem 8.3 the pair may depend on the level. It is much more to ask for a single pair that serves at all of them.

**Theorem 8.9.** Let $`c`$ be the number of Proposition 8.2 and let

```math
b^*=c^{1/c}=0.0468\ldots
```

A real pair $`(x,y)`$ is admissible at all negative levels if and only if $`x=y=p`$ and $`b\le b^*`$.

*Proof.* If $`b>1/16`$, no pair serves, by Theorem 8.3, and $`b>b^*`$. Let $`b\le1/16`$. Then $`b<e^{-e}`$, and $`u_k\to\alpha`$, $`v_k\to\beta`$.

*Only $`(p,p)`$ can serve.* Suppose that $`x\neq p`$. By Theorem 3.19(a), $`\mathrm{P}_k(x)\to\beta`$ along the even $`k`$ or along the odd $`k`$. Along the same $`k`$, $`\mathrm{P}_k(y)`$ tends to $`\alpha`$, to $`\beta`$ or, if $`y=p`$, to $`p`$. In any case the sum tends to a number not smaller than $`\beta+\alpha`$. If the pair were admissible at all levels, the sum would be less than $`v_k`$, and its limit would be at most $`\beta`$, a contradiction. The case $`y\neq p`$ is the same.

*When $`(p,p)`$ serves.* The sum is $`2p`$ at every level. So $`(p,p)`$ serves if and only if $`2p`$ is in every $`D_k`$, that is, $`2p\in D(b,\infty)=[\alpha,\beta]`$ (Theorem 3.23). As $`2p>p>\alpha`$, this means $`2p\le\beta`$. In the proof of Theorem 3.19 we saw that $`E^2(t)>t`$ for $`p<t<\beta`$ and $`E^2(t)<t`$ for $`t>\beta`$. Hence $`2p\le\beta`$ if and only if $`E^2(2p)\ge2p`$. From $`b^p=p`$ we get

```math
E(2p)=p^2,\qquad E^2(2p)=b^{\,p\cdot p}=p^{\,p} .
```

So the condition is $`p^{\,p}\ge2p`$, which means $`p\le c`$ by (29). Finally, $`b=p^{1/p}`$, and $`(\ln t)/t`$ is strictly increasing on $`(0,1)`$. So $`p\le c`$ if and only if $`b\le c^{1/c}=b^*`$. $`\square`$

This is part (ii) of Theorem D. The bases between $`0`$ and $`1`$ are thus divided into three ranges:

- for $`0<b\le b^*`$, there are admissible pairs at every negative level, and $`(p,p)`$ serves for all levels;

- for $`b^*<b\le1/16`$, there are admissible pairs at every negative level, but no pair serves for all;

- for $`1/16<b<1`$, there are no admissible pairs below level $`-(K(b)-1)`$.

## 8.5. The deep levels in base $`1/16`$

So far we asked whether the operation exists. We now ask what happens to its value when the level goes down without bound, as Theorem C did for $`b>1`$. We put

```math
F=E\circ E .
```

It is an increasing function, with fixed points $`\alpha<p<\beta`$ if $`b<e^{-e}`$ (Corollary 3.18). By Theorem 3.19, its iterates $`F^m`$ tend to $`\alpha`$ on $`(-\infty,p)`$ and to $`\beta`$ on $`(p,\infty)`$. At the even levels, $`\mathrm{P}_{2m}=F^m`$.

First consider even negative levels with $`0<b<1/16`$ and $`x,y<p`$.

**Proposition 8.10.** Let $`0<b<1/16`$ and let $`x`$ and $`y`$ be real numbers smaller than $`p`$. For all large $`m`$ the pair $`(x,y)`$ is admissible at level $`-2m`$, and $`x\mathbin{\mathrm{M}(b,-2m)}y\to p`$ as $`m\to\infty`$.

*Proof.* The sum $`s_m=F^m(x)+F^m(y)`$ tends to $`2\alpha`$, and $`\alpha<2\alpha<\beta`$, because $`\zeta>2`$. So, for large $`m`$, $`s_m`$ lies in a closed interval $`[r,t]\subset(\alpha,\beta)`$, which is contained in $`D(b,\infty)`$, and the pair is admissible. The value is $`\mathrm{L}_{2m}(s_m)`$, and $`\mathrm{L}_{2m}`$ is the inverse of $`F^m`$. The inverse of $`F`$ takes $`(\alpha,\beta)`$ onto itself and moves each point towards $`p`$, since $`F(t)<t`$ on $`(\alpha,p)`$ and $`F(t)>t`$ on $`(p,\beta)`$. So $`\mathrm{L}_{2m}(r)\to p`$ and $`\mathrm{L}_{2m}(t)\to p`$. As $`\mathrm{L}_{2m}`$ is increasing, $`\mathrm{L}_{2m}(s_m)`$ lies between these two numbers. $`\square`$

For $`1/16<b<1`$, sufficiently deep negative levels admit no real pair. At $`b=1/16`$, both admissibility and the limiting behaviour depend on the operands. We use the linearization theorem of Koenigs to describe this dependence.

Let $`b=1/16`$, so that $`\alpha=1/4`$, $`\beta=1/2`$ and $`p=0.3642\ldots`$ At both $`\alpha`$ and $`\beta`$ the derivative of $`F`$ is

```math
\rho=E'(\alpha)E'(\beta)=\lambda^2\alpha\beta=2(\ln2)^2=0.9609\ldots ,
```

which is between $`0`$ and $`1`$. By the linearization theorem of Koenigs [16], the limits

```math
\Psi_\alpha(t)=\lim_{m\to\infty}\frac{F^m(t)-\alpha}{\rho^m}\quad(t<p),\qquad
  \Psi_\beta(t)=\lim_{m\to\infty}\frac{F^m(t)-\beta}{\rho^m}\quad(t>p)
```

exist and define real analytic functions with

```math
\Psi_\alpha\circ F=\rho\,\Psi_\alpha,\quad \Psi_\alpha(\alpha)=0,\quad \Psi_\alpha'(\alpha)=1,\qquad
  \Psi_\beta\circ F=\rho\,\Psi_\beta,\quad \Psi_\beta(\beta)=0,\quad \Psi_\beta'(\beta)=1 .
\tag{30}
```

Koenigs’ theorem gives them near the fixed points, and the equations extend them to the whole half-lines, because every orbit enters the neighbourhood. They are strictly increasing, since $`F`$ is and their derivatives at the fixed points are positive.

**Lemma 8.11.** $`\Psi_\beta`$ is an increasing bijection from $`(p,\infty)`$ onto $`(-\infty,B)`$, where $`B=\Psi_\beta(1)/\rho=0.0690\ldots`$ Moreover, $`\Psi_\alpha(t)\to+\infty`$ as $`t\to p`$ from the left.

*Proof.* As $`t\to\infty`$, $`F(t)\to E(0)=1`$, so $`\Psi_\beta(t)=\Psi_\beta(F(t))/\rho\to\Psi_\beta(1)/\rho`$. Take $`t_0`$ in $`(p,\beta)`$, so that $`\Psi_\beta(t_0)<0`$, and let $`t_j`$ be the point of $`(p,\beta)`$ with $`F^j(t_j)=t_0`$. Then $`t_j\to p`$ and $`\Psi_\beta(t_j)=\rho^{-j}\Psi_\beta(t_0)\to-\infty`$. For $`\Psi_\alpha`$ the argument is the same with $`t_0`$ in $`(\alpha,p)`$, where $`\Psi_\alpha(t_0)>0`$. $`\square`$

**Theorem 8.12** (deep levels in base $`1/16`$)**.** Let $`b=1/16`$ and let $`x`$ and $`y`$ be real.

- \(a\) Let $`x,y<p`$ and $`\sigma=\Psi_\alpha(x)+\Psi_\alpha(y)`$. If $`\sigma<B`$, the pair is admissible at level $`-2m`$ for all large $`m`$, and

```math
\lim_{m\to\infty}x\mathbin{\mathrm{M}(\tfrac1{16},-2m)}y=\Psi_\beta^{-1}(\sigma) ,
```

a number greater than $`p`$. If $`\sigma>B`$, the pair is not admissible at level $`-2m`$ for any large $`m`$.

- \(b\) If $`x\ge p`$ or $`y\ge p`$, the pair is not admissible at level $`-2m`$ for any large $`m`$.

- \(c\) If $`x,y<p`$ and $`\sigma=B`$, the pair is admissible at level $`-2m`$ for all large $`m`$, and $`x\mathbin{\mathrm{M}(\frac1{16},-2m)}y\to+\infty`$.

*Proof.* (a) By (30), $`\Psi_\alpha(F^m(x))=\rho^m\Psi_\alpha(x)`$, which tends to $`0`$. Near $`\alpha`$ we have $`\Psi_\alpha(t)=(t-\alpha)(1+o(1))`$, so $`F^m(x)=\alpha+\rho^m\bigl(\Psi_\alpha(x)+o(1)\bigr)`$. The same holds for $`y`$. As $`2\alpha=\beta`$, the sum of the two is

```math
s_m=\beta+\rho^m\bigl(\sigma+o(1)\bigr) .
```

This is where the base $`1/16`$ enters: the sum of two numbers near the lower point of the cycle falls near the upper one. Hence $`\Psi_\beta(s_m)=\rho^m(\sigma+o(1))`$, that is,

```math
\sigma_m:=\rho^{-m}\Psi_\beta(s_m)\longrightarrow\sigma .
```

For large $`m`$ we have $`s_m>p`$. The pair is admissible if and only if $`s_m=F^m(t)`$ for some real $`t`$, and then $`t`$ is the value. As $`F^m`$ is increasing and fixes $`p`$, such a $`t`$ is greater than $`p`$. By (30) and the injectivity of $`\Psi_\beta`$, for $`t>p`$ the equation $`s_m=F^m(t)`$ is equivalent to $`\Psi_\beta(t)=\sigma_m`$. By Lemma 8.11, it has a solution if and only if $`\sigma_m<B`$. If $`\sigma<B`$, this holds for all large $`m`$, and the value $`\Psi_\beta^{-1}(\sigma_m)`$ tends to $`\Psi_\beta^{-1}(\sigma)`$. If $`\sigma>B`$, it fails for all large $`m`$.

\(b\) Let $`x\ge p`$. Then $`\mathrm{P}_{2m}(x)`$ tends to $`\beta`$ or is equal to $`p`$, and $`\mathrm{P}_{2m}(y)`$ tends to a number not smaller than $`\alpha`$. The limit of the sum is at least $`p+\alpha>2\alpha=\beta`$, while $`v_{2m}\to\beta`$. So the sum leaves $`D_{2m}`$.

\(c\) The first-order terms of $`s_m`$ and of the endpoint $`v_{2m}`$ are now equal, and we compare the second-order ones. Put $`\mu=\ln16`$. For $`a\in\{\alpha,\beta\}`$ let $`H_a(t)=a+t+C_at^2+O(t^3)`$ be the inverse of $`\Psi_a`$ near $`0`$. The terms in $`t^2`$ of the equation $`F(H_a(t))=H_a(\rho t)`$ give

```math
C_a=\frac{F''(a)}{2\rho(\rho-1)},\qquad F''(a)=\mu^3E(a)\,a\,\bigl(\mu E(a)-1\bigr) .
```

Since $`\mu E(\alpha)=\mu/2=2\ln2>1`$, $`\mu E(\beta)=\mu/4=\ln2<1`$ and $`\rho<1`$, we have $`C_\alpha<0<C_\beta`$. Let $`U=\Psi_\alpha(x)`$ and $`V=\Psi_\alpha(y)`$, so that $`U+V=B`$. Then

```math
s_m=H_\alpha(\rho^mU)+H_\alpha(\rho^mV)=\beta+\rho^mB+C_\alpha\rho^{2m}(U^2+V^2)+O(\rho^{3m}) .
```

The right endpoint of $`D_{2m}`$ is $`v_{2m}=F^{m-1}(1)`$, and $`\Psi_\beta(v_{2m})=\rho^{m-1}\Psi_\beta(1)=\rho^mB`$. So

```math
v_{2m}-s_m=\rho^{2m}\bigl(C_\beta B^2-C_\alpha(U^2+V^2)\bigr)+O(\rho^{3m}) ,
```

which is positive for large $`m`$. As $`u_{2m}<\alpha<s_m`$, the pair is admissible. Its value $`t_m`$ is greater than $`p`$, and $`\Psi_\beta(t_m)=\sigma_m\to B`$. By Lemma 8.11, $`t_m\to+\infty`$. $`\square`$

In the coordinates of Koenigs, the limit is an addition once more: the coordinate $`\Psi_\beta`$ of the value is the sum of the coordinates $`\Psi_\alpha`$ of the operands. In particular, it is strictly increasing in each operand. It tends to $`+\infty`$ as $`\sigma`$ increases to $`B`$, in agreement with part (c).

**Corollary 8.13** (odd levels)**.** Let $`b=1/16`$, let $`x,y>p`$ and let $`\tau=\Psi_\alpha(b^x)+\Psi_\alpha(b^y)`$. If $`\tau<B`$, then $`x\mathbin{\mathrm{M}(\tfrac1{16},-(2m+1))}y`$ exists for all large $`m`$ and tends to $`\log_b\Psi_\beta^{-1}(\tau)`$, a number smaller than $`p`$. If $`\tau=B`$, it exists for all large $`m`$ and tends to $`-\infty`$.

*Proof.* By the recurrence, $`x\mathbin{\mathrm{M}(b,-(2m+1))}y=\log_b\bigl(b^x\mathbin{\mathrm{M}(b,-2m)}b^y\bigr)`$. As $`E`$ is decreasing and $`E(p)=p`$, the numbers $`b^x`$ and $`b^y`$ are smaller than $`p`$, and the theorem applies to them. The value inside the logarithm tends to a number greater than $`p`$ if $`\tau<B`$, and to $`+\infty`$ if $`\tau=B`$, and $`\log_b`$ is continuous and decreasing, with limit $`-\infty`$ at $`+\infty`$. $`\square`$

|  $`b`$   |    $`(x,y)`$    |  $`k=100`$   |  $`k=400`$   |  $`k=1600`$  |      limit       |
|:------:|:-------------:|:----------:|:----------:|:----------:|:----------------:|
| $`1/16`$ |    $`(0,0)`$    | $`0.444625`$ | $`0.451418`$ | $`0.451433`$ | $`0.451432\ldots`$ |
| $`1/16`$ |  $`(-1,0.2)`$   | $`0.450929`$ | $`0.456427`$ | $`0.456439`$ | $`0.456439\ldots`$ |
| $`1/16`$ |  $`(1/4,1/4)`$  |   $`0.5`$    |   $`0.5`$    |   $`0.5`$    |      $`1/2`$       |
| $`1/16`$ | $`(0.26,0.26)`$ | $`0.528994`$ | $`0.531194`$ | $`0.531200`$ | $`0.531199\ldots`$ |
| $`1/16`$ | $`(0.28,0.28)`$ |     —      |     —      |     —      | none, $`\sigma>B`$ |
| $`0.06`$ |  $`(-1,0.2)`$   | $`0.374848`$ | $`0.361660`$ | $`0.361580`$ | $`0.361579\ldots`$ |

Table 7. Values of $`x\mathbin{\mathrm{M}(b,-k)}y`$ at deep even levels, rounded. A dash means that the pair is not admissible. The limit is that of Theorem 8.12 for $`b=1/16`$ and $`p`$ for $`b=0.06`$.

For $`0<b<1/16`$ and $`x,y<p`$, the values at sufficiently deep even negative levels exist and converge to $`p`$ (Proposition 8.10). At $`b=1/16`$, admissibility and the limiting behaviour depend on the operands, as Theorem 8.12 and Table 7 show. By contrast, for $`b>1`$ the limit in Theorem C depends on the operands only through their maximum.

## 8.6. How fast the last level goes down

As $`b\to1/16`$ from the right, the last level with admissible pairs goes to $`-\infty`$. It does so logarithmically.

**Proposition 8.14.** Let $`\rho_0=2(\ln2)^2`$. As $`b`$ decreases to $`1/16`$,

```math
K(b)=\frac2{-\ln\rho_0}\,\ln\frac1{b-1/16}+O(1),\qquad \frac2{-\ln\rho_0}=50.1521\ldots
```

*Proof.* We consider $`b`$ in a small interval $`[\frac1{16},\frac1{16}+\eta]\subset(0,e^{-e})`$, and put $`\delta=b-\frac1{16}`$, $`F=E\circ E`$ and $`\rho_b=F'(\alpha)=F'(\beta)=(\ln b)^2\alpha\beta`$. In the notation of (11), the derivative of $`\ln(-\ln b)`$ with respect to $`\zeta`$ at $`\zeta=2`$ is $`\frac1{2\ln2}-\ln2>0`$. So $`db/d\zeta=-\frac{1-\rho_0}8\neq0`$ there. By the inverse function theorem $`\zeta`$, $`\alpha`$, $`\beta`$ and $`\rho_b`$ are smooth functions of $`b`$, and, as $`\alpha=1/4`$ at $`b=1/16`$,

```math
2\alpha-\beta=\alpha(2-\zeta)=\frac2{1-\rho_0}\,\delta+O(\delta^2),\qquad \rho_b=\rho_0+O(\delta) .
```

*The endpoints.* The endpoints of $`D_{2n+2}`$ are $`F^n(0)`$ and $`F^n(1)`$. The distances $`a_n=\alpha-F^n(0)`$ and $`d_n=F^n(1)-\beta`$ are positive. We show that both lie between two constant multiples of $`\rho_b^n`$, with constants that do not depend on $`b`$ or $`n`$. Choose neighbourhoods of the two points of the cycle in which $`0<r\le F'\le R<1`$ and $`|F''|`$ is bounded, for all $`b`$ in the interval. For $`b=1/16`$ the two sequences enter them, so, if $`\eta`$ is small, by continuity they enter at a common index $`N`$ for all $`b`$, and there the distances have a positive minimum. From then on let $`e_n`$ be one of the two distances, and put $`w_n=e_{n+1}/(\rho_be_n)`$. By the mean value theorem and Taylor’s formula,

```math
\frac rR\le w_n\le\frac Rr,\qquad |w_n-1|\le Ce_n,\qquad e_n\le e_NR^{\,n-N},
```

with $`C`$ independent of $`b`$ and $`n`$. The logarithm has a bounded derivative on $`[r/R,R/r]`$. So $`\sum_{n\ge N}|\ln w_n|\le C'e_N/(1-R)`$, uniformly in $`b`$, and the product of the $`w_n`$ stays between two positive constants. As $`e_N`$ also does, the claim follows for $`n\ge N`$. The finitely many indices $`n<N`$ only change the constants.

*The first failure.* We have

```math
v_{2n+2}-2u_{2n+2}=-(2\alpha-\beta)+d_n+2a_n .
```

Let $`n`$ be the first index at which this is not positive, and put $`Q_n=d_n+2a_n`$. Then $`Q_n\le2\alpha-\beta<Q_{n-1}`$. As $`\rho_b\ge r`$, $`\rho_b^n`$ lies between two constant multiples of $`\delta`$. So $`n=\ln(1/\delta)/(-\ln\rho_b)+O(1)`$, and to replace $`\rho_b`$ by $`\rho_0`$ changes this by $`O(\delta\ln(1/\delta))`$. By Proposition 8.1, $`K(b)`$ is $`2n+2`$ or $`2n+1`$. $`\square`$

For $`b=\frac1{16}+10^{-j}`$ with $`j=6,8,10,12,16,20`$, the computation gives $`K(b)=407`$, $`638`$, $`869`$, $`1099`$, $`1561`$ and $`2023`$. The difference between $`K(b)`$ and the main term is between $`-287`$ and $`-285`$ in all these cases.

**Remark 8.15** (Provenance)**.** The cycle of order two and the limits of the towers are classical [15], and so is the theorem of Koenigs. Theorem D, the bases $`b_N`$, the last level $`K(b)`$, Theorem 8.12 and Proposition 8.14 were not found in the literature we consulted. For $`0<b<1`$ we found no earlier study of the negative levels.

All the theorems, propositions, lemmas and corollaries of this section have been checked in Lean 4 with Mathlib, for the real numbers, except that the functions $`\Psi_\alpha`$ and $`\Psi_\beta`$ are real analytic. For these functions the file proves that the limits exist, that they are continuous and strictly increasing, (30) and Lemma 8.11; the part of the theorem of Koenigs that is needed is proved there too. The decimal values were computed separately.

Many proofs in the file are different from the ones above. Part (i) of Theorem D is proved through Remark 8.5 and an estimate for $`b>1/16`$, and part (ii) through a convexity argument in the place of the list of the fixed points of $`E^2`$. The other differences are the following.

- *Theorem 8.8* is proved without derivatives, by comparing two bases. Let $`b<c<1`$, let $`r=\ln b/\ln c>1`$, and write $`D(b,k)=(u_k(b),v_k(b))`$. Let $`k`$ be even and $`2u_k(c)\le v_k(c)`$. Then induction and the inequality $`r\le e^{r-1}`$ give

```math
r\,u_k(b)\le u_k(c)\qquad\text{and}\qquad v_k(c)\le v_k(b) ,
  \tag{31}
```

and so $`2u_k(b)<v_k(b)`$. The odd levels follow with one more exponential.

- *Corollary 8.6.* In base $`b_N`$ the cycle of order two is $`(u,Nu)`$ with $`u=N^{-N/(N-1)}`$. For the other bases, the comparison of two bases behind (31) is enough.

- *Proposition 8.10.* If $`z_m`$ is the value at level $`-2m`$, then $`F^m(z_m)\to2\alpha`$, while $`F^m(p-\varepsilon)\to\alpha`$ and $`F^m(p+\varepsilon)\to\beta`$. So $`p-\varepsilon<z_m<p+\varepsilon`$ for large $`m`$.

- *Theorem 8.12(c)* is proved without expansions of second order. For small $`d\neq0`$, $`\Psi_\beta(\tfrac12+d)<d<\Psi_\alpha(\tfrac14+d)`$. If $`\sigma=B`$, this gives $`\Psi_\beta(s_m)<\rho^mB`$ for large $`m`$, which is the condition for the pair to be admissible.

- *Proposition 8.14* is proved by comparing the domains in base $`b`$ with those in base $`1/16`$, without the cycle of base $`b`$.

# 9. The operator on the extended complex numbers

On the real numbers the operation $`\mathbin{\mathrm{M}(b,n)}`$ has exactly one neutral element for each $`n\ge0`$ and none for $`n<0`$ (Theorem 5.1 and Proposition 5.3). The neutral elements form a ladder: $`I_0=0`$ and $`I_{n+1}=b^{I_n}`$. To go down the ladder one has to compute $`\log_b0`$, then $`\log_b\log_b0`$, and so on, and the first step already fails. This section asks how far one can go down when infinite and complex numbers are allowed. The answer is Theorem E: two or three levels, and no more.

The base is still real, $`b>0`$ and $`b\neq1`$, and we write $`\lambda=\ln b`$ and $`E(z)=b^z`$.

## 9.1. The set and the three pieces

**Definition 9.1.** $`\overline{\mathbb{C}}`$ is the set of the points $`z=a+ci`$ with $`a,c\in[-\infty,+\infty]`$.

It contains $`\mathbb{C}`$, the four infinities of the axes $`\pm\infty`$ and $`\pm i\infty`$, the points with one finite and one infinite coordinate, and the four *corners* $`\pm\infty\pm i\infty`$. Only the rectangular form $`(a,c)`$ is kept. A computation whose result is not a single point of $`\overline{\mathbb{C}}`$ has no value. To define $`\mathbin{\mathrm{M}(b,n)}`$ we need an addition, an exponential and a logarithm.

- *Addition.* It is made on each axis separately. An infinite coordinate absorbs a finite one, and $`\infty-\infty`$ has no value.

- *Exponential.* $`b^{a+ci}`$ has radius $`b^a`$ and angle $`\lambda c`$. If the radius is $`0`$, the value is $`0`$ for every $`c`$, finite or infinite. If the radius is infinite and $`c`$ is finite, the value is the limit with $`c`$ fixed: the real part is $`+\infty`$, $`-\infty`$ or $`0`$ according to the sign of $`\cos(\lambda c)`$, and the imaginary part according to the sign of $`\sin(\lambda c)`$. If $`c=\pm\infty`$ and the radius is not $`0`$, the angle is unknown and there is no value.

- *Logarithm.* $`\log_bz=\log_b|z|+i\theta/\lambda`$, where $`\theta\in(-\pi,\pi]`$ is the angle of $`z`$. For $`c`$ finite, the angle of $`+\infty+ci`$ is $`0`$ and that of $`-\infty+ci`$ is $`\pi`$. For $`a`$ finite, the angle of $`a\pm i\infty`$ is $`\pm\pi/2`$. The number $`0`$ and the corners have no logarithm, because their direction is unknown.

The radius $`b^a`$ is $`0`$ when $`a=-\infty`$ and $`b>1`$, or $`a=+\infty`$ and $`0<b<1`$, and it is infinite in the two opposite cases. The logarithm of an infinite point, when it exists, has an infinite real part and a finite imaginary part.

**Definition 9.2.** In $`\overline{\mathbb{C}}`$, level $`0`$ is the addition. For $`n\ge1`$, $`u\mathbin{\mathrm{M}(b,n)}v=b^{\,\log_bu\mathbin{\mathrm{M}(b,n-1)}\log_bv}`$. For $`n\le-1`$, $`x\mathbin{\mathrm{M}(b,n)}y=\log_b\bigl(b^x\mathbin{\mathrm{M}(b,n+1)}b^y\bigr)`$. The operation exists when all the steps have a value.

Here the ascent and the descent are the definition, and not the short recurrence (5), because $`\log_b(b^x)=x`$ can fail: with $`b=e`$ and $`x=1+2\pi i`$, $`\log_b(b^x)=1`$. For real operands for which the real operation exists, all the steps stay in the real numbers, and the value is that of the previous sections.

We write $`\mathrm{P}_k(z)`$ for $`E`$ applied $`k`$ times and $`\mathrm{L}_k(z)`$ for the logarithm applied $`k`$ times, when the steps have values. Then, for $`k\ge1`$,

```math
x\mathbin{\mathrm{M}(b,-k)}y=\mathrm{L}_k\bigl(\mathrm{P}_k(x)+\mathrm{P}_k(y)\bigr) .
\tag{32}
```

#### Turns.

The logarithm can also be taken with an integer $`m`$ of additional turns: $`\log_bz+2\pi mi/\lambda`$. We write $`\mathrm{L}_{k\,|\,m_1,\ldots,m_k}`$ for the iterated logarithm with $`m_j`$ turns at the $`j`$-th application, and omit the indices when they are all $`0`$. The exponential has no such index here, because $`\overline{\mathbb{C}}`$ has no place to keep the turns of a value.

**Proposition 9.3** (inversion)**.** Let $`k\ge1`$.

- \(a\) If $`w`$ is a nonzero complex number and $`z=\mathrm{L}_{k\,|\,m_1,\ldots,m_k}(w)`$ exists, then $`\mathrm{P}_k(z)=w`$, whatever the indices are.

- \(b\) For $`z\in\mathbb{C}`$, $`\mathrm{L}_k(\mathrm{P}_k(z))`$ is defined and equals $`z`$ if and only if $`\lambda\operatorname{Im}(\mathrm{P}_j(z))\in(-\pi,\pi]`$ for every $`0\le j<k`$, where $`\mathrm{P}_0(z)=z`$. For every $`z`$ there are indices with $`\mathrm{L}_{k\,|\,m_1,\ldots,m_k}(\mathrm{P}_k(z))=z`$.

*Proof.* (a) The exponential undoes every branch of the logarithm.

\(b\) Write $`z_j=\mathrm{P}_j(z)`$. For $`0\le j<k`$, $`z_{j+1}=E(z_j)\ne0`$. Its principal logarithm to base $`b`$ equals $`z_j`$ exactly when $`\lambda\operatorname{Im}(z_j)\in(-\pi,\pi]`$. If all these conditions hold, the principal logarithms successively return $`z_{k-1},\ldots,z_0`$.

Conversely, suppose all $`k`$ principal logarithms exist and the last returns $`z`$. Applying $`E`$ successively to $`z`$ recovers the intermediate values in reverse order by (a). Thus each principal logarithm of $`z_{j+1}`$ returned $`z_j`$, so every strip condition holds.

For arbitrary $`z`$, choose at each step the branch that maps $`z_{j+1}`$ to $`z_j`$, starting with $`j=k-1`$. Each input on this path is nonzero, so these choices always exist. $`\square`$

## 9.2. Neutral elements

A *neutral element for the reals* at level $`n`$ is a point $`w`$ of $`\overline{\mathbb{C}}`$ with $`x\mathbin{\mathrm{M}(b,n)}w=x`$ for every real $`x`$.

**Lemma 9.4.** Let $`k\ge1`$ and $`w\in\overline{\mathbb{C}}`$. Then $`w`$ is neutral for the reals at level $`-k`$ if and only if $`\mathrm{P}_k(w)=0`$.

*Proof.* If $`\mathrm{P}_k(w)=0`$, the sum in (32) is $`\mathrm{P}_k(x)`$, and $`k`$ real logarithms return $`x`$. Conversely, let $`x`$ be real and let $`x\mathbin{\mathrm{M}(b,-k)}w=x`$. Put $`S=\mathrm{P}_k(x)+\mathrm{P}_k(w)`$. The logarithm of an infinite point is infinite when it exists. As $`x`$ is finite, $`S`$ and all the intermediate values are finite, and they are not $`0`$, since $`0`$ has no logarithm. By Proposition 9.3(a), $`S=\mathrm{P}_k(x)`$. As $`\mathrm{P}_k(x)`$ is finite, $`\mathrm{P}_k(w)=0`$. $`\square`$

So a neutral element is a point that $`k`$ exponentials take to $`0`$. No complex number is such a point, because $`b^z\neq0`$ for $`z\in\mathbb{C}`$. Neutral elements at the negative levels must be infinite.

**Theorem 9.5.** The points of $`\overline{\mathbb{C}}`$ that are neutral for the reals at level $`-k`$, $`k\ge1`$, are exactly those of Table 8.

| Base    | Level          | Neutral elements                                        |
|:--------|:---------------|:--------------------------------------------------------|
| $`b>1`$   | $`-1`$           | $`-\infty+ci`$, with any $`c\in[-\infty,+\infty]`$          |
|         | $`-2`$           | $`+\infty+ci`$, with $`c`$ finite and $`\cos(\lambda c)<0`$   |
|         | $`-3,-4,\ldots`$ | none                                                    |
| $`0<b<1`$ | $`-1`$           | $`+\infty+ci`$, with any $`c\in[-\infty,+\infty]`$          |
|         | $`-2`$           | $`-\infty+ci`$, with $`c`$ finite and $`\cos(\lambda c)>0`$   |
|         | $`-3`$           | $`-\infty+ci`$, with $`\lambda c`$ an odd multiple of $`\pi`$ |
|         | $`-4,-5,\ldots`$ | none                                                    |

Table 8. All the neutral elements for the reals at the negative levels in $`\overline{\mathbb{C}}`$.

*Proof.* Let $`N_k`$ be the set of the points $`w`$ with $`\mathrm{P}_k(w)=0`$. By Lemma 9.4, these are the neutral elements of level $`-k`$. Then $`N_1`$ is the set of the points with $`E(w)=0`$, and $`w\in N_{k+1}`$ if and only if $`E(w)\in N_k`$. From the rules of the exponential we use two facts:

- \(i\) $`E(w)=0`$ if and only if the radius is $`0`$;

- \(ii\) if $`E(w)`$ is infinite, then the radius is infinite, $`c`$ is finite, the real part of $`E(w)`$ has the sign of $`\cos(\lambda c)`$, and its imaginary part is $`0`$ or $`\pm\infty`$.

*The case $`b>1`$.* By (i), $`N_1`$ is the set of the $`-\infty+ci`$. The points of $`N_1`$ are infinite, so $`E(w)\in N_1`$ means that $`w=+\infty+ci`$ with $`c`$ finite and $`\cos(\lambda c)<0`$. This is $`N_2`$. If $`w\in N_3`$, then $`E(w)=+\infty+c'i`$ with $`c'`$ finite and $`\cos(\lambda c')<0`$. By (ii), $`c'=0`$, and $`\cos0=1`$, a contradiction. So $`N_3`$ is empty, and then so are all the following ones.

*The case $`0<b<1`$.* Now $`N_1`$ is the set of the $`+\infty+ci`$, and the radius is infinite when the real part is $`-\infty`$. So $`E(w)\in N_1`$ means that $`w=-\infty+ci`$ with $`c`$ finite and $`\cos(\lambda c)>0`$. This is $`N_2`$. Next, $`E(w)\in N_2`$ means that $`E(w)=-\infty+c'i`$ with $`c'`$ finite and $`\cos(\lambda c')>0`$. By (ii), $`c'=0`$, which satisfies the condition, and $`w=-\infty+ci`$ with $`\sin(\lambda c)=0`$ and $`\cos(\lambda c)<0`$. This is $`N_3`$. If $`w\in N_4`$, then $`E(w)=-\infty+c'i`$ with $`\lambda c'`$ an odd multiple of $`\pi`$, so $`c'`$ is finite and not $`0`$, against (ii). So $`N_4`$ is empty, and so are the following ones. $`\square`$

This proves Theorem E. For example, with $`b=2`$ and $`w=+\infty+(\pi/\ln2)i`$ we have $`2^w=-\infty`$ and $`2^{-\infty}=0`$, so that $`x\mathbin{\mathrm{M}(2,-2)}w=\log_2\log_2\bigl(2^{2^x}+0\bigr)=x`$ for every real $`x`$.

**Corollary 9.6** (extended real line)**.** Among the points of $`[-\infty,+\infty]`$, the neutral elements for the reals at the negative levels are $`-\infty`$ at level $`-1`$ if $`b>1`$, and $`+\infty`$ at level $`-1`$ and $`-\infty`$ at level $`-2`$ if $`0<b<1`$. The points $`A\in[-\infty,+\infty]`$ with $`x\mathbin{\mathrm{M}(b,-k)}A=A`$ for every real $`x`$ are $`+\infty`$, at every level $`-k`$, if $`b>1`$, and $`-\infty`$, at level $`-1`$ only, if $`0<b<1`$.

*Proof.* For the neutral elements, take $`c=0`$ in Table 8. Now let $`x\mathbin{\mathrm{M}(b,-k)}A=A`$ for every real $`x`$. If $`A`$ is real, Proposition 9.3(a) gives $`\mathrm{P}_k(x)+\mathrm{P}_k(A)=\mathrm{P}_k(A)`$, which is false, because $`\mathrm{P}_k(x)>0`$. So $`A`$ is infinite. The logarithms of a complex number, when they exist, are complex numbers. Hence the sum, and with it $`\mathrm{P}_k(A)`$, is infinite. For $`b>1`$, $`E(-\infty)=0`$ and $`E(+\infty)=+\infty`$. So $`A=+\infty`$, which satisfies the condition, because the logarithm of $`+\infty`$ is $`+\infty`$. For $`0<b<1`$, $`E(-\infty)=+\infty`$ and $`E(+\infty)=0`$, and the next values are finite. So $`k=1`$ and $`A=-\infty`$, which satisfies the condition, because the logarithm of $`+\infty`$ is now $`-\infty`$. $`\square`$

#### The ladder.

Choosing one neutral element at each level, the ladder continues to go up: for $`b>1`$,

```math
+\infty+\frac{\pi}{\lambda}\,i\ \longmapsto\ -\infty\ \longmapsto\ 0\ \longmapsto\ 1\ \longmapsto\ b\ \longmapsto\ \cdots
```

under $`E`$, and for $`0<b<1`$,

```math
-\infty+\frac{\pi}{\lambda}\,i\ \longmapsto\ -\infty\ \longmapsto\ +\infty\ \longmapsto\ 0\ \longmapsto\ 1\ \longmapsto\ \cdots
```

In any set to which $`E`$ extends, such a ladder has distinct steps.

**Proposition 9.7.** Let $`E`$ be extended to a set that contains $`\mathbb{R}`$, let $`K\ge0`$, and let $`(I_n)_{n\ge-K}`$ be elements of this set with $`I_0=0`$ and $`E(I_n)=I_{n+1}`$ for all $`n\geq-K`$. Then $`I_m\neq I_n`$ for $`m\neq n`$.

*Proof.* Let $`m<n`$ and $`I_m=I_n`$. If $`m\ge0`$, this contradicts Theorem 5.1. If $`m<0`$, we apply $`E`$ to both sides $`-m`$ times and get $`I_0=I_{n-m}`$. But $`I_0=0`$, and $`I_{n-m}=\mathrm{P}_{n-m}(0)`$ is a positive number, because $`n-m\ge1`$. $`\square`$

So, when the same point is proposed as the neutral element of two levels, no ladder passes through it. This is what happens for $`b>1`$ with $`+\infty`$ below level $`-2`$, as we shall see in Section 9.4.

#### Neutral for which numbers?

The points of Table 8 are neutral for the real numbers. For a complex number $`z`$ and $`w\in N_k`$, $`z\mathbin{\mathrm{M}(b,-k)}w=\mathrm{L}_k(\mathrm{P}_k(z))`$, and this is $`z`$ exactly under the condition of Proposition 9.3(b). At level $`-1`$ the condition is $`\lambda\operatorname{Im}(z)\in(-\pi,\pi]`$. At level $`-2`$ this is not enough: with $`b=e`$, $`w=+\infty+\pi i`$ and $`z=\ln\frac{5\pi}2+\frac\pi2i`$, we have $`e^z=\frac{5\pi}2i`$ and $`e^{e^z}=i`$, and the value is $`z-\ln5`$.

Two neutral elements cannot be combined: the sum in (32) is $`0+0=0`$, which has no logarithm. For this reason there is no contradiction in having many of them at one level.

## 9.3. Absorbing elements

**Theorem 9.8.** Let $`b>1`$. The points $`A`$ of $`\overline{\mathbb{C}}`$ with $`x\mathbin{\mathrm{M}(b,-1)}A=A`$ for every real $`x`$ are exactly the four points

```math
+\infty,\qquad +\infty+\frac{\pi}{2\lambda}\,i,\qquad +\infty+\frac{\pi}{\lambda}\,i,\qquad +\infty-\frac{\pi}{2\lambda}\,i .
```

For $`0<b<1`$ they are the same with $`-\infty`$ in the place of $`+\infty`$.

*Proof.* Let $`A=a+ci`$. If $`A`$ is a complex number, then $`x\mathbin{\mathrm{M}(b,-1)}A=A`$ would give $`b^x+b^A=b^A`$, which is false. If the radius of $`b^A`$ is $`0`$, the value is $`x`$, and not $`A`$. If $`c=\pm\infty`$ and the radius is not $`0`$, $`b^A`$ has no value. There remain the points with infinite radius and $`c`$ finite. If $`\lambda c`$ is not a multiple of $`\pi/2`$, then $`b^A`$ is a corner, the sum with $`b^x`$ is a corner, and it has no logarithm. If $`\lambda c`$ is a multiple of $`\pi/2`$, then $`b^A`$ is one of the four infinities of the axes. The sum with the real number $`b^x`$ has the same angle $`\theta_0\in\{0,\pi/2,\pi,-\pi/2\}`$, and its logarithm is $`a+(\theta_0/\lambda)i`$, with $`a=+\infty`$ if $`b>1`$ and $`a=-\infty`$ if $`0<b<1`$. It is equal to $`A`$ if and only if $`\lambda c=\theta_0`$. $`\square`$

These are the logarithms of the four infinities of the axes. Usually an absorbing element is unique, because two of them would have to absorb each other. Here the operation between two of the four need not exist: for $`+\infty`$ and $`+\infty+(\pi/\lambda)i`$, with $`b>1`$, the sum is $`(+\infty)+(-\infty)`$.

## 9.4. Approximate neutral elements at every level

Below the levels of Table 8 there is no exact neutral element in $`\overline{\mathbb{C}}`$. There are, however, families of complex numbers that become neutral in the limit, at every negative level.

**Theorem 9.9.** Let $`k\ge1`$, and let $`w`$ tend to $`0`$ through nonzero complex numbers, with any angles. Let $`Z(w)=\mathrm{L}_{k\,|\,m_1,\ldots,m_k}(w)`$, where the integers $`m_j`$ may depend on $`w`$. Then $`Z(w)`$ exists for all small $`w`$, and for every real $`x`$

```math
x\mathbin{\mathrm{M}(b,-k)}Z(w)\longrightarrow x\qquad(w\to0) .
```

*Proof.* Let $`Z_j`$ be the value after the $`j`$-th logarithm. The construction stops only if $`Z_j=0`$ for some $`j`$ with $`1\le j<k`$. Then $`Z_1=\mathrm{P}_{j-1}(0)`$, by Proposition 9.3(a), which is one of finitely many fixed numbers. But $`|Z_1|\ge\bigl|\log_b|w|\bigr|\to\infty`$. So $`Z(w)`$ exists for small $`w`$, and $`\mathrm{P}_k(Z(w))=w`$. The sum in (32) is $`\mathrm{P}_k(x)+w`$. At the point $`\mathrm{P}_k(x)`$ of $`D(b,k)`$ the successive real logarithms are $`\mathrm{P}_{k-1}(x),\ldots,\mathrm{P}_0(x)`$, and all but the last are positive, so $`\mathrm{L}_k`$ is continuous in a complex neighbourhood of it. Hence the value tends to $`\mathrm{L}_k(\mathrm{P}_k(x))=x`$. $`\square`$

A family is not a point. If $`w`$ is real and positive and all the indices are $`0`$, the limits of $`Z(w)`$ in $`\overline{\mathbb{C}}`$ are, for the levels $`-1`$, $`-2`$, $`-3`$,

```math
-\infty,\quad +\infty+\tfrac\pi\lambda i,\quad +\infty\qquad(b>1),\qquad\qquad
  +\infty,\quad -\infty,\quad -\infty+\tfrac\pi\lambda i\qquad(0<b<1) .
```

Each of them is the exact neutral element of its level, with one exception. For $`b>1`$, the limit at level $`-3`$, and at every level below it, is $`+\infty`$, which by Corollary 9.6 is the absorbing element. The family is neutral in the limit, but its limit point absorbs. What separates the two is the ratio between the finite imaginary part and the infinite real part of $`Z(w)`$, an angle that tends to $`0`$, and $`\overline{\mathbb{C}}`$ does not record it.

## 9.5. Opposites, complex values and complex operands

With complex numbers, the equation that fails on the real line at the negative levels gets a half answer.

**Proposition 9.10** (opposites)**.** Let $`k\ge1`$ and let $`x`$ be real. The number $`V=\mathrm{L}_k\bigl(-\mathrm{P}_k(x)\bigr)`$ exists. It is a complex number, it is not real, and $`\mathrm{P}_k(V)=-\mathrm{P}_k(x)`$. At level $`-1`$, $`V=x+(\pi/\lambda)i`$.

*Proof.* Suppose that one of the successive logarithms of $`-\mathrm{P}_k(x)`$ is real. Applying $`E`$ to it, once or more times, gives a positive number, and by Proposition 9.3(a) it gives $`-\mathrm{P}_k(x)<0`$ in the end. This is a contradiction. So no logarithm is real, none is $`0`$, and all exist. For $`k=1`$, $`\log_b(-b^x)=x+(\pi/\lambda)i`$. $`\square`$

Thus $`V`$ cancels the sum: $`\mathrm{P}_k(x)+\mathrm{P}_k(V)=0`$. But $`x\mathbin{\mathrm{M}(b,-k)}V`$ would be a logarithm of $`0`$, and it has no value in $`\overline{\mathbb{C}}`$. The opposite exists and does not lead to the neutral element.

We now return to the bases of Section 8, where many real pairs are not admissible. In $`\overline{\mathbb{C}}`$ the value nearly always exists.

**Theorem 9.11.** Let $`b`$ be a base, $`k\ge1`$, $`x`$ and $`y`$ real, and $`s=\mathrm{P}_k(x)+\mathrm{P}_k(y)`$.

- \(a\) $`x\mathbin{\mathrm{M}(b,-k)}y`$ has a value in $`\overline{\mathbb{C}}`$ if and only if $`s`$ is none of the numbers $`I_1,\ldots,I_{k-1}`$. The value is a complex number.

- \(b\) The value is real if and only if $`s\in D(b,k)`$, and then it is the value of the real operation.

- \(c\) If the first logarithm is taken with an index $`m\neq0`$, the value exists for all real $`x`$ and $`y`$ and is never real.

*Proof.* A logarithm, in any branch, of a complex number that is not a positive real number is not real, because its exponential would be positive. The same holds for the logarithm of a positive number with index $`m\neq0`$. So, once one of the successive logarithms of $`s`$ is not real, none of the following ones is real or $`0`$, and all exist. This proves (c). For (a), a step fails only if the $`j`$-th logarithm is $`0`$ for some $`j<k`$, and then $`s=\mathrm{P}_j(0)=I_j`$ by Proposition 9.3(a). Here $`j\ge1`$, because $`s>0`$. Conversely, if $`s=I_j`$ with $`1\le j<k`$, the $`j`$-th logarithm is $`0`$. For (b), if the value is a real number $`r`$, then $`s=\mathrm{P}_k(r)\in D(b,k)`$, and if $`s\in D(b,k)`$, all the logarithms are real. $`\square`$

For example, $`1\mathbin{\mathrm{M}(\tfrac12,-2)}1`$, which does not exist on the real numbers (Example 2.6), has the value $`1-(\pi/\ln2)i`$. For real operands, the number $`1/16`$ of Theorem 8.3 is therefore the border of the real values, and not of the existence of the operation: for $`1/16<b<1`$ and $`k\ge K(b)`$, no real pair gives a real value at level $`-k`$, but nearly every real pair gives a complex value.

With complex operands, this border disappears.

**Theorem 9.12.** Let $`b`$ be a base, $`k\ge1`$ and $`r`$ a real number. There are complex numbers $`x`$ and $`y`$ with $`x\mathbin{\mathrm{M}(b,-k)}y=r`$. With $`s=\mathrm{P}_k(r)`$, one can take

```math
x=\mathrm{L}_k(w)\qquad\text{and}\qquad y=\mathrm{L}_k(s-w)
```

for every complex $`w`$ such that neither $`w`$ nor $`s-w`$ is one of the numbers $`0,I_1,\ldots,I_{k-1}`$.

*Proof.* As in the previous proof, $`\mathrm{L}_k(w)`$ exists for every complex $`w`$ that is not $`0`$ or some $`I_j`$ with $`1\le j<k`$. By Proposition 9.3(a), $`\mathrm{P}_k(x)=w`$ and $`\mathrm{P}_k(y)=s-w`$. The sum is $`s=\mathrm{P}_k(r)`$, and $`k`$ real logarithms return $`r`$. $`\square`$

In particular, $`x=y=\mathrm{L}_k(s/2)`$ serves when $`s/2`$ is not one of the excluded numbers. For instance, in base $`1/2`$ no real pair is admissible at level $`-3`$. But with $`r=0`$ we have $`s=I_3=1/\sqrt2`$, and $`x=y=\mathrm{L}_3(s/2)=0.7735\ldots-4.5323\ldots\,i`$ gives $`x\mathbin{\mathrm{M}(\tfrac12,-3)}x=0`$. So Theorem 8.3 does not say that real values disappear below some level. It says that real operands no longer reach them.

## 9.6. What the principal logarithm loses

On the positive levels the extension to complex numbers also has a price. Take the extended operation of level $`2`$ of Section 5.5, now with the principal logarithm:

```math
x\circ y=b^{\,\log_bx\,\log_by},\qquad x,y\in\mathbb{C}\setminus\{0\} .
```

It is commutative, $`b`$ is neutral, $`1`$ is absorbing, and $`x\circ b^m=x^m`$ for every integer $`m`$, also when $`x`$ is negative or complex. But it is no longer associative. With $`b=2`$,

```math
\bigl((-1)\circ4\bigr)\circ\sqrt2=1\circ\sqrt2=1,\qquad (-1)\circ\bigl(4\circ\sqrt2\bigr)=(-1)\circ2=-1 .
```

Nor does it distribute over multiplication: $`(-1)\circ\bigl((-1)(-1)\bigr)=(-1)\circ1=1`$, but $`\bigl((-1)\circ(-1)\bigr)^2=e^{-2\pi^2/\ln2}`$, about $`4.29\cdot10^{-13}`$. The cause is the same in both cases: the exponential forgets the turns of the angle, and the principal logarithm cannot recover them. In the last example, $`\log_b\bigl((-1)(-1)\bigr)=\log_b1=0`$, and not $`2\pi i/\lambda`$.

At level $`-1`$ the same loss is visible in the simplest computation. For a complex $`z`$ we have $`z\mathbin{\mathrm{M}(b,-1)}z=\log_b2+\log_b(b^z)`$. By Proposition 9.3, the value is $`z+\log_b2`$ if $`\lambda\operatorname{Im}(z)\in(-\pi,\pi]`$, and differs from it by a nonzero multiple of $`2\pi i/\lambda`$ if not.

## 9.7. What is still missing

Table 9 compares $`\overline{\mathbb{C}}`$ with the usual sets. On the Riemann sphere there is a single infinite point, $`b^z`$ has no limit when $`z`$ tends to it, and $`b^\infty`$ has no value. So the sphere does not help here, although it is the usual completion of $`\mathbb{C}`$.

| Set                        | Exact neutral elements for the reals      | Opposite of a real number |
|:---------------------------|:------------------------------------------|:--------------------------|
| $`\mathbb{R}`$               | none                                      | none                      |
| $`[-\infty,+\infty]`$        | level $`-1`$, and level $`-2`$ if $`0<b<1`$     | none                      |
| $`\mathbb{C}`$               | none                                      | a complex number          |
| $`\mathbb{C}\cup\{\infty\}`$ | none                                      | a complex number          |
| $`\overline{\mathbb{C}}`$    | levels $`-1,-2`$, and level $`-3`$ if $`0<b<1`$ | a complex number          |

Table 9. Neutral elements and opposites at the negative levels, in five sets.

The set $`\overline{\mathbb{C}}`$ goes further than the others, but it loses information in four places.

- \(a\) *The angle of zero.* For $`b>1`$, all the points $`-\infty+ci`$ have the exponential $`0`$, and $`c`$ does not come back.

- \(b\) *The angle of the corners.* For $`b>1`$, $`+\infty+\frac{\pi}{6\lambda}i`$ and $`+\infty+\frac{\pi}{3\lambda}i`$ have the same exponential, the corner $`+\infty+i\infty`$. The angles were $`30^\circ`$ and $`60^\circ`$.

- \(c\) *The turns*, which the exponential forgets (Section 9.6).

- \(d\) *The infinitesimal angles*, which separate a neutral family from an absorbing point (Section 9.4).

What disappears is always an angle. The rectangular form $`(a,c)`$ cannot keep the angle of a number whose radius is $`0`$ or infinite, and it never keeps the turns. The polar form can. This is the reason for the Marta complex numbers of the next section, which keep the two forms together.

**Remark 9.13** (Provenance)**.** Level $`-1`$ on the extended real line is that of tropical algebra [17]. The point $`+\infty+(\pi/\ln b)i`$ at level $`-2`$ appears, without a proof of neutrality, in Heiber [11]. The transcomplex numbers of dos Reis and Anderson [8] also contain infinite numbers with a direction, given in polar form, with other rules for the exponential and the logarithm. The unwinding number is due to Corless and Jeffrey [6]. Theorems 9.5, 9.8, 9.9 and 9.12 were not found in the literature we consulted.

All the numbered propositions, theorems and corollaries of this section, Theorem E among them, have been checked in Lean 4 with Mathlib, with the set, the three pieces and the operation defined as above. So has the fact that the operation has the value of the real one wherever the latter exists. In the proof of Theorem 9.9, the file uses that the iterated logarithm of $`w`$ stops only if $`w`$ is one of the numbers $`0,I_1,\ldots,I_{k-1}`$, and not the growth of $`|\log_b|w||`$. The remarks and the numerical examples of the text are not in the file.

# 10. The operator on the Marta complex numbers

In $`\overline{\mathbb{C}}`$ what is lost is always an angle: that of a zero, that of an infinity, an infinitesimal angle, or a number of complete turns. In this section we enlarge the set so that these angles are stored, and study the operator there. Three questions guide the section. Does the exact neutral element then exist at every negative level? (No: Theorem 10.16.) What becomes of the approximate neutral elements of Theorem 9.9? (They become elements of the set: Theorem 10.17.) And what must be stored to have a neutral element at every level? (The object from which a logarithm was taken: Theorem 10.21.)

The base is real, $`b>0`$, $`b\ne1`$, with $`\lambda=\ln b`$ and $`E(z)=b^z`$, as before.

## 10.1. The set

#### Hyperreal numbers.

We fix an ordered field $`{}^{*}\mathbb{R}`$ that properly contains $`\mathbb{R}`$ and satisfies the *transfer principle*: every function and every set of real numbers has an extension to $`{}^{*}\mathbb{R}`$, and a first-order statement about them holds in $`\mathbb{R}`$ if and only if it holds in $`{}^{*}\mathbb{R}`$ for the extensions. Such a field exists, for instance an ultrapower of $`\mathbb{R}`$; see Robinson [20]. We use the same symbols for the extensions of $`b^x`$, $`\log_b`$, $`\sin`$ and $`\cos`$. The hyperintegers are written $`{}^{*}\mathbb{Z}`$, and $`{}^{*}\mathbb{C}={}^{*}\mathbb{R}+i\,{}^{*}\mathbb{R}`$. A hyperreal $`x`$ is *infinitesimal* if $`|x|<1/n`$ for every positive integer $`n`$, and *infinite* if $`|x|>n`$ for every $`n`$. We write $`x\approx y`$ if $`x-y`$ is infinitesimal, and also for elements of $`{}^{*}\mathbb{C}`$. As $`{}^{*}\mathbb{R}`$ is a field, nothing is absorbed in it: if $`\Omega`$ is infinite, then $`\Omega+3\neq\Omega`$ and $`\Omega-\Omega=0`$.

#### Ordinary objects.

A Marta complex number stores two forms at the same time, the rectangular one and the polar one.

**Definition 10.1.** An *ordinary object* is

```math
Z=\langle(a,c)\,;\,(r,\varphi,v)\rangle,\qquad a,c,r,v\in{}^{*}\mathbb{R},\quad r>0,\quad \varphi\in{}^{*}(-\pi,\pi],
```

with $`a=r\cos\Theta`$ and $`c=r\sin\Theta`$, where $`\Theta=\varphi+2\pi v`$. The number $`\Theta`$ is the *complete angle*, and $`v`$ is the *number of turns*, which may be negative or fractional. If $`v\in{}^{*}\mathbb{Z}`$, we say that $`Z`$ is in *whole form*.

For example, $`\langle(-1,0);(1,\pi,0)\rangle`$ is $`180^\circ`$ without turns, and $`\langle(-1,0);(1,0,\tfrac12)\rangle`$ is $`0^\circ`$ with half a turn. Both have $`\Theta=\pi`$, and they are different objects.

**Proposition 10.2.** An ordinary object is determined by $`(r,\varphi,v)`$, which can be prescribed at will, and also by $`(a,c,v)`$, which can be prescribed at will with $`(a,c)\neq(0,0)`$. Among the objects in whole form it is determined by $`(r,\Theta)`$.

*Proof.* The first claim is the definition. Given $`(a,c)\ne(0,0)`$ and $`v`$, we have $`r=\sqrt{a^2+c^2}`$, and the class of $`\Theta`$ modulo $`2\pi\,{}^{*}\mathbb{Z}`$ is the argument of $`a+ci`$. By transfer, the class of $`\Theta-2\pi v`$ has exactly one representative $`\varphi`$ in $`{}^{*}(-\pi,\pi]`$. If $`v\in{}^{*}\mathbb{Z}`$, then $`\varphi`$ is the representative of the class of $`\Theta`$, and $`v=(\Theta-\varphi)/2\pi`$. $`\square`$

#### Zeros.

There are three kinds of zeros, all with $`(a,c)=(0,0)`$ and $`r=0`$: the *common zero* $`0`$, which has no direction; the *directed zeros* $`0_\Theta`$, one for each complete angle $`\Theta\in{}^{*}\mathbb{R}`$; and the *undetermined zeros* $`0_u`$, whose complete angle $`u`$ can have more than one value. A zero is not an infinitesimal: an infinitesimal $`\varepsilon\neq0`$ is an ordinary object, and its value has the inverse $`1/\varepsilon`$ in the field $`{}^{*}\mathbb{C}`$.

#### Absolute infinities.

We add to $`{}^{*}\mathbb{R}`$ two symbols with $`-\infty<x<+\infty`$ for all $`x\in{}^{*}\mathbb{R}`$. An absolute infinity absorbs the hyperreals on its axis, $`\infty+x=\infty`$ for all $`x\in{}^{*}\mathbb{R}`$, infinite ones included. It cannot be a hyperreal number, because no field has an element $`X`$ with $`X+1=X`$.

**Definition 10.3.** An *absolute infinity* is $`Z=\langle(a,c)\,;\,(\infty,\varphi,v)\rangle`$ with $`a,c\in{}^{*}\mathbb{R}\cup\{\pm\infty\}`$, at least one of them $`\pm\infty`$, and $`\varphi`$, $`v`$ and $`\Theta`$ as in Definition 10.1. The *direction* of $`Z`$ is the class of $`\Theta`$ modulo $`2\pi`$, and it must agree with $`(a,c)`$. Let only one coordinate be $`\pm\infty`$, and let $`\Theta_0`$ be the angle of the half-axis of that coordinate. If the other coordinate is a finite hyperreal, the direction is the class of $`\Theta_0`$; if it is an infinite hyperreal, the direction is the class of a number infinitely close to $`\Theta_0`$. If both are $`\pm\infty`$, the direction lies in the open quadrant given by their signs.

The direction is known only modulo $`2\pi`$, but the element also stores the complete angle, with $`\varphi`$ and $`v`$. So many absolute infinities have the same rectangular form.

So the four corners of $`\overline{\mathbb{C}}`$, whose direction was unknown, now have one: $`\langle(+\infty,+\infty);(\infty,\frac\pi6,0)\rangle`$ is the corner at $`30^\circ`$. An infinity can also store a *quantity*, a hyperreal that allows some cases of $`\infty-\infty`$ to be computed. It plays no part in the results below, and we leave it out.

**Definition 10.4.** The set $`\mathbb{M}`$ of the *Marta complex numbers* consists of the ordinary objects, the zeros and the absolute infinities. The *value* of an ordinary object is $`a+ci\in{}^{*}\mathbb{C}`$, that of a zero is $`0`$, and that of an absolute infinity is $`(a,c)`$ with its direction. We write $`Z=Z'`$ if all the stored data are equal, and $`Z\simeq Z'`$ if the values are equal.

For $`z\in{}^{*}\mathbb{C}`$, $`z\neq0`$, we also write $`z`$ for the object of value $`z`$ with $`v=0`$, and the number $`0`$ is the common zero. So $`{}^{*}\mathbb{C}`$, and with it $`\mathbb{C}`$, is contained in $`\mathbb{M}`$, and every point of $`\overline{\mathbb{C}}`$ is the rectangular form of some element of $`\mathbb{M}`$. The number $`1`$ and the object $`1`$ with one complete turn are different and have the same value.

**Remark 10.5** (the mean of the two forms)**.** This work first defined a complex number as the mean of its two forms. For an ordinary object,

```math
\tfrac12\bigl[(a+ci)+r(\cos\Theta+i\sin\Theta)\bigr]=a+ci ,
```

so the mean is the value. It does not see the turns, and it has no meaning for an absolute infinity. For this reason the two forms are stored, and not their mean.

#### Undetermined results.

A computation may leave a coordinate or an angle undetermined. Its result is then not one element of $`\mathbb{M}`$, but a nonempty set of elements, the possible *outcomes*. The next operation is applied to each outcome, and if the same undetermined datum is used twice, the choice is the same. An undetermined zero $`0_u`$ stands for the set of the directed zeros with the possible angles $`u`$. We say that a result is equal to $`x`$ if $`x`$ is its only outcome, and that it is a zero if all its outcomes are zeros. Equality of two results means equality of the sets of outcomes.

## 10.2. The three pieces and the operation

- *Level $`0`$.* The value of $`x+y`$ is the sum of the values, made on each axis separately, and $`\infty-\infty`$ is undetermined; this last case is not used below. If the values of two ordinary objects cancel, the sum is the common zero. The common zero is neutral, and the directed and undetermined zeros leave every ordinary object and every absolute infinity unchanged. Moreover $`0_\Theta+0_\Theta=0_\Theta`$, and $`0_\Theta+0_\Psi`$ with $`\Theta\ne\Psi`$ is an undetermined zero, whose angle can be any hyperreal. The sum of positive hyperreals with $`\Theta=0`$ has $`\Theta=0`$. The turns of the other sums of ordinary objects are discussed in Section 10.4, and those of a sum with an absolute infinity, in the one case that we need, after Definition 10.18.

- *Exponential.* It reads the rectangular form: $`b^{a+ci}`$ has radius $`b^a`$ and complete angle $`\lambda c`$, in whole form. If the radius is $`0`$, the result is the directed zero $`0_{\lambda c}`$. If the radius is $`\infty`$, the coordinates are $`\infty\cdot\cos(\lambda c)`$ and $`\infty\cdot\sin(\lambda c)`$, where a factor $`0`$ gives $`0`$. If $`c=\pm\infty`$, the angle is undetermined and can be any hyperreal.

- *Logarithm.* It reads the polar form: $`\log_bZ=\log_br+i\,\Theta/\lambda`$, with $`\log_b0=-\infty`$ and $`\log_b\infty=+\infty`$ if $`b>1`$, and with the signs exchanged if $`0<b<1`$. An index $`m\in{}^{*}\mathbb{Z}`$ replaces $`\Theta`$ by $`\Theta+2\pi m`$. The result has $`v=0`$ and, if it is an absolute infinity, the direction of its half-axis. The common zero and the undetermined zeros have a logarithm with undetermined imaginary part, $`\mp\infty+(u/\lambda)i`$.

The logarithm now uses the complete angle, and the zeros and the corners, which had no logarithm in $`\overline{\mathbb{C}}`$, have one. We write $`\mathrm{P}_k`$ and $`\mathrm{L}_k`$ for the iterates, $`\mathrm{L}_{k\,|\,m_1,\ldots,m_k}`$ for the iterated logarithm with the index $`m_j`$ in the $`j`$-th application, and $`\mathrm{P}_{k\,|\,m}`$ for the iterated exponential that adds $`m`$ turns to the last result.

**Definition 10.6.** On $`\mathbb{M}`$, the operation $`\mathbin{\mathrm{M}(b,n)}`$ is given by the three lines of Definition 9.2, with the three pieces above.

In particular $`x\mathbin{\mathrm{M}(b,-k)}y=\mathrm{L}_k\bigl(\mathrm{P}_k(x)+\mathrm{P}_k(y)\bigr)`$ for $`k\ge1`$. For real operands for which the real operation exists, all the steps stay in the real numbers, and the value is the real one.

**Proposition 10.7** (inversion with turns)**.** Let $`w`$ be an ordinary object.

- \(a\) $`E(\log_bw)\simeq w`$ for every index of the logarithm. With index $`0`$, $`E(\log_bw)=w`$ if and only if $`w`$ is in whole form.

- \(b\) If $`w`$ is in whole form and $`z=\mathrm{L}_{k\,|\,m_1,\ldots,m_k}(w)`$ is reached through ordinary objects only, then $`\mathrm{P}_{k\,|\,-m_1}(z)=w`$, turns included.

*Proof.* (a) The logarithm has the value $`\log_br+i(\Theta+2\pi m)/\lambda`$, and $`E`$ gives it the radius $`r`$ and the complete angle $`\Theta+2\pi m`$, in whole form. This has the value of $`w`$. For $`m=0`$, by Proposition 10.2, it is $`w`$ if and only if $`w`$ is in whole form. (b) By (a), the first $`k-1`$ exponentials give back the values of the successive logarithms, and the exponential reads only values. The last one gives the radius of $`w`$ and the complete angle $`\Theta+2\pi m_1`$, and the index $`-m_1`$ takes the added turns away. $`\square`$

Proposition 10.2 and both parts of Proposition 10.7 have been checked in Lean 4 for real data, with the exponential and the logarithm of the ordinary objects defined as above. The first claim of Proposition 10.2 and both parts of Proposition 10.7, with hyperinteger indices, have been checked for hyperreal data too. The end of the section says what else has been checked.

## 10.3. Turns at the levels 1 and 2

**Proposition 10.8.** For ordinary $`x`$ and $`y`$, and with index $`0`$ in the logarithms, $`x\mathbin{\mathrm{M}(b,1)}y`$ is the object with radius $`r_1r_2`$ and complete angle $`\Theta_1+\Theta_2`$, in whole form.

*Proof.* The sum of the logarithms has the value $`\log_b(r_1r_2)+i(\Theta_1+\Theta_2)/\lambda`$, and the exponential reads only this value. $`\square`$

So level $`1`$ is the multiplication that adds the turns. For example, $`(-1)\mathbin{\mathrm{M}(b,1)}(-1)`$ has the complete angle $`2\pi`$: it is $`1`$ with one turn, and not the object $`1`$. By the proposition, $`x\mathbin{\mathrm{M}(b,1)}1=x`$ holds for $`x`$ in whole form only. There is also a product that adds $`\varphi`$ and $`v`$ separately, and carries a turn when the sum of the $`\varphi`$ leaves $`(-\pi,\pi]`$. It makes all the ordinary objects an abelian group with neutral element $`1`$ and gives the same values, but it does not come from the recurrence.

In Section 9.6 we saw that level $`2`$ with the principal logarithm is not associative and does not distribute over the multiplication. With the turns stored, both laws come back.

**Theorem 10.9.** Let $`\mathcal L`$ be the set of the ordinary objects in whole form, and let $`\Lambda(Z)=\log_br+i\,\Theta/\lambda`$. With $`\mathbin{\mathrm{M}(b,1)}`$ as addition and $`\mathbin{\mathrm{M}(b,2)}`$ as multiplication, $`\mathcal L`$ is a field, and $`\Lambda`$ is an isomorphism onto $`{}^{*}\mathbb{C}`$. The objects with real $`r`$ and $`\Theta`$ form a subfield isomorphic to $`\mathbb{C}`$.

*Proof.* By Proposition 10.2, $`\Lambda`$ is a bijection from $`\mathcal L`$ onto $`{}^{*}\mathbb{C}`$. By Proposition 10.8, $`\Lambda(x\mathbin{\mathrm{M}(b,1)}y)=\Lambda(x)+\Lambda(y)`$. Now $`x\mathbin{\mathrm{M}(b,2)}y=E(X\mathbin{\mathrm{M}(b,1)}Y)`$, where $`X`$ and $`Y`$ are the logarithms of $`x`$ and $`y`$, with values $`\Lambda(x)`$ and $`\Lambda(y)`$. If neither is $`0`$, the value of $`X\mathbin{\mathrm{M}(b,1)}Y`$ is $`\Lambda(x)\Lambda(y)`$. If one of them is $`0`$, or both are, the logarithm of a zero is an absolute infinity, the sum of the logarithms has the same infinite real part, and $`X\mathbin{\mathrm{M}(b,1)}Y`$ is a zero, perhaps directed or undetermined, again with the value $`\Lambda(x)\Lambda(y)=0`$. The exponential reads only the value, so it is $`1`$ for every zero. In both cases $`E`$ gives the object in whole form with $`\Lambda(x\mathbin{\mathrm{M}(b,2)}y)=\Lambda(x)\Lambda(y)`$. $`\square`$

The zero of this field is $`1`$ and its unit is $`b`$, the neutral elements of the levels $`1`$ and $`2`$. For the counterexample of Section 9.6, with $`b=2`$, $`(-1)\mathbin{\mathrm{M}(2,2)}4`$ is now $`1`$ with one turn, and its operation with $`\sqrt2`$ gives $`-1`$, as it should. Level $`3`$ applies a second logarithm to $`\Lambda(x)`$, which has no turns stored, and it depends again on a choice of branch.

**Proposition 10.10** (which levels see the turns)**.** Let $`x\simeq x'`$ and $`y\simeq y'`$ be ordinary objects. Then $`x\mathbin{\mathrm{M}(b,n)}y\simeq x'\mathbin{\mathrm{M}(b,n)}y'`$ for $`n=0`$ and $`n=1`$, and $`x\mathbin{\mathrm{M}(b,n)}y=x'\mathbin{\mathrm{M}(b,n)}y'`$ for $`n\le-1`$, as sets of outcomes. For $`n=2`$ the values can be different.

*Proof.* For $`n=0`$ this is the rule for the value of a sum. For $`n=1`$ the value is $`r_1r_2e^{i(\Theta_1+\Theta_2)}`$, which depends on $`\Theta_1`$ and $`\Theta_2`$ only modulo $`2\pi`$. For $`n\le-1`$ the first step is the exponential, and $`E(x)=E(x')`$, because $`E`$ reads only the value. For $`n=2`$, let $`b=e`$, let $`x=-1`$ and let $`x'`$ be $`-1`$ with one more turn, and let $`y=e^{1/2}`$. The logarithms of $`x`$ and $`x'`$ are $`\pi i`$ and $`3\pi i`$, that of $`y`$ is $`\frac12`$, and the values at level $`2`$ are $`e^{\pi i/2}=i`$ and $`e^{3\pi i/2}=-i`$. $`\square`$

## 10.4. Turns at level 0

Multiplication adds the turns. What does addition do with them? The value of the sum is given, and the question is only which complete angle to store. It has no perfect answer.

**Theorem 10.11.** Let $`D`$ be the set of the $`(r_1,\Theta_1,r_2,\Theta_2)`$, with real entries and $`r_1,r_2>0`$, for which $`s=r_1e^{i\Theta_1}+r_2e^{i\Theta_2}`$ is not $`0`$. There is no continuous function $`\Theta\colon D\to\mathbb{R}`$ such that $`\Theta(r_1,\Theta_1,r_2,\Theta_2)`$ is an argument of $`s`$.

*Proof.* For small $`\eta>0`$ consider the closed path $`r_1=1`$, $`\Theta_1=0`$, $`r_2=1+\eta\cos t`$, $`\Theta_2=\pi+\eta\sin t`$, $`0\le t\le2\pi`$. Along it

```math
s=1-(1+\eta\cos t)\,e^{i\eta\sin t}=-\eta\,e^{it}+O(\eta^2) ,
```

uniformly in $`t`$. So the path stays in $`D`$, and $`s`$ goes once around $`0`$. A continuous argument of $`s`$ increases by $`2\pi`$ along the path. But $`\Theta`$ would return to its initial value. $`\square`$

**Theorem 10.12.** There is no ring that contains $`1`$, $`-1`$ and an element $`\omega\neq1`$, in which $`1`$ is the unit of the product, $`1+(-1)=0`$, and $`(-1)(-1)=\omega`$.

*Proof.* In a ring, $`0=\bigl(1+(-1)\bigr)(-1)=(-1)+\omega`$. So $`\omega`$ is the opposite of $`-1`$, which is $`1`$. $`\square`$

By Proposition 10.8, these are the relations of level $`1`$ in whole form, with $`\omega`$ the number $`1`$ with one turn. So the product that adds the turns is not the product of a ring in which $`1+(-1)=0`$.

Different rules for the turns at level $`0`$ are therefore possible, and each one gives its own family $`\mathbin{\mathrm{M}(b,n)}`$. We call them *junctions*. The one that we take as principal keeps all the candidates. For ordinary $`Z_1,\ldots,Z_N`$ whose sum has the value $`z\neq0`$, let $`\Theta_{\min}`$ and $`\Theta_{\max}`$ be the smallest and the largest of the complete angles $`\Theta_j`$. The possible complete angles of the sum are the elements of

```math
S=\bigl\{\Theta : \Theta\text{ is an argument of }z,\ \ \Theta_{\min}-\pi<\Theta<\Theta_{\max}+\pi\bigr\} .
```

**Proposition 10.13.** The set $`S`$ does not depend on the order or on the grouping of the terms, if the $`\Theta_{\min}`$ and $`\Theta_{\max}`$ of the original terms are carried along, also when a partial sum is $`0`$. It is never empty. If $`\Theta_{\max}-\Theta_{\min}<\pi`$, it has exactly one element, and this element is in $`[\Theta_{\min},\Theta_{\max}]`$.

*Proof.* The sum, the minimum and the maximum do not depend on the order or the grouping. The interval in the definition of $`S`$ has length at least $`2\pi`$. If the length is greater, the interval contains an argument of $`z`$. If it is $`2\pi`$, all the $`\Theta_j`$ are equal to a number $`\Theta`$, and $`\Theta`$ is an argument of $`z`$. In the last claim, $`z`$ is in the convex cone of the directions between $`\Theta_{\min}`$ and $`\Theta_{\max}`$, so it has an argument $`\Theta`$ in $`[\Theta_{\min},\Theta_{\max}]`$. Then $`\Theta+2\pi\ge\Theta_{\min}+2\pi>\Theta_{\max}+\pi`$, and in the same way $`\Theta-2\pi<\Theta_{\min}-\pi`$. $`\square`$

So $`1+i`$ has the angle $`45^\circ`$, while $`1`$ and the object of radius $`1`$ and complete angle $`270^\circ`$ have a sum with the angle $`-45^\circ`$ or $`315^\circ`$. Positive numbers with $`\Theta=0`$ have a sum with $`\Theta=0`$. At a negative level the turns of the operands are forgotten in the first exponential, and those of the sum are read by the first logarithm.

## 10.5. The negative levels

As zero now has a logarithm, the operation has a value for all real operands.

**Proposition 10.14.** For every base, every $`k\ge1`$ and all real $`x`$ and $`y`$, $`x\mathbin{\mathrm{M}(b,-k)}y`$ has at least one outcome in $`\mathbb{M}`$; its imaginary part may be undetermined. It is that of Theorem 9.11 unless $`0<b<1`$ and $`s=\mathrm{P}_k(x)+\mathrm{P}_k(y)`$ is one of the numbers $`I_j`$ with $`1\le j\le k-1`$. In this case it is

```math
\begin{cases}
    +\infty+(u/\lambda)i,\ \text{with $u$ undetermined,} & \text{if }k=j+1,\\
    -\infty & \text{if }k=j+2,\\
    -\infty+(\pi/\lambda)i & \text{if }k\ge j+3.
  \end{cases}
```

*Proof.* If all the logarithms are taken of ordinary objects, the value is that of Theorem 9.11. If not, that theorem says that $`s=I_j`$ with $`1\le j\le k-1`$. For $`b>1`$ this does not happen, because $`s>I_{k-1}`$. For $`0<b<1`$ the $`j`$-th logarithm is the common zero, and the next one is $`+\infty+(u/\lambda)i`$. This is an infinity with direction $`0`$, and its logarithm is $`-\infty`$. The logarithm of $`-\infty`$, whose direction is $`\pi`$, is $`-\infty+(\pi/\lambda)i`$. The logarithm of this last object, which has the same direction, is the same. $`\square`$

For example, $`0\mathbin{\mathrm{M}(\frac12,-2)}0=+\infty+(u/\lambda)i`$, because $`s=\frac12+\frac12=1=I_1`$. This value did not exist on the real numbers or in $`\overline{\mathbb{C}}`$.

#### Exact neutral elements.

An element $`h`$ of $`\mathbb{M}`$ is an *exact neutral element* at level $`n`$ if $`x\mathbin{\mathrm{M}(b,n)}h=x`$ for every real $`x`$.

**Lemma 10.15.** Let $`k\ge1`$ and $`h\in\mathbb{M}`$. Then $`h`$ is an exact neutral element at level $`-k`$ if and only if $`\mathrm{P}_k(h)`$ is a zero.

*Proof.* If $`\mathrm{P}_k(h)`$ is a zero, then $`\mathrm{P}_k(x)+\mathrm{P}_k(h)=\mathrm{P}_k(x)`$, and $`k`$ logarithms of hyperreal numbers return $`x`$. Conversely, let $`x`$ be real, let $`x\mathbin{\mathrm{M}(b,-k)}h=x`$, and let $`S=\mathrm{P}_k(x)+\mathrm{P}_k(h)`$, for one choice of the possible values. The logarithm of a zero or of an absolute infinity is an absolute infinity. As $`x`$ is not one, $`S`$ and its first $`k-1`$ logarithms are ordinary objects. By Proposition 10.7(a), and because $`E`$ reads only the value, $`S\simeq\mathrm{P}_k(x)`$. If $`\mathrm{P}_k(h)`$ had a coordinate $`\pm\infty`$, so would $`S`$. So $`\mathrm{P}_k(h)`$ has a value in the field $`{}^{*}\mathbb{C}`$, and this value is $`0`$. $`\square`$

**Theorem 10.16.** The exact neutral elements at the negative levels of $`\mathbb{M}`$ are the objects whose rectangular form $`a+ci`$ is in Table 8, with “$`c`$ finite” read as $`c\in{}^{*}\mathbb{R}`$ and $`[-\infty,+\infty]`$ read as $`{}^{*}\mathbb{R}\cup\{\pm\infty\}`$. At level $`-3`$, for $`0<b<1`$, the condition is $`\lambda c=(2m+1)\pi`$ with $`m\in{}^{*}\mathbb{Z}`$. In particular there is none below level $`-2`$ if $`b>1`$, and none below level $`-3`$ if $`0<b<1`$.

*Proof.* Let $`N_k`$ be the set of the $`h`$ for which $`\mathrm{P}_k(h)`$ is a zero. Again $`h\in N_{k+1}`$ if and only if $`E(h)\in N_k`$. The two facts used in the proof of Theorem 9.5 remain true. *(i)* $`E(h)`$ is a zero if and only if its radius is $`0`$, that is, if the real part of $`h`$ is $`-\infty`$ for $`b>1`$ or $`+\infty`$ for $`0<b<1`$, since $`b^a>0`$ for $`a\in{}^{*}\mathbb{R}`$. *(ii)* If $`E(h)`$ has a determined real part that is $`\pm\infty`$, then its radius is $`\infty`$, $`c\in{}^{*}\mathbb{R}`$, and the sign is that of $`\cos(\lambda c)`$. The imaginary part is $`\infty\cdot\sin(\lambda c)`$, which is $`0`$ or $`\pm\infty`$, and never another hyperreal, because the product of $`\infty`$ by a hyperreal that is not $`0`$, infinitesimal or not, is $`\pm\infty`$. If $`c=\pm\infty`$ and the radius is $`\infty`$, every direction is possible, and the outcomes are not all of one kind, so $`h`$ is in no $`N_{k+1}`$. With these facts the two cases of that proof apply word for word, with $`{}^{*}\mathbb{R}`$ in the place of $`\mathbb{R}`$ for the finite coordinates. $`\square`$

So neither the infinitesimals, nor the turns, nor the zeros with direction give a neutral element at the levels where $`\overline{\mathbb{C}}`$ had none. The obstruction is that an exponential with infinite radius cannot have a finite imaginary part other than $`0`$.

#### Infinitesimal neutral elements.

The families of Theorem 9.9 now have elements at infinitesimal distance from the ideal.

**Theorem 10.17.** Let $`k\ge1`$ be a standard integer, let $`w\in{}^{*}\mathbb{C}`$ be infinitesimal and not $`0`$, with $`v=0`$, and let $`m_2,\ldots,m_k\in{}^{*}\mathbb{Z}`$. Then $`Z=\mathrm{L}_{k\,|\,0,m_2,\ldots,m_k}(w)`$ is an ordinary object, and $`x\mathbin{\mathrm{M}(b,-k)}Z\approx x`$ for every real $`x`$, where $`\approx`$ compares the values.

*Proof.* By Proposition 10.7(b), once $`Z`$ is known to be an ordinary object, $`\mathrm{P}_k(Z)=w`$, with the complete angle in $`{}^{*}(-\pi,\pi]`$. That of $`\mathrm{P}_k(x)`$ is $`0`$. The sum has a value infinitely close to $`\mathrm{P}_k(x)>0`$, and by Proposition 10.13 its complete angle is the principal one: if the angle of $`w`$ is $`\pi`$, the sum is a positive number, and $`2\pi`$ is not in $`S`$. So the operation is computed with principal logarithms, as in Theorem 9.9.

Fix a real $`x`$ and a real $`\eta>0`$. Theorem 9.9 holds for any angles of $`w`$ and any indices, which may depend on $`w`$. So there is a real $`\delta>0`$ such that, for all complex $`w`$ with $`0<|w|<\delta`$ and all integers $`m_j`$, all the logarithms in $`\mathrm{L}_{k\,|\,m_1,\ldots,m_k}(w)`$ are taken of nonzero numbers, the result is not $`0`$, and, with principal logarithms, $`|x\mathbin{\mathrm{M}(b,-k)}Z-x|<\eta`$. If not, there would be a sequence $`w\to0`$, with suitable indices, against that theorem; the result is not $`0`$ for small $`w`$, since $`\mathrm{P}_k(0)=I_k\neq0`$. By transfer, the statement holds for the given $`w`$ and $`m_j`$. As $`\eta`$ is arbitrary, $`x\mathbin{\mathrm{M}(b,-k)}Z\approx x`$. $`\square`$

So $`Z`$ is an element of the set, and not a limit. For $`b>1`$ and $`k=3`$, a hyperreal $`w>0`$ and indices $`0`$, the object $`Z`$ has an infinite real part and an imaginary part infinitely close to $`0`$ but not equal to $`0`$; this is what separates it from $`+\infty`$, which is absorbing. But $`x\mathbin{\mathrm{M}(b,-k)}Z`$ is not equal to $`x`$, only infinitely close to it. If the first logarithm is taken with an index $`m_1\neq0`$, then $`\mathrm{P}_k(Z)`$ stores these turns, and the sum with $`\mathrm{P}_k(x)`$ may have additional possible angles. The principal choice still gives the stated approximation. The additional angles need not appear: for $`w=-\varepsilon`$, with $`\varepsilon>0`$ infinitesimal, and $`m_1=-1`$, the complete angle of $`\mathrm{P}_k(Z)`$ is $`-\pi`$, and $`0`$ is the only element of $`S`$.

#### Opposites.

For real $`x`$, let $`V=\mathrm{L}_k(-\mathrm{P}_k(x))`$ be the number of Proposition 9.10. Now $`x\mathbin{\mathrm{M}(b,-k)}V=\mathrm{L}_k(0)`$ has at least one outcome. The successive logarithms of the common zero are

```math
\begin{aligned}
    &-\infty+(u/\lambda)i,\quad +\infty+(\pi/\lambda)i,\quad +\infty,\ \ldots &&\text{if }b>1,\\
    &+\infty+(u/\lambda)i,\quad -\infty,\quad -\infty+(\pi/\lambda)i,\ \ldots &&\text{if }0<b<1,
  \end{aligned}
```

where the last one written is repeated from there on. By Theorem 10.16, the operation between a real number and its opposite gives an exact neutral element at each level that has one, and at no other. In particular, level $`-1`$ behaves as the levels $`n\ge0`$ do: a number and its opposite give a neutral element.

## 10.6. A neutral element at every level: the layered numbers

The ladder of neutral elements breaks where a logarithm cannot be undone. For $`b>1`$ and $`h=+\infty+(\pi/\lambda)i`$, we have $`\log_bh=+\infty`$, because the direction of $`h`$ is $`0`$, and $`E(+\infty)=+\infty\neq h`$. The imaginary part $`\pi/\lambda`$ has been lost. The remedy is to store it.

**Definition 10.18.** Fix the base $`b`$. The set $`\mathbb{M}^{*}`$ consists of the elements of $`\mathbb{M}`$ with one further datum, the *origin*, which is empty or is another element of $`\mathbb{M}^{*}`$. The *layer* of an element is $`0`$ if its origin is empty, and otherwise it is $`1`$ plus the layer of its origin. It is always finite. The value and the two forms do not depend on the origin, and $`=`$ compares the origins too. A zero added to an object that is not a zero leaves it unchanged, origin included. All the other sums have an empty origin.

- \(i\) The *exponential* of an object with nonempty origin $`\omega`$ is $`\omega`$. If the origin is empty, it is the exponential of $`\mathbb{M}`$.

- \(ii\) The *layered logarithm* $`\mathrm{L}^{*}_1(w)`$ is $`\log_bw`$, with empty origin, if $`E(\log_bw)=w`$. Otherwise it has the forms of $`\log_bw`$ and the origin $`w`$. If $`\log_bw`$ has several outcomes, this is done for each of them, and all are kept.

We write $`\mathrm{P}_k`$ and $`\mathrm{L}^{*}_k`$ for the iterates of these two functions. For $`k\ge1`$ there are two operations on $`\mathbb{M}^{*}`$: $`x\mathbin{\mathrm{M}(b,-k)}y=\mathrm{L}_k\bigl(\mathrm{P}_k(x)+\mathrm{P}_k(y)\bigr)`$, with the logarithm of $`\mathbb{M}`$, and $`x\mathbin{\mathrm{M}^{*}(b,-k)}y=\mathrm{L}^{*}_k\bigl(\mathrm{P}_k(x)+\mathrm{P}_k(y)\bigr)`$, with the layered one.

For example, every outcome of $`\mathrm{L}^{*}_1(0)`$, where $`0`$ is the common zero, stores the origin $`0`$, because the exponential of $`\mp\infty+(u/\lambda)i`$ is a directed zero and not the common one.

#### The sum of a real number and an axial infinity.

We have not said which angle and turns are stored in the sum of an ordinary object and an absolute infinity. Only one case is needed here. Let $`A=\log_b0_0`$, with empty origin, where $`0_0`$ is the directed zero with $`\Theta=0`$. So $`A`$ is $`-\infty`$ if $`b>1`$ and $`+\infty`$ if $`0<b<1`$, in whole form and with complete angle $`\pi`$ or $`0`$. For each real $`t\neq0`$, with $`v=0`$ and empty origin, so that its complete angle is $`0`$ if $`t>0`$ and $`\pi`$ if $`t<0`$, we put

```math
t+A=A+t=A ,
```

as an equality of objects: the sum keeps the complete angle, the whole form and the empty origin of $`A`$. The absorption $`\infty+x=\infty`$ on the axis gives only the coordinates of the sum, and does not decide the stored angle; for instance, $`\langle(-\infty,0);(\infty,\pi,0)\rangle`$ and $`\langle(-\infty,0);(\infty,0,\frac12)\rangle`$ have the same coordinates and the same complete angle and are different. The convention agrees with the rule of the set $`S`$, if that rule is extended to this sum and the result is taken in whole form. For $`b>1`$ the interval is $`(-\pi,2\pi)`$ if $`t>0`$ and $`(0,2\pi)`$ if $`t<0`$, and the only candidate is $`\pi`$. For $`0<b<1`$ it is $`(-\pi,\pi)`$ if $`t>0`$ and $`(-\pi,2\pi)`$ if $`t<0`$, and the only candidate is $`0`$.

**Proposition 10.19.** For every $`w\in\mathbb{M}^{*}`$ and $`k\ge1`$, $`\mathrm{P}_k(\mathrm{L}^{*}_k(w))=w`$. If $`w`$ is an ordinary object in whole form with empty origin, then $`\mathrm{L}^{*}_1(w)=\log_bw`$. In particular, $`\mathbin{\mathrm{M}^{*}(b,-k)}`$ and $`\mathbin{\mathrm{M}(b,-k)}`$ have the same value for real operands for which the real operation exists.

*Proof.* For $`k=1`$ the first claim is the definition, in each of the two cases, and it is applied $`k`$ times. The second claim is Proposition 10.7(a). The logarithms of the real operation are taken of positive numbers with $`\Theta=0`$. $`\square`$

**Definition 10.20.** Let $`I^{*}_0=0_0`$, the directed zero with $`\Theta=0`$, with empty origin. For $`k\ge1`$, the *layered neutral elements* are $`I^{*}_{-k}=\mathrm{L}^{*}_k(I^{*}_0)`$.

This continues the formula $`I(b,n)=\mathrm{L}_{b,-n}(0)`$ of the levels $`n\ge0`$ to the negative levels, with the directed zero $`0_0`$ in the place of $`0`$. The element $`I^{*}_0`$ only starts the sequence, and we do not call it a neutral element. The neutral element of addition on the reals is the common zero: $`0+0_0=0_0`$, which is not equal to $`0`$, although $`x+0_0=x`$ for every real $`x\neq0`$. If the sequence started from the common zero, it would be another one.

**Theorem 10.21.** Let $`k\ge1`$.

- \(a\) If $`o`$ is any zero, then $`x\mathbin{\mathrm{M}(b,-k)}\mathrm{L}^{*}_k(o)=x`$ and $`x\mathbin{\mathrm{M}^{*}(b,-k)}\mathrm{L}^{*}_k(o)=x`$ for every real $`x`$. In particular, $`I^{*}_{-k}`$ is an exact neutral element for the reals at level $`-k`$.

- \(b\) $`E(I^{*}_{-k})=I^{*}_{-k+1}`$, and $`I^{*}_{-k}\mathbin{\mathrm{M}^{*}(b,-k)}I^{*}_{-k}=I^{*}_{-k}`$.

- \(c\) The values of $`I^{*}_{-1},I^{*}_{-2},I^{*}_{-3},\ldots`$ are

```math
\begin{aligned}
          &-\infty,\ \ +\infty+\tfrac{\pi}{\lambda}i,\ \ +\infty,\ \ +\infty,\ \ldots &&\text{if }b>1,\\
          &+\infty,\ \ -\infty,\ \ -\infty+\tfrac{\pi}{\lambda}i,\ \ -\infty+\tfrac{\pi}{\lambda}i,\ \ldots &&\text{if }0<b<1.
        \end{aligned}
```

The layer of $`I^{*}_{-k}`$ is $`\max(0,k-2)`$ if $`b>1`$ and $`\max(0,k-3)`$ if $`0<b<1`$. The elements $`I^{*}_{-k}`$ are all different.

*Proof.* (a) By Proposition 10.19, $`\mathrm{P}_k(\mathrm{L}^{*}_k(o))=o`$. So the sum is $`\mathrm{P}_k(x)+o=\mathrm{P}_k(x)`$, and the $`k`$ logarithms return $`x`$, with $`\mathrm{L}_k`$ and with $`\mathrm{L}^{*}_k`$. (b) The first claim is $`E(\mathrm{L}^{*}_1(w))=w`$ for $`w=I^{*}_{-k+1}`$. For the second, the sum is $`0_0+0_0=0_0`$, and $`\mathrm{L}^{*}_k`$ takes it to $`I^{*}_{-k}`$.

\(c\) Let $`b>1`$. Then $`\log_b0_0=-\infty`$ and $`E(-\infty)=0_0`$, so the origin is empty. Next, $`-\infty`$ has direction $`\pi`$, $`\log_b(-\infty)=+\infty+(\pi/\lambda)i=h`$, and $`E(h)`$ has infinite radius and complete angle $`\pi`$, that is, $`E(h)=-\infty`$. The origin is again empty. The direction of $`h`$ is $`0`$, so $`\log_bh=+\infty`$ and $`E(+\infty)=+\infty\neq h`$. So $`I^{*}_{-3}`$ has the origin $`h`$ and layer $`1`$. From there on, $`I^{*}_{-k}`$ has the value $`+\infty`$ and a nonempty origin, while $`E(\log_bI^{*}_{-k})=E(+\infty)`$ has an empty one. So the next logarithm has the origin $`I^{*}_{-k}`$, and the layer grows by $`1`$. Let $`0<b<1`$. Then $`\log_b0_0=+\infty`$, $`\log_b(+\infty)=-\infty`$ and $`\log_b(-\infty)=-\infty+(\pi/\lambda)i=h`$. The exponentials are $`E(+\infty)=0_0`$, $`E(-\infty)=+\infty`$ and $`E(h)=-\infty`$, so the three origins are empty. The logarithm of $`h`$, of direction $`\pi`$, has again the value of $`h`$, and $`E(\log_bh)=-\infty\neq h`$. From there on the origins are nonempty, as before. The elements of layer $`0`$ have different values, and the others have different layers. $`\square`$

So the answer is a set with one more datum. For $`b>1`$ the element $`I^{*}_{-3}`$ has the value $`+\infty`$, and yet it is neutral, while the element $`+\infty`$ with empty origin is absorbing. The origin keeps the information that separates them.

**Theorem 10.22.** Let $`k\ge1`$ and $`x,y,z\in\mathbb{M}^{*}`$, and put $`X=\mathrm{P}_k(x)`$, $`Y=\mathrm{P}_k(y)`$, $`Z=\mathrm{P}_k(z)`$. If $`(X+Y)+Z=X+(Y+Z)`$, then

```math
\bigl(x\mathbin{\mathrm{M}^{*}(b,-k)}y\bigr)\mathbin{\mathrm{M}^{*}(b,-k)}z=x\mathbin{\mathrm{M}^{*}(b,-k)}\bigl(y\mathbin{\mathrm{M}^{*}(b,-k)}z\bigr) .
```

Moreover, if $`x`$ is real and $`V=\mathrm{L}_k(-\mathrm{P}_k(x))`$, then every outcome of $`x\mathbin{\mathrm{M}^{*}(b,-k)}V=\mathrm{L}^{*}_k(0)`$ is an exact neutral element for the reals at level $`-k`$, for every $`k`$.

*Proof.* By Proposition 10.19, $`\mathrm{P}_k(x\mathbin{\mathrm{M}^{*}(b,-k)}y)=X+Y`$. So the left-hand side is $`\mathrm{L}^{*}_k\bigl((X+Y)+Z\bigr)`$, and the right-hand side is $`\mathrm{L}^{*}_k\bigl(X+(Y+Z)\bigr)`$. For the second claim, $`\mathrm{P}_k(V)`$ has the value $`-\mathrm{P}_k(x)`$ by Proposition 9.10, the sum is the common zero, and Theorem 10.21(a) applies. $`\square`$

The hypothesis is needed. Let $`X=1`$, $`Y=-1`$ and let $`Z`$ be $`1`$ with one turn. Then $`(X+Y)+Z=0+Z=Z`$, but $`X+(Y+Z)=X+0=X\neq Z`$. In the second claim, the outcomes of $`\mathrm{L}^{*}_k(0)`$ are neutral, but they are not the element $`I^{*}_{-k}=\mathrm{L}^{*}_k(0_0)`$ chosen in Definition 10.20.

At the levels $`n\ge0`$ the neutral element of each level is the absorbing element of the extended operation of the next one (Theorem 5.11). The layered neutral elements continue this rule downwards.

**Corollary 10.23.** Let $`k\ge1`$. Then $`x\mathbin{\mathrm{M}^{*}(b,-k)}I^{*}_{-k-1}=I^{*}_{-k-1}`$ for every real $`x`$. So the neutral element $`I^{*}_{-k-1}`$ of level $`-k-1`$ is absorbing for the reals at level $`-k`$.

*Proof.* Put $`A=I^{*}_{-1}`$, which is the object $`A`$ of the convention above. By Theorem 10.21(b), $`\mathrm{P}_k(I^{*}_{-k-1})=A`$. Since $`\mathrm{P}_k(x)`$ is a positive real number, with $`\Theta=0`$ and $`v=0`$, the convention gives $`\mathrm{P}_k(x)+A=A`$. Applying $`\mathrm{L}^{*}_k`$ gives $`\mathrm{L}^{*}_k(A)=I^{*}_{-k-1}`$. $`\square`$

For positive $`t`$ the convention is also necessary: by Proposition 10.19, applying $`\mathrm{P}_k`$ to both sides, $`x\mathbin{\mathrm{M}^{*}(b,-k)}I^{*}_{-k-1}=I^{*}_{-k-1}`$ if and only if $`\mathrm{P}_k(x)+A=A`$, and for $`k=1`$ the numbers $`\mathrm{P}_1(x)`$ are all the positive reals; the equality $`A+t=A`$ is the same condition for the operands in the other order. The corollary joins the levels $`-k-1`$ and $`-k`$ with $`k\ge1`$, and Theorem 5.11 joins the levels $`n`$ and $`n+1`$ with $`n\ge0`$. The convention itself gives the step from level $`-1`$ to level $`0`$: with $`A=I^{*}_{-1}`$,

```math
x+I^{*}_{-1}=I^{*}_{-1}+x=I^{*}_{-1}\qquad\text{for every real }x .
```

For $`x\neq0`$ this is the convention, and for $`x=0`$ it holds because the common zero is neutral. So $`I^{*}_{-1}`$ is absorbing for the reals at level $`0`$, as Remark 5.14 asked. At every integer level the neutral element of the level below is then absorbing for the reals of the domain of Section 5.5: it is $`I_{n-1}`$ at the levels $`n\ge1`$, for the extended operation, and $`I^{*}_{n-1}`$ at the levels $`n\le0`$. At level $`1`$ the absorbing element is the common zero, and not $`I^{*}_0=0_0`$.

With the logarithm of $`\mathbb{M}`$ the proof of Theorem 10.22 is not available, because $`\mathrm{P}_k(\mathrm{L}_k(w))`$ can be different from $`w`$. Table 10 sums up the three kinds of neutral elements.

| Kind          | Set              | Levels                       | Relation                                  |
|:--------------|:-----------------|:-----------------------------|:------------------------------------------|
| exact         | $`\mathbb{M}`$     | $`-1,-2`$, and $`-3`$ if $`0<b<1`$ | $`x\mathbin{\mathrm{M}(b,-k)}h=x`$          |
| infinitesimal | $`\mathbb{M}`$     | all                          | $`x\mathbin{\mathrm{M}(b,-k)}Z\approx x`$   |
| layered       | $`\mathbb{M}^{*}`$ | all                          | $`x\mathbin{\mathrm{M}(b,-k)}I^{*}_{-k}=x`$ |

Table 10. Neutral elements for the reals at the negative levels.

#### The price.

The layered construction has two costs. First, the exponential depends on the origin as well as the value. For every base, $`I^{*}_{-3}`$ and $`I^{*}_{-4}`$ have the same value, yet their exponentials are the distinct objects $`I^{*}_{-2}`$ and $`I^{*}_{-3}`$ (Theorem 10.21). At level $`-3`$, $`I^{*}_{-3}`$ is neutral for the reals and $`I^{*}_{-4}`$ is absorbing for the reals under $`\mathbin{\mathrm{M}^{*}(b,-3)}`$ (Corollary 10.23).

A finite example shows why the negative-level conclusion of Proposition 10.10 need not extend to arbitrary origins. Take $`b=2`$. Let $`u`$ be the canonical real object $`1`$ with empty origin. Let $`u'`$ have the same rectangular and polar forms as $`u`$ but take the canonical real object $`4`$ as its origin. Definition 10.18 gives $`E(u)=2`$ and $`E(u')=4`$. Both sums are positive real objects with complete angle $`0`$. Thus

```math
u\mathbin{\mathrm{M}^{*}(2,-1)}u=\log_2(2+2)=2,\qquad
  u'\mathbin{\mathrm{M}^{*}(2,-1)}u=\log_2(4+2)=\log_2 6\ne 2 .
```

Here the ordinary and layered logarithms agree on both sums, so the same example works for $`\mathbin{\mathrm{M}(2,-1)}`$ on $`\mathbb{M}^{*}`$.

Second, the layered logarithm undoes the exponential on one side only. We have $`E(\mathrm{L}^{*}_1(w))=w`$ for every $`w`$, but $`\mathrm{L}^{*}_1(E(z))`$ can differ from $`z`$. If $`z`$ is $`1`$ with one turn, then $`E(z)=b`$ and $`\mathrm{L}^{*}_1(b)=1`$, without the turn.

**Remark 10.24** (Provenance)**.** The ingredients are known. The hyperreal numbers are Robinson’s [20]. The ordinary objects with real data in whole form are the points of the Riemann surface of the logarithm; a calculus on that surface, with the product that adds the angles, is in Bashirov and Norozpour [2], and Theorem 10.9 transports the field structure of $`\mathbb{C}`$ to it by the logarithm. Another extension of $`\mathbb{C}`$, made for the identities of complex powers and logarithms, is proposed by Tischhauser [21]. Signed zeros are used in floating-point arithmetic, and a zero with a direction recalls the real oriented blow-up of the origin, which puts the circle of the directions in the place of $`0`$; see Popescu-Pampu [19] for an introduction. The analogy is only about the direction: a point of a circle does not count the turns, which $`0_\Theta`$ does, and it defines no topology on $`\mathbb{M}`$. Infinities with a direction are in the transcomplex numbers [8]. What we did not find in the literature we consulted is the combination of these data in one set for the study of the operator, the layered logarithm, and Theorems 10.16, 10.21 and 10.22.

#### Formalization.

The Lean file contains two models of $`\mathbb{M}`$ and $`\mathbb{M}^{*}`$. In the first the data are real, that is, $`\mathbb{R}`$ is in the place of $`{}^{*}\mathbb{R}`$. In the second they are hyperreal: $`{}^{*}\mathbb{R}`$ is the ultrapower of $`\mathbb{R}`$ over the positive integers, and the set $`\mathbb{M}`$, the three pieces and the operation are the extensions, term by term, of those of the first model. In both, an undetermined result is the set of its outcomes. The sum of an ordinary object and an absolute infinity is taken in whole form, with the angles allowed by the rule of the set $`S`$, which gives the convention used in Corollary 10.23. The file states it for positive $`t`$ only: the case $`t<0`$, and with it the step from level $`-1`$ to level $`0`$, is not yet a theorem there.

With real data, all the theorems, propositions, lemmas and corollaries of this section have been checked, except Theorem 10.17, which needs infinitesimals, and so has the paragraph on opposites. With hyperreal data the following have been checked: the first claim of Proposition 10.2; Proposition 10.7; the isomorphism with $`{}^{*}\mathbb{C}`$ in Theorem 10.9; Theorem 10.16; Theorem 10.17, with the fact that the value $`x\mathbin{\mathrm{M}(b,-k)}Z`$ is unique and different from $`x`$; Proposition 10.19; Theorems 10.21 and 10.22; and Corollary 10.23.

In two points the models are narrower than the definitions above. An absolute infinity with only one infinite coordinate has exactly the direction of the half-axis, also when the other coordinate is an infinite hyperreal; the results named depend on the rectangular form of such an element, and not on this direction. And the sum of two absolute infinities is defined only if no axis has $`\infty-\infty`$, a case that is not used here. In the proof of Theorem 10.11 the file uses the closed path on which $`r_2e^{i\Theta_2}=-1-\frac12e^{it}`$, so that $`s=-\frac12e^{it}`$ exactly, with no error term.

# 11. Conclusion and further work

## 11.1. The question and the answer

The question of 2002 was whether $`\log_b(x+y)`$ can be computed from $`\log_bx`$ and $`\log_by`$ alone. It can, if the base is part of the operation:

```math
\log_b(x+y)=\log_bx\mathbin{\mathrm{M}(b,-1)}\log_by ,\qquad u\mathbin{\mathrm{M}(b,-1)}v=\log_b\bigl(b^u+b^v\bigr) .
```

No single operation does this for two different bases (Theorem 1.1). The same step, repeated upwards and downwards, gives one commutative and associative operation for each integer level (partial, in general, and associative at the negative levels in the sense of Remark 4.14), and one formula contains them all:

```math
x\mathbin{\mathrm{M}(b,n)}y=\mathrm{L}_{-n}\bigl(\mathrm{L}_n(x)+\mathrm{L}_n(y)\bigr) .
```

Four statements describe the family on the real numbers. On an open set of pairs admissible for both bases, the value in one base determines the value in another only at the levels $`0`$, $`1`$ and, for bases on the same side of $`1`$, $`2`$ (Theorem A). A real pair for which the operation exists at four consecutive levels, with the same value, is the pair $`(2,2)`$, and the base is $`\sqrt2`$ (Theorem B). For $`b>1`$ and $`m=\max(x,y)`$, the limit as $`n\to-\infty`$ is $`m`$ if $`b>e^{1/e}`$ and $`\max(m,\beta_b)`$ if $`1<b\le e^{1/e}`$ (Theorem C). For $`0<b<1`$, every negative level admits some real pair exactly when $`b\le1/16`$. A single pair serves at every negative level exactly when $`b\le b^*=c^{1/c}`$, where $`c^{\,c}=2c`$ and $`0<c<1`$, and the pair is then $`(p,p)`$, with $`b^p=p`$ (Theorem D).

The negative levels have no neutral element on the real numbers. We looked for one in larger sets, and the search gave three answers, which we keep under three names. The *exact* neutral element exists down to level $`-2`$ or $`-3`$, in $`\overline{\mathbb{C}}`$ and also in $`\mathbb{M}`$ (Theorems E and 10.16). The *infinitesimal* one exists at every negative level of $`\mathbb{M}`$, but it returns each operand only up to an infinitesimal (Theorem 10.17). The *layered* one exists at every negative level and returns each real operand exactly, at the cost of a logarithm that stores the object from which it was taken (Theorem 10.21).

## 11.2. Open problems on the real numbers

- \(1\) *Two bases.* At the levels $`-1`$ and $`3`$, the values in two different bases together determine the pair of operands, up to its order (Proposition 6.9 and Corollary 6.8). At the levels $`4`$ and $`-2`$ this is false for some bases (Proposition 6.10). For which bases and levels is it true?

- \(2\) *More operands.* Is there a version of Theorem B for $`N\ge3`$ operands that are not supposed equal? How many consecutive levels are needed? For equal operands the answer is Proposition 7.5.

- \(3\) *The base $`1/16`$.* In Proposition 8.14, does the bounded term $`K(b)-\frac2{-\ln\rho_0}\ln\frac1{b-1/16}`$ have a limit, or does it oscillate? Which are the analogues of Theorem 8.12 and Proposition 8.14 for $`N`$ operands and the base $`b_N`$ of Corollary 8.6?

- \(4\) *Levels that are not integers.* This is Bennett’s question [3]. By the general formula, it is enough to define $`\mathrm{P}_t`$ and $`\mathrm{L}_t`$ for real $`t`$. If $`A`$ is an injective solution of Abel’s equation $`A(b^x)=A(x)+1`$, on a set without fixed points of $`x\mapsto b^x`$, one can put $`\mathrm{P}_t(x)=A^{-1}\bigl(A(x)+t\bigr)`$ whenever $`A(x)+t`$ is in the image of $`A`$. But there are infinitely many solutions, and a criterion to choose one is needed; Kneser [14] made a choice for $`b=e`$. For $`0<b<1`$ there is an obstruction: no continuous function $`f\colon\mathbb{R}\to\mathbb{R}`$ satisfies $`f(f(x))=b^x`$. Such an $`f`$ would be injective, hence monotone, and $`f\circ f`$ would be increasing.

## 11.3. Open problems on the Marta complex numbers

- \(5\) *Topology.* We have not defined a topology on $`\mathbb{M}`$. It should agree with that of $`\mathbb{C}`$ on the values, separate the directed zeros of different angles, separate the points $`-\infty+ci`$ with different $`c`$, and include the infinite hyperreals. Theorem 10.11 excludes a continuous choice of one angle for the sum, with the usual topology of the real coordinates. It does not by itself exclude every topology, or a notion of continuity for operations with several outcomes.

- \(6\) *Junctions.* We used one rule for the turns of a sum. It carries the extreme angles of the original terms along. Which other rules, with or without such data, are associative, and what can be computed when two rules are mixed? Which rule should be used for all the sums with an absolute infinity?

- \(7\) *High levels.* With the turns stored, the levels $`1`$ and $`2`$ form a field (Theorem 10.9), but level $`3`$ depends again on a branch. Definition 10.18 gives only the negative levels of $`\mathbb{M}^{*}`$. How should its positive levels be defined, and does the layered logarithm remove this dependence for $`n\ge3`$? It inverts the exponential on one side only.

- \(8\) *Information.* In this paper, to preserve information has meant that a computation can be undone. For a function with one outcome this is injectivity; for an operation with several outcomes, it says that different operands have disjoint sets of outcomes. It would be useful to have a measure of what is lost when this fails.

- \(9\) *Comparison.* The relation between $`\mathbb{M}`$ and the transcomplex numbers [8] should be studied in detail, with the rules of the sum and the notions of equality of each.

## 11.4. Complex bases

The base has been real and positive since Section 3, but the recurrence also makes sense for a complex base. As in Section 2.6, let $`\lambda\neq0`$ be complex, $`b=e^\lambda`$ and $`b^z=e^{\lambda z}`$. Three facts show what can be expected.

First, the levels $`0`$ and $`1`$ do not depend on the base: level $`1`$ is multiplication of nonzero complex numbers for every $`\lambda`$.

Second, the neutral elements turn with the base. For real $`b>1`$, the points $`-\infty+ci`$ with $`c`$ finite are neutral at level $`-1`$, because their exponential is $`0`$. For $`b=i`$ and $`\lambda=\pi i/2`$, we have $`|i^{\,a+ci}|=e^{-\pi c/2}`$, which tends to $`0`$ as $`c\to+\infty`$. If the points $`a+i\infty`$ with $`a`$ finite are added, with exponential $`0`$, they take their place. The last logarithm must then be chosen according to $`x`$, because $`i^{x+4}=i^x`$.

Third, Theorem B has a complex counterpart for the pair $`(2,2)`$.

**Proposition 11.1.** With suitable choices of the logarithms, $`4`$ is a value of $`2\mathbin{\mathrm{M}(b,n)}2`$ at every integer level if and only if $`b^2=2`$, that is, $`\lambda=\tfrac12\ln2+\pi im`$ with $`m\in\mathbb{Z}`$. The bases are $`\sqrt2`$, for even $`m`$, and $`-\sqrt2`$, for odd $`m`$.

*Proof.* At level $`-1`$, $`4`$ is a logarithm of $`b^2+b^2`$ if and only if $`b^4=2b^2`$, that is, $`b^2=2`$. Conversely, if $`b^2=2`$, then $`b^4=4`$. So $`2`$ and $`4`$ are fixed points of $`z\mapsto b^z`$, and at each step one can choose $`2`$ as a logarithm of $`2`$ and $`4`$ as a logarithm of $`4`$: they are $`(\ln2+2\pi im)/\lambda`$ and $`(\ln4+4\pi im)/\lambda`$. At level $`n`$ with $`n<0`$, the exponentials keep $`2`$, the sum is $`4`$, and the logarithms keep $`4`$. With $`n\ge0`$ the logarithms keep $`2`$, the sum is $`4`$, and the exponentials keep $`4`$. $`\square`$

With the principal logarithm the base $`-\sqrt2`$ fails already at level $`-1`$, as we saw in Section 2.6. The branch has to be stored, as in $`\mathbb{M}`$.

This leads to three questions. For which pairs of complex bases is there a conversion, in the sense of Theorem A? What replaces the domains $`D(b,n)`$ and the critical bases $`e^{-e}`$, $`1/16`$ and $`e^{1/e}`$ in the plane? And how do the turns of the base, that is, the choice of $`\lambda`$, combine with the turns of the operands in $`\mathbb{M}`$?

## 11.5. Formalization

The accompanying Lean file develops the abstract theory of exponentials and logarithms, its application to the real numbers, the extended complex numbers of Section 9, and models of $`\mathbb{M}`$ and $`\mathbb{M}^{*}`$ with real and hyperreal data. It covers the numbered theorems, propositions, lemmas and corollaries, including Theorems A–E, subject to the qualifications below.

In this section, `complex_two_two` and `complex_two_bases` establish Proposition 11.1. The theorem `cVal_one` identifies level $`1`$ with multiplication on nonzero complex numbers for every $`\lambda\ne0`$. The theorem `no_half_iterate` establishes the obstruction in problem 4. For $`0<b<1`$, no continuous function $`f`$ on the real line satisfies $`f(f(x))=b^x`$ for all real $`x`$.

The following limitations apply.

- The functions $`\Psi_\alpha`$ and $`\Psi_\beta`$ of Section 8.5 have not been proved to be real analytic.

- The decimal values, the tables, the figure and most of the numerical examples are not in the file, and neither are some remarks made in the text.

- For $`\mathbb{M}`$ and $`\mathbb{M}^{*}`$, what has been checked refers to the two models described at the end of Section 10. The hyperreal numbers there are one ultrapower of $`\mathbb{R}`$, and not an arbitrary field with the transfer principle.

- The axial sum convention is formalized for positive real summands. Its extension to negative real summands and the step from level $`-1`$ to level $`0`$ are outside the recorded verification, as is the finite example with arbitrary origins in Section 10.6.

The file has $`680`$ theorems, auxiliary ones included. It contains no `sorry` and declares no axioms of its own; only the three standard axioms of Lean are used, `propext`, `Quot.sound` and `Classical.choice`. It was compiled with Lean 4.33.0 and Mathlib v4.33.0 on December 23, 2026. Lean checks the proofs. That the definitions and statements of the file are those of the paper has to be checked by reading them, and the beginning of the file has a table of correspondence for this purpose.

# Use of AI tools

Generative AI assistants, among them Claude (Anthropic) and ChatGPT (OpenAI), were used in this work: to search the literature, to draft and check proofs, to run numerical checks, to write the Lean file and to prepare the English text. The questions, the operator and the direction of the work are the author’s, who takes full responsibility for the content.

# References

[1] János Aczél. *Lectures on Functional Equations and Their Applications*, volume 19 of *Mathematics in Science and Engineering*. Academic Press, New York, 1966.

[2] Agamirza E. Bashirov and Sajedeh Norozpour. Riemann surface of complex logarithm and multiplicative calculus, 2016. Preprint, arXiv:1610.00133.

[3] Albert A. Bennett. Note on an operation of the third grade. *Annals of Mathematics*, 17(2):74–75, 1915.

[4] Pierre Blanchard, Desmond J. Higham, and Nicholas J. Higham. Accurately computing the log-sum-exp and softmax functions. *IMA Journal of Numerical Analysis*, 2020. doi:10.1093/imanum/draa038.

[5] Michael L. Carroll. The natural chain of binary arithmetic operations and generalized derivatives, 2001. Preprint, arXiv:math/0112050.

[6] Robert M. Corless and David J. Jeffrey. The unwinding number. *ACM SIGSAM Bulletin*, 30(2):28–35, 1996.

[7] Marek Czachor. Relativity of arithmetic as a fundamental symmetry of physics. *Quantum Studies: Mathematics and Foundations*, 3(2):123–133, 2016. arXiv:1412.8583.

[8] Tiago S. dos Reis and James A. D. W. Anderson. Transcomplex numbers: properties, topology and functions. *Engineering Letters*, 25(1):90–103, 2017.

[9] Godfrey H. Hardy, John E. Littlewood, and George Pólya. *Inequalities*. Cambridge University Press, Cambridge, second edition, 1952.

[10] Uwe Heiber. Complex idempotence, branch associators, and hypercomplex extensions of iterated logarithmic operation hierarchies, 2026. Preprint, arXiv:2612.12951.

[11] Uwe Heiber. Multi-step distributivity in iterated logarithmic operation hierarchies, 2026. Preprint, arXiv:2612.06038.

[12] Uwe Heiber. Operative representation of quasi-arithmetic means, complex branch structure, and covariant commutator defects in iterated logarithmic operation hierarchies, 2026. Preprint, arXiv:2611.27510.

[13] Juan Diego Jaramillo. Hyperoperations in exponential fields, 2021. Preprint, arXiv:2012.04093v2.

[14] Hellmuth Kneser. Reelle analytische Lösungen der Gleichung $`\varphi(\varphi(x))=e^x`$ und verwandter Funktionalgleichungen. *Journal für die reine und angewandte Mathematik*, 187:56–67, 1950.

[15] R. Arthur Knoebel. Exponentials reiterated. *American Mathematical Monthly*, 88(4):235–252, 1981.

[16] Gabriel Koenigs. Recherches sur les intégrales de certaines équations fonctionnelles. *Annales scientifiques de l’École Normale Supérieure*, 1:3–41, 1884. 3e série, supplément. doi:10.24033/asens.247.

[17] Grigory L. Litvinov. The Maslov dequantization, idempotent and tropical mathematics: a brief introduction. *Journal of Mathematical Sciences (New York)*, 140(3):426–444, 2007. arXiv:math/0507014.

[18] Paweł Pasteczka. Limit properties in a family of quasi-arithmetic means. *Aequationes Mathematicae*, 90:773–785, 2016. arXiv:1504.02371.

[19] Patrick Popescu-Pampu. An introduction to real oriented blowups in toric, toroidal and logarithmic geometries, 2025. Preprint, arXiv:2507.11982.

[20] Abraham Robinson. *Non-standard Analysis*. Studies in Logic and the Foundations of Mathematics. North-Holland, Amsterdam, 1966.

[21] Daniel Tischhauser. Exponentials and logarithms properties in an extended complex number field, 2021. Preprint, Preprints.org, 202104.0207.

[22] F. Javier Toledo. On the convergence of infinite towers of powers and logarithms for general initial data: applications to Lambert W function sequences. *Revista de la Real Academia de Ciencias Exactas, Físicas y Naturales. Serie A. Matemáticas*, 116:article 71, 2022. doi:10.1007/s13398-022-01213-9.
