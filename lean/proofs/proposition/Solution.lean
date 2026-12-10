-- trureturing-ref: b253d330cf4d798996da941c53ba792e34f46e40
import Target
import D5.S3.Combinatorics.TorusTilings.KageyKeehnRectangularTorus

open D5.S3.Combinatorics.TorusTilings.KageyKeehnRectangularTorus

theorem wishpool_solution : wishpool_target_prop := by
  intro T R rightAction n m hn hm tiles F lift_eq h A shift center symmetry fixed
  let rho : T → T := fun d => MulOpposite.op h • d
  -- The upstream constructors for source r and r³ are .r3 and .r respectively.
  rcases symmetry with ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩ | ⟨_, rfl⟩
  · exact rectangular_torus_gcd_descent hn hm tiles F lift_eq .r3 shift center rho fixed
  · exact rectangular_torus_gcd_descent hn hm tiles F lift_eq .r shift center rho fixed
  · exact rectangular_torus_gcd_descent hn hm tiles F lift_eq .rf shift center rho fixed
  · exact rectangular_torus_gcd_descent hn hm tiles F lift_eq .r3f shift center rho fixed
