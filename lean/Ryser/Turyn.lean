-- SPDX-License-Identifier: GPL-3.0-only
import Ryser.Dyadic
import Ryser.GroupRing

namespace Ryser

/-- Apply the dyadic group-ring obstruction to the indicator of the difference set. -/
theorem turyn_parity_proof (v k lam m t e : ℕ) (D : Finset (ZMod v))
    (hv : 0 < v) (horder : k = lam + m^2) (ht : 1 ≤ t)
    (hk : k.factorization 2 = t) (hm : m.factorization 2 = t)
    (hlam : lam.factorization 2 = t) (he : v.factorization 2 = e) (_hte : t ≤ e) :
    ¬ IsCyclicDS v k lam D := by
  intro hD
  letI : NeZero v := ⟨hv.ne'⟩
  exact dyadic_norm_impossible v k lam m t e (dsIndicator D) hv horder ht hk hm hlam he
    (counting_identity hD) (dsIndicator_augmentation hD) (dsIndicator_norm hD horder)

end Ryser
