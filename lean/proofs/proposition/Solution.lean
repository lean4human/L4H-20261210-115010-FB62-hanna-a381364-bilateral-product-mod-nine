-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S1.Recurrence.Bilateral.ScaledBilateralProductModNine

open D5.S1.Recurrence.Bilateral.ScaledBilateralProductModNine

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro A hA n hn
  unfold hannaA381364Equation at hA
  have hSeries : A = generatingSeries 1 := generating_unique 1 le_rfl A hA.1 hA.2
  rw [hSeries]
  simpa only [generatingSeries, PowerSeries.coeff_mk] using hanna_conjecture_a381364 n hn
