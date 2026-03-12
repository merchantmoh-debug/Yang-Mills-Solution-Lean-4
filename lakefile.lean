import Lake
open Lake DSL

package «ARK-YM-MassGap» {
  version := v!"1.0.0"
  description := "Formal Verification of Yang-Mills Existence and Mass Gap"
}

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git"

@[default_target]
lean_lib «YM_Core» {
  srcDir := "src"
}
