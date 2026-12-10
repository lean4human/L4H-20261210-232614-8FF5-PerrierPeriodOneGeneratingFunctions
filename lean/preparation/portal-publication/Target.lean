import Mathlib.RingTheory.PowerSeries.Inverse

open PowerSeries
open scoped BigOperators

def PerrierPeriodOneRecurrence {K : Type*} [CommRing K] {d : ℕ}
    (m a : Fin d → K) (r : ℕ → Fin (d + 1) → K) : Prop :=
  r 0 0 = 1 ∧ (∀ j, r 0 j.succ = a j) ∧
  (∀ n, r (n + 1) 0 = r n (Fin.last d)) ∧
  (∀ n j, r (n + 1) j.succ = r n j.castSucc + m j * r n (Fin.last d))

noncomputable def perrierShiftedSeries {K : Type*} [CommRing K] {d : ℕ}
    (r : ℕ → Fin (d + 1) → K) (j : Fin (d + 1)) : PowerSeries K :=
  PowerSeries.mk (fun n => r n j)

noncomputable def perrierSeriesDenominator {K : Type*} [CommRing K] {d : ℕ}
    (m : Fin d → K) : PowerSeries K :=
  1 - ∑ j : Fin d, C (m j) * X^(d - j.val) - X^(d + 1)

noncomputable def perrierFirstNumerator {K : Type*} [CommRing K] {d : ℕ}
    (m a : Fin d → K) : PowerSeries K :=
  1 + ∑ j : Fin d, C (a j - m j) * X^(d - j.val)

noncomputable def perrierLastNumerator {K : Type*} [CommRing K] {d : ℕ}
    (a : Fin d → K) : PowerSeries K :=
  X^d + ∑ j : Fin d, C (a j) * X^(d - 1 - j.val)

def wishpool_target_prop : Prop :=
  ∀ (K : Type*) [CommRing K] (d : ℕ) (m a : Fin d → K)
    (r : ℕ → Fin (d + 1) → K),
    PerrierPeriodOneRecurrence m a r →
      perrierShiftedSeries r 0 * perrierSeriesDenominator m = perrierFirstNumerator m a ∧
      perrierShiftedSeries r (Fin.last d) * perrierSeriesDenominator m = perrierLastNumerator a
