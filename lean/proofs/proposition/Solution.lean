-- trureturing-ref: 0df1cb3a6635a0965c8f659a18e9ed68d84e67a8
import Target
import D5.S3.Arith.Pisano.BenfieldLippardPisanoInfiniteRangeRefutation

open D5.S3.Arith.Pisano.BenfieldLippardPisanoInfiniteRangeRefutation in
private theorem fib_agrees (a b : ℤ) : ∀ n : ℕ, BenfieldLippard.fib a b n = fib a b n
  | 0 => rfl
  | 1 => rfl
  | n + 2 => by
    rw [BenfieldLippard.fib, fib, fib_agrees a b (n + 1), fib_agrees a b n]

open D5.S3.Arith.Pisano.BenfieldLippardPisanoInfiniteRangeRefutation in
/-- The fibre at count `bound + 1` supplies a witness above `bound`.
The upstream refutation contradicts this at `(3, 4)` with `bound = 2`. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro infiniteFibres
  apply result
  intro a b outside bound
  have admissible : ¬ BenfieldLippard.Excluded a b := outside
  obtain ⟨m, hm, s, p, ⟨positive, eventual, minimal⟩, periodic, count⟩ :=
    (infiniteFibres a b admissible (bound + 1)).nonempty
  simp only [BenfieldLippard.TailPeriod, fib_agrees] at eventual minimal periodic
  simp only [BenfieldLippard.zeroCount, fib_agrees] at count
  refine ⟨m, s, p, hm, ⟨positive, eventual, minimal⟩, periodic, ?_⟩
  change zeroCount a b m s p = bound + 1 at count
  rw [count]
  exact Nat.lt_succ_self bound
