-- trureturing-ref: 60e05b8f00446405fcf3d4251896a4c004852ef7
import Target
import D5.S3.ArithUnits.SVonNeumannRegular

open D5.S3.ArithUnits.SVonNeumannRegular

theorem wishpool_solution : wishpool_target_prop := by
  intro R _ S
  simpa only [BennisSVNR.SUnit, BennisSVNR.SVNR, SUnit, SVNR] using
    (svnr_add_iff_sunit_pair (R := R) S)
