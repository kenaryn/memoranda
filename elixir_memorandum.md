## Vocabulary
### Module vs API

`MapSet` est précisément un module — c'est le terme technique exact du langage (`defmodule MapSet do ... end`), l'unité de compilation/namespace qui regroupe fonctions, types et attributs.

« API » est un terme plus abstrait et indépendant du langage : il désigne la surface publique de fonctions qu'un module expose aux appelants — **son contrat d'usage** — par opposition à son implémentation interne. Concrètement, l'API d'un module exclut ses éventuelles fonctions privées (defp) et détails d'implémentation (comme la représentation interne du champ map dans le struct %MapSet{}, explicitement documentée comme privée).

Pour MapSet en particulier, la distinction est quasiment invisible dans la pratique : c'est un module presque entièrement composé de fonctions publiques (`def`) destinées à être appelées de l'extérieur — donc « le module MapSet » et « l'API de MapSet » désignent en pratique un ensemble de fonctions presque identique. Mais ce ne sont pas rigoureusement synonymes : le module est le contenant (y compris son implémentation privée) ; l'API n'en est que la partie exposée aux appelants.

- Inline : remplacer un appel de fonction par le corps de cette fonction.

- Propagation de copie : substituer une variable locale par l'expression qui la définit, généralement suivie d'une élimination de code mort (*i.e.* suppression de la liaison devenue inutile).


### Macro
A macro consists of Elixir code that can change the semantics of the input code. A macro is always called at compile-time; it receives the parsed representation of the input code and return an alternative version of that code.


## Set operators
- Union : `type1 or type2`
- Intersection : `type1 and type2`
- Difference : `type1 and not type2`
- Negation : `not type`


## Pattern matching
1. The expression on the right-side is evaluated
2. The resulting value is matched against the left-side pattern
3. Variables from the pattern are bound
4. The result of the match expression is the right-side term.

You may want to use a atom (*viz.* a named constant) in the pattern (left operand) to ensure that a specific value is present in the right operand, which is a expression in Elixir terms.
<pattern> <match> <expr>
```elixir
{:ok, contents} = File.read("nonexistant.md")
```
will raise a `MatchError` due to pattern violation between `:ok` and `:error`

A pattern matching returns either `{:ok, value()}` or `{:error, atom(reason)}`

You can perform a pattern matching using function's argument specifier (*e.g.* `def area({a, b}))` which determines the expected argument to be a 2-elements tuple.

- Clause : a function definition specified by the `def` expression, allowing you to overload that very function.

```elixir
defmodule ListHelper do
  # propagates not, error handled inside the guard which returns `false` and the default clause is successfully matched
  def smallest(list) when length(list) > 0, do: Enum.min(list)
  def smallest(_), do: {:error, :invalid_argument}
end
```

When calling specifying a non-list argument, (*e.g.* `ListHelper.smallest(432)`), the default clause is pattern-matched.

# Data structures
# Stream

A stream is a lazy enumerable, that is a function like `Stream.map` returns a stream, which applies a function on enumeration. But this corresponding transformation has not yet happened; in stead, the output is a structure that describes the computation.
Then you finalize your stream-based pipe calling a Enum-based function to start producing values immediately due to its eager evaluation.

### Specifications

Always document your specs when possible by using aliases to defines more vague types with a narrower information, which will be useful both for the static analyser Dialyzer and you as a programmer in six months to properly communicate your intent. *e.g.*

```elixir
@type age :: non_neg_integer()
@type readon :: any

@spec register(String.t(), age()) :: {:ok, User.t()} | {:error, reason()}
```














