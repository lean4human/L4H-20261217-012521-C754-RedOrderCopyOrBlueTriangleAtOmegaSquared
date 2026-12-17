import Mathlib

open Ordinal

universe u

def wishpool_target_prop : Prop :=
  let α : Ordinal.{u} := Ordinal.omega0.{u} ^ (2 : Ordinal.{u})
  ∀ red blue : SimpleGraph α.ToType, IsCompl red blue →
    (∃ s : Set α.ToType, red.IsClique s ∧ typeLT ↥s = α) ∨
      (∃ s : Set α.ToType, blue.IsClique s ∧ Cardinal.mk ↥s = 3)
