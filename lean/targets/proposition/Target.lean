import Mathlib

/-- A plane partition of size n as a lower set of cells in the coordinatewise order. -/
def A381265.IsPlanePartition (n : ℕ) (I : Finset (Fin 3 → ℕ)) : Prop :=
  IsLowerSet (I : Set (Fin 3 → ℕ)) ∧ I.card = n

/-- A000219 counts all plane partitions. -/
noncomputable def A381265.planeCount (n : ℕ) : ℕ :=
  {I : Finset (Fin 3 → ℕ) | A381265.IsPlanePartition n I}.ncard

/-- A000990 counts plane partitions with at most two rows. -/
noncomputable def A381265.twoRowCount (n : ℕ) : ℕ :=
  {I : Finset (Fin 3 → ℕ) | A381265.IsPlanePartition n I ∧ ∀ c ∈ I, c 0 ≤ 1}.ncard

/-- A381265 counts nested layers of sizes n and 3 in that order. -/
noncomputable def A381265.layerCount (n : ℕ) : ℕ :=
  {p : Finset (Fin 3 → ℕ) × Finset (Fin 3 → ℕ) |
    A381265.IsPlanePartition n p.1 ∧ A381265.IsPlanePartition 3 p.2 ∧ p.2 ⊆ p.1}.ncard

/-- Meeussen's conjectured identity over the range of the OEIS entry. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 3 ≤ n →
    (A381265.layerCount n : ℤ) =
      3 * (2 * (A381265.planeCount n : ℤ) - (A381265.twoRowCount n : ℤ) -
        2 * (Fintype.card (Nat.Partition n) : ℤ) + 1)
