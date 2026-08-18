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

