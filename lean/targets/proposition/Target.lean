import Mathlib.Algebra.Ring.Subring.Defs

universe u

/-- An element is S-invertible if one of its multiples lies in S. -/
def BennisSVNR.SUnit {R : Type u} [CommRing R] (S : Submonoid R) (a : R) : Prop :=
  ∃ b : R, a * b ∈ S

/-- An element is S-von Neumann regular if it admits a regularity witness in S. -/
def BennisSVNR.SVNR {R : Type u} [CommRing R] (S : Submonoid R) (a : R) : Prop :=
  ∃ s : R, s ∈ S ∧ ∃ b : R, s * a = a ^ 2 * b

/-- Problem 2.9 of arXiv:2603.18890v1, in its additive-closure formulation. -/
def wishpool_target_prop : Prop :=
  ∀ (R : Type u) [CommRing R] (S : Submonoid R),
    (∀ a b : R, BennisSVNR.SVNR S a → BennisSVNR.SVNR S b → BennisSVNR.SVNR S (a + b)) ↔
      (∀ a b : R, BennisSVNR.SUnit S a → BennisSVNR.SUnit S b → BennisSVNR.SVNR S (a + b))
