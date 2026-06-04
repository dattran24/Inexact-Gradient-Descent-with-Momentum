# IGD Momentum

MATLAB experiments for derivative-free optimization methods with momentum-style updates. The project compares forward-difference and central-difference gradient estimators on least-squares and Student-loss test problems, with optional additive noise in the objective values.

## Project Contents

- `DFC.m` - derivative-free method with a constant step size.
- `DFCn.m` - derivative-free method with Nesterov-style momentum.
- `DFCp.m` - derivative-free method with Polyak-style momentum.
- `DFCf.m` - derivative-free accelerated variant using a FISTA-like update.
- `fordif.m` - forward-difference gradient estimator.
- `cendif.m` - central-difference gradient estimator.
- `student.m` - Student-loss objective helper.
- `test_leastsquare.m` - runs least-squares experiments and saves plots/results.
- `test_student.m` - runs Student-loss experiments and saves plots/results.
- `test_C1L.m` - runs the included experiment set.
- `Diagram/` - generated experiment plots.
- `Result/` - saved result scripts/data for reproducing plots.

## Requirements

- MATLAB

No additional MATLAB toolboxes are required for the core scripts.

## Running the Experiments

From MATLAB, open this project folder and run:

```matlab
test_C1L
```

This runs the default experiment set:

- Student-loss tests with `n = 50` and `n = 100`
- Least-squares tests with `n = 50` and `n = 100`
- Noise levels `0` and `1e-4`

Plots are exported to `Diagram/`, and text result files are written to `Result/`.

You can also run individual experiments:

```matlab
test_student(50, 1e-4)
test_leastsquare(100, 0)
```

## Methods Compared

Each test compares:

- `DFC` with forward differences
- `DFC` with central differences
- `DFCn` with forward differences
- `DFCn` with central differences
- `DFCp` with forward differences
- `DFCp` with central differences

The scripts plot objective value versus number of function evaluations on a logarithmic scale.

## Notes

The experiment scripts use `rng('default')` so the random test problems are reproducible across runs with the same MATLAB version.
