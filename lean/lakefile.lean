-- SPDX-License-Identifier: GPL-3.0-only
import Lake

open System Lake DSL

package Ryser where
  version := v!"0.2.0"
  fixedToolchain := true
  leanOptions := #[⟨`autoImplicit, false⟩]

require mathlib from git
  "https://github.com/leanprover-community/mathlib4.git" @ "d13f23b723b8a846827a245b89c10fc7d3f11612"

lean_lib OAI where
  roots := #[`OAI.LinearAlgebra.CirculantHadamard]
  globs := #[`OAI.LinearAlgebra.CirculantHadamard.+]

@[default_target] lean_lib Ryser where
  roots := #[`Ryser]
  globs := #[`Ryser.+]
