Dakota version 6.23 released Nov. 17 2025.
Repository revision a3b2eb477 (2025-11-12) built Nov 13 2025 08:15:56.
Running MPI Dakota executable in serial mode.
Start time: Tue Jan 13 23:57:44 2026

------------------
Begin Dakota input
------------------
environment
  tabular_data
    tabular_data_file = 'dakota.dat'

method
  coliny_pattern_search
    max_iterations = 40

variables
  continuous_design = 3
    initial_point   0.5   1.4   3.0
    lower_bounds    0.3   1.1   2.0
    upper_bounds    0.8   2.0   5.0
    descriptors     'Rin' 'AR' 'Lratio'

interface
  analysis_driver = 'runHF.sh'
  fork
    parameters_file = 'params.in'
    results_file    = 'results.out'

responses
  objective_functions = 1
  no_gradients
  no_hessians
----------------
End Dakota input
----------------

Using provided Dakota input string
Writing new restart file 'dakota.rst'.

Seed (system-generated) = 1768359464

>>>>> Executing environment.

>>>>> Running coliny_pattern_search iterator.

---------------------
Begin Evaluation    1
---------------------
Parameters for evaluation 1:
                      5.0000000000e-01 Rin
                      1.4000000000e+00 AR
                      3.0000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 1:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation    2
---------------------
Parameters for evaluation 2:
                      5.5000000000e-01 Rin
                      1.4000000000e+00 AR
                      3.0000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 2:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation    3
---------------------
Parameters for evaluation 3:
                      5.0000000000e-01 Rin
                      1.4900000000e+00 AR
                      3.0000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 3:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation    4
---------------------
Parameters for evaluation 4:
                      5.0000000000e-01 Rin
                      1.4000000000e+00 AR
                      3.3000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 4:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation    5
---------------------
Parameters for evaluation 5:
                      4.5000000000e-01 Rin
                      1.4000000000e+00 AR
                      3.0000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 5:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation    6
---------------------
Parameters for evaluation 6:
                      5.0000000000e-01 Rin
                      1.3100000000e+00 AR
                      3.0000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 6:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation    7
---------------------
Parameters for evaluation 7:
                      5.0000000000e-01 Rin
                      1.4000000000e+00 AR
                      2.7000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 7:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation    8
---------------------
Parameters for evaluation 8:
                      6.0000000000e-01 Rin
                      1.4000000000e+00 AR
                      3.0000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 8:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation    9
---------------------
Parameters for evaluation 9:
                      5.0000000000e-01 Rin
                      1.5800000000e+00 AR
                      3.0000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 9:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation   10
---------------------
Parameters for evaluation 10:
                      5.0000000000e-01 Rin
                      1.4000000000e+00 AR
                      3.6000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 10:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation   11
---------------------
Parameters for evaluation 11:
                      4.0000000000e-01 Rin
                      1.4000000000e+00 AR
                      3.0000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 11:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation   12
---------------------
Parameters for evaluation 12:
                      5.0000000000e-01 Rin
                      1.2200000000e+00 AR
                      3.0000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 12:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation   13
---------------------
Parameters for evaluation 13:
                      5.0000000000e-01 Rin
                      1.4000000000e+00 AR
                      2.4000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 13:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation   14
---------------------
Parameters for evaluation 14:
                      7.0000000000e-01 Rin
                      1.4000000000e+00 AR
                      3.0000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 14:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation   15
---------------------
Parameters for evaluation 15:
                      5.0000000000e-01 Rin
                      1.7600000000e+00 AR
                      3.0000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 15:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation   16
---------------------
Parameters for evaluation 16:
                      5.0000000000e-01 Rin
                      1.4000000000e+00 AR
                      4.2000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 16:
Active set vector = { 1 }
                                   nan obj_fn



---------------------
Begin Evaluation   17
---------------------
Parameters for evaluation 17:
                      3.0000000000e-01 Rin
                      1.4000000000e+00 AR
                      3.0000000000e+00 Lratio

blocking fork: runHF.sh params.in results.out

Active response data for evaluation 17:
Active set vector = { 1 }
                                   nan obj_fn


<<<<< Function evaluation summary: 17 total (17 new, 0 duplicate)
<<<<< Best parameters          =
                      5.0000000000e-01 Rin
                      1.4000000000e+00 AR
                      3.0000000000e+00 Lratio
<<<<< Best objective function  =
                                   nan
<<<<< Best evaluation ID: 1


<<<<< Iterator coliny_pattern_search completed.
<<<<< Environment execution completed.
DAKOTA execution time in seconds:
  Total CPU        =   0.023782 [parent =   0.023776, child =      6e-06]
  Total wall clock =   0.898575
