-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.Graph.CycleSystems.BookTrees

theorem wishpool_solution : wishpool_target_prop := by
  intro n hn
  change D5.S3.Combinatorics.Graph.CorryCycleSystems.cycleSystemCount
    (D5.S3.Combinatorics.Graph.CorryCycleSystems.bookOn n) = (n - 1) ^ (n - 3)
  exact D5.S3.Combinatorics.Graph.CorryCycleSystems.book_count_exact hn
