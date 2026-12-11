import Mathlib

def wishpool_target_prop : Prop :=
  let Edge := ℕ × ℕ × Bool
  let horizontal (x y : ℕ) : Edge := (x, y, false)
  let vertical (x y : ℕ) : Edge := (x, y, true)
  let joins (a b u v : Edge) : Prop :=
    (u = a ∧ v = b) ∨ (u = b ∧ v = a)
  let probability (k : ℕ) (π : Fin (2 * k) → Fin (2 * k)) (n : ℕ) : ℝ :=
    let width := 2 * k + 2 * n
    let Config := (Fin width × Fin n) → Bool
    let adjacent (ω : Config) (u v : Edge) : Prop :=
      ∃ cell : Fin width × Fin n,
        let x := cell.1.val
        let y := cell.2.val
        let south := horizontal x y
        let north := horizontal x (y + 1)
        let west := vertical x y
        let east := vertical (x + 1) y
        if ω cell = true then
          joins south east u v ∨ joins north west u v
        else
          joins south west u v ∨ joins north east u v
    let realizes (ω : Config) : Prop :=
      ∀ i : Fin (2 * k),
        Relation.ReflTransGen (adjacent ω)
          (horizontal (n + i.val) 0) (horizontal (n + (π i).val) 0)
    (Nat.card {ω : Config // realizes ω} : ℝ) / (2 : ℝ) ^ (width * n)
  ∀ (k : ℕ) (π : Fin (2 * k) → Fin (2 * k)),
    Function.Involutive π →
    (∀ i, π i ≠ i) →
    (∀ a b c d, a < b → b < c → c < d → π a = c → π b = d → False) →
    ∃ (a : ℤ) (m : ℕ),
      Filter.Tendsto (probability k π) Filter.atTop (nhds ((a : ℝ) / (2 : ℝ) ^ m))
