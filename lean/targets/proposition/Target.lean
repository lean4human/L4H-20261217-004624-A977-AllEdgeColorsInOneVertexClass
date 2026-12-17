import Mathlib

universe u

def wishpool_target_prop : Prop :=
  ∀ (V : Type u) (G : SimpleGraph V),
    -- A proper coloring with aleph-one colors and no countable proper coloring.
    (∃ Colors : Type, Cardinal.mk Colors = Cardinal.aleph 1 ∧
      Nonempty (G.Coloring Colors)) →
    (¬ Nonempty (G.Coloring ℕ)) →
    ∃ (EdgeColor : Type) (colorEdge : G.edgeSet → EdgeColor),
      Cardinal.mk EdgeColor = Cardinal.aleph 1 ∧
        ∀ (VertexColor : Type) (_ : Cardinal.mk VertexColor ≤ Cardinal.aleph 0)
          (colorVertex : V → VertexColor),
          ∃ vertexColor : VertexColor,
            ∀ edgeColor : EdgeColor,
              ∃ (v w : V) (adjacent : G.Adj v w),
                colorVertex v = vertexColor ∧ colorVertex w = vertexColor ∧
                  colorEdge ⟨s(v, w), adjacent⟩ = edgeColor
