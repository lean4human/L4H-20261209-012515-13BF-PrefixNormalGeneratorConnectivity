import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Data.Finset.Card
import Mathlib.Data.List.Perm.Basic
import Mathlib.Logic.Relation

/-- The number of ones in the half-open window `[start, start + len)`. -/
def PrefixNormalConnectivity.ones (occupied : Finset ℕ) (start len : ℕ) : ℕ :=
  (occupied ∩ Finset.Ico start (start + len)).card

/-- Every factor inside the word has at most as many ones as its equal-length prefix. -/
def PrefixNormalConnectivity.prefixNormal (n : ℕ) (occupied : Finset ℕ) : Prop :=
  ∀ start len : ℕ, start + len ≤ n → ones occupied start len ≤ ones occupied 0 len

/-- The entries give the zero-based flip order. Check the state after each of the first
`t` flips, including the initial state at `t = 0` and the final state at `t = n`. -/
def PrefixNormalConnectivity.generator (n : ℕ) (order : List ℕ) : Prop :=
  order.Perm (List.range n) ∧
    ∀ t : ℕ, t ≤ n → prefixNormal n (Finset.range n \ (order.take t).toFinset)

/-- A swap exchanges two neighboring entries and leaves both generators valid. -/
def PrefixNormalConnectivity.step (n : ℕ) (first second : List ℕ) : Prop :=
  generator n first ∧ generator n second ∧
    ∃ (before after : List ℕ) (a b : ℕ),
      first = before ++ a :: b :: after ∧ second = before ++ b :: a :: after

def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 0 < n → ∀ (first second : List ℕ),
    PrefixNormalConnectivity.generator n first → PrefixNormalConnectivity.generator n second →
    Relation.ReflTransGen (PrefixNormalConnectivity.step n) first second
