-- trureturing-ref: 780a0667dd08f5c8c192a3aac162200c3af08b9a
import Target
import D5.S1.Words.Permutations.PrefixNormalGeneratorConnectivity

theorem wishpool_solution : wishpool_target_prop := by
  intro n _ first second hFirst hSecond
  exact D5.S1.Words.Permutations.PrefixNormalGeneratorConnectivity.result n first second
    hFirst hSecond
