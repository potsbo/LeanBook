#check Prop

#check (1 + 1 = 3 : Prop)

#check (fun n => n + 3 = 39 : Nat -> Prop)

#check True
#check False

example : true := by trivial

example (P : Prop) (h : P) : P := by
  -- exact h
  assumption

example (h : False) : ∀ x y z n : Nat,
  n ≥ 3 -> x ^ n + y ^ n = z ^ n -> x * y * z = 0 := by
    trivial

example (P Q R : Prop) : (P -> Q -> R) = (P -> (Q -> R)) := by
  rfl

#eval True -> True
#eval True -> False
#eval False -> True
#eval False -> False

/-- いわゆるモーダスポネンス(三段論法) -/
example (P Q: Prop) (h : P -> Q) (hp : P) : Q := by
  apply h
  apply hp

/-- 含意の導入。Qであることがわかっているなら仮定を足しても正しい -/
example (P Q : Prop) (hq : Q) : P -> Q := by
  intro hp
  exact hq

#eval ¬ True
#eval ¬ False

example (P : Prop) : (¬ P) = (P -> False) := by
  rfl

example (P : Prop) (hnp : ¬ P) (hp : P) : False := by
  apply hnp
  exact hp

example (P Q : Prop) (h : P -> ¬ Q) : Q -> ¬ P := by
  intro hq
  intro hp
  exact h hp hq

example (P : Prop) (hnp : ¬ P) (hp : P) : False := by
  contradiction

example (P Q : Prop) (hnp : ¬ P) (hp : P) : Q := by
  exfalso
  contradiction

#eval True <-> True
#eval True <-> False
#eval False <-> True
#eval False <-> False

example (P Q : Prop) (h1 : P → Q) (h2 : Q → P) : P ↔ Q := by
  constructor
  · apply h1
  · apply h2

example (P Q : Prop) (hq : Q) : (Q -> P) <-> P := by
  constructor
  case mp =>
    intro h
    exact h hq

  case mpr =>
    intro hp hq
    exact hp
