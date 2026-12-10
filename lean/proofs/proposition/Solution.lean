-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.Combinatorics.Poset.EhrhartZeta.MatrixDuality

theorem wishpool_solution : wishpool_target_prop := by
  intro E instFintype instPreorder instNonempty k l
  exact MatrixEhrhartZeta.matrix_duality (E := E) k l
