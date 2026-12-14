import AllScalesEPSElliott.Community.AllDischargedInputs
import Item1.Relative

/-!
Local limit laws with the four analytic arguments discharged.
The original statements and their quantifier order are preserved.
-/

set_option autoImplicit false
set_option relaxedAutoImplicit false
set_option Elab.async false

open AllScalesEPSElliott AllScalesEPSElliott.Community Filter Real
open scoped Classical Topology

namespace ElliottItem1

theorem adjacent_divisor_ratio_unconditional
    (a b : ℕ) (ha : 0 < a) (hb : 0 < b) (hoa : Odd a) (hob : Odd b) (_hab : a.Coprime b) :
    ∃ c > (0:ℝ), Tendsto (fun X : ℝ => (prefixCount (fun n => oddMark a b (n,n+1)) X:ℝ)/X) atTop (𝓝 c) ∧
      ∃ C > (0:ℝ), ∀ᶠ X : ℝ in atTop, ∀ m : ℤ, let U := log (log X)
        |(prefixCount (ratioEvent a b m) X:ℝ)/X - c*latticeGaussianMass U m| ≤ C/U^(5/8:ℝ) :=
  adjacent_divisor_ratio
    proved_mod_five_theta_input proved_coleman_vk_input
    proved_mrt_short_exp_input proved_oai007_input a b ha hb hoa hob _hab

theorem adjacent_divisor_ratio_central_unconditional
    (a b : ℕ) (ha : 0 < a) (hb : 0 < b) (hoa : Odd a) (hob : Odd b) (hab : a.Coprime b) :
    ∃ c > (0:ℝ), Tendsto (fun X : ℝ => (prefixCount (fun n => oddMark a b (n,n+1)) X:ℝ)/X) atTop (𝓝 c) ∧
      ∃ Crel > (0:ℝ), ∀ᶠ X : ℝ in atTop, let U := log (log X)
        ∀ (δ : ℝ) (m : ℤ), 0 < δ → δ < 1/8 →
          (m:ℝ)^2/(4*U) ≤ (1/8-δ)*log U →
          |((prefixCount (ratioEvent a b m) X:ℝ)/X)/(c*latticeGaussianMass U m) - 1| ≤ Crel/U^δ :=
  adjacent_divisor_ratio_central
    proved_mod_five_theta_input proved_coleman_vk_input
    proved_mrt_short_exp_input proved_oai007_input a b ha hb hoa hob hab

end ElliottItem1
