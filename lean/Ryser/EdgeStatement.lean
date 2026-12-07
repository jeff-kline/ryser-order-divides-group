-- SPDX-License-Identifier: GPL-3.0-only
import OAI.LinearAlgebra.CirculantHadamard.AlternatingLocalization

namespace Ryser

open OAI.CirculantHadamard
open OAI.CirculantHadamard.CyclotomicRings
open OAI.CirculantHadamard.PrimeComponents
open OAI.CirculantHadamard.AlternatingLocalization
open scoped BigOperators

noncomputable section

/-- The local character ratios along one prime direction. The empty edge records
the sign of the centered augmentation. -/
def SignedLocalEdges {U : ℕ} (x : Finset (PrimeIndex U) → B U)
    (sign : PrimeIndex U → ℤ) : Prop :=
  ∀ (p : PrimeIndex U) (M : MaximalSpectrum (B U)), (p.val : B U) ∈ M.asIdeal →
    ∀ T : Finset (PrimeIndex U), p ∉ T →
      ∃ w : (AtMaximal (B U) M)ˣ,
        toFraction (FractionRing (B U)) M (w : AtMaximal (B U) M) =
          algebraMap (B U) (FractionRing (B U)) (x (insert p T)) /
            algebraMap (B U) (FractionRing (B U)) (x T) ∧
        IsLocalRing.residue (AtMaximal (B U) M) (w : AtMaximal (B U) M) =
          if T = ∅ then (sign p : IsLocalRing.ResidueField (AtMaximal (B U) M)) else 1

end
end Ryser
