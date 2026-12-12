import Mathlib

open LaurentPolynomial MeasureTheory
open scoped BigOperators

def wishpool_target_prop : Prop :=
  let rieszProduct (count : ℕ) : LaurentPolynomial ℚ :=
    ∏ k ∈ Finset.range count,
      (1 + (1 / 2 : ℚ) • T ((4 : ℤ) ^ (k + 1)) +
        (1 / 2 : ℚ) • T (-((4 : ℤ) ^ (k + 1))))
  let rieszMoment (j : ℤ) : ℚ :=
    (rieszProduct (Nat.log 4 j.natAbs + 1)).coeff j
  let caratheodory : PowerSeries ℝ :=
    PowerSeries.mk (fun k => if k = 0 then 1 else 2 * (rieszMoment (k : ℤ) : ℝ))
  let seriesTail (coefficients : ℕ → ℝ) : PowerSeries ℝ :=
    PowerSeries.mk fun k => coefficients (1 + k)
  let schurZero : PowerSeries ℝ :=
    seriesTail (fun k => PowerSeries.coeff k ((caratheodory - 1) * (caratheodory + 1)⁻¹))
  let schurStep (f : PowerSeries ℝ) : PowerSeries ℝ :=
    let a := PowerSeries.constantCoeff f
    seriesTail (fun k => PowerSeries.coeff k ((f - PowerSeries.C a) * (1 - PowerSeries.C a * f)⁻¹))
  let alpha (k : ℕ) : ℝ :=
    PowerSeries.constantCoeff (Nat.rec (motive := fun _ => PowerSeries ℝ)
      schurZero (fun _ previous => schurStep previous) k)
  let rho (k : ℕ) : ℝ := Real.sqrt (1 - Complex.normSq (alpha k : ℂ))
  let stayBlock (x : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
    if x = 0 then
      !![alpha 0, rho 0;
         rho 0 * alpha 1, -alpha 0 * alpha 1]
    else
      !![-alpha (2 * x - 1) * alpha (2 * x), -alpha (2 * x - 1) * rho (2 * x);
         rho (2 * x) * alpha (2 * x + 1), -alpha (2 * x) * alpha (2 * x + 1)]
  let rightShiftBlock (x : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
    !![rho (2 * x) * rho (2 * x + 1), -alpha (2 * x) * rho (2 * x + 1);
       0, 0]
  let leftShiftBlock (x : ℕ) : Matrix (Fin 2) (Fin 2) ℝ :=
    !![0, 0;
       rho (2 * x - 1) * alpha (2 * x), rho (2 * x - 1) * rho (2 * x)]
  let step (v : ℕ → ℝ) (j : ℕ) : ℝ :=
    let x := j / 2
    let row : Fin 2 := Fin.ofNat 2 j
    (∑ c : Fin 2, stayBlock x row c * v (2 * x + (c : ℕ))) +
      (if x = 0 then 0 else
        ∑ c : Fin 2, rightShiftBlock (x - 1) row c * v (2 * (x - 1) + (c : ℕ))) +
      (∑ c : Fin 2, leftShiftBlock (x + 1) row c * v (2 * (x + 1) + (c : ℕ)))
  let psi (t : ℕ) : ℕ → ℝ :=
    Nat.rec (motive := fun _ => ℕ → ℝ) (Pi.single 0 1) (fun _ previous => step previous) t
  let siteProb (t x : ℕ) : ℝ := psi t (2 * x) ^ 2 + psi t (2 * x + 1) ^ 2
  let selfSimilarSupport : Set ℝ :=
    {y | ∃ digits : ℕ → Bool,
      y = 1 - (∑' k : ℕ, (if digits k then (1 : ℝ) else 0) / (4 : ℝ) ^ (k + 1))}
  let normalizedExpectation (n : ℕ) (f : BoundedContinuousFunction ℝ ℝ) : ℝ :=
    let t := (4 : ℕ) ^ (n + 1)
    ∑ x ∈ Finset.range (t + 1), siteProb t x * f ((x : ℝ) / (t : ℝ))
  ∃ ν : Measure ℝ, IsProbabilityMeasure ν ∧
    ν ({0} : Set ℝ) = 1 / 4 ∧
    ν ((({0} : Set ℝ) ∪ selfSimilarSupport)ᶜ) = 0 ∧
    (∀ y ∈ selfSimilarSupport, ∀ r : ℝ, 0 < r → ν (Metric.ball y r) ≠ 0) ∧
    ∀ f : BoundedContinuousFunction ℝ ℝ,
      Filter.Tendsto (fun n => normalizedExpectation n f) Filter.atTop
        (nhds (∫ y, f y ∂ν))
