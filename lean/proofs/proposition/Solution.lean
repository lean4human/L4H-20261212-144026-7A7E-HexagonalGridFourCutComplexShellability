-- trureturing-ref: e8bd6db8a211dcdeabcfcf3273bb7386c014808d
import Target
import D5.S3.Combinatorics.Graph.CutComplex.ChandrakarHex

/-- The four-cut case of Himanshu Chandrakar's Question 5.1 (arXiv:2512.21755v3).
The grid and shelling convention come from Definition 2.1, Definition 2.5,
and §2.3.1. The proof uses Trureturing's `ChandrakarHex.hasCutShelling_four`. -/
theorem wishpool_solution : wishpool_target_prop := by
  intro m n hm hn
  change HexFour.HasCutShelling (ChandrakarHex.hex m n) 4
  exact ChandrakarHex.hasCutShelling_four hm hn
