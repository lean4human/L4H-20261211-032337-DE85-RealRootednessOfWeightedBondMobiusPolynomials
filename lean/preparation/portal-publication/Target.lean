import Mathlib

def wishpool_target_prop : Prop := by
  classical
  exact
    ∀ (n : ℕ) (G : SimpleGraph (Fin n)),
      let WeightedBlock := Finset (Fin n) × Fin (n + 1)
      let WeightedPartition := Finset WeightedBlock
      let isValid : WeightedPartition → Prop := fun p =>
        (∀ w ∈ p, w.2.val < w.1.card ∧ (G.induce (w.1 : Set (Fin n))).Connected) ∧
        (∀ v : Fin n, ∃! w : WeightedBlock, w ∈ p ∧ v ∈ w.1)
      let blocks : Finset WeightedBlock :=
        (Finset.univ : Finset (Fin n)).powerset.product (Finset.univ : Finset (Fin (n + 1)))
      let partitions := blocks.powerset.filter isValid
      let bottom : WeightedPartition :=
        Finset.univ.image (fun v : Fin n => (({v} : Finset (Fin n)), (0 : Fin (n + 1))))
      let refines : WeightedPartition → WeightedPartition → Prop := fun p q =>
        (∀ a ∈ p, ∃ b ∈ q, a.1 ⊆ b.1) ∧
        (∀ b ∈ q,
          let subblocks := p.filter (fun a => a.1 ⊆ b.1)
          let lowerWeight := subblocks.sum (fun a => a.2.val)
          lowerWeight ≤ b.2.val ∧ b.2.val ≤ lowerWeight + (subblocks.card - 1))
      -- One update of the bottom Möbius recurrence per possible rank.
      let mobius : WeightedPartition → ℤ :=
        Nat.rec (motive := fun _ => WeightedPartition → ℤ)
          (fun p => if p = bottom then 1 else 0)
          (fun _ previous p =>
            if p = bottom then 1
            else -((partitions.filter (fun q => q ≠ p ∧ refines q p)).sum previous))
          n
      let maximalPartitions := partitions.filter
        (fun p => ¬ ∃ q ∈ partitions, p ≠ q ∧ refines p q)
      let k := ((Finset.univ : Finset (Fin n)).filter
        (fun v => ∀ u : Fin n, G.Reachable u v → v ≤ u)).card
      let polynomial : Polynomial ℂ :=
        (-1 : Polynomial ℂ) ^ (n - k) *
          (maximalPartitions.sum fun p =>
            Polynomial.C (Int.cast (mobius p) : ℂ) * Polynomial.X ^ (p.sum fun w => w.2.val))
      ∀ z : ℂ, polynomial.eval z = 0 → z.im = 0
