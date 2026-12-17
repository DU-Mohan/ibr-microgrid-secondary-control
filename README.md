# Secondary Control of an Inverter-Based Microgrid in Simulink

This repository provides the MATLAB/Simulink model and corresponding converter library for the four-bus microgrid presented in the following paper.

> **[Physically Consistent SINDy (Sparse Identification of Nonlinear Dynamics) for Microgrid Identification and Real-Time Frequency Control](https://ieeexplore.ieee.org/document/11641624)**<br>
> Mohan Du, Jiayi Lai, Rong-Peng Liu, and Xiaozhe Wang*. *IEEE Transactions on Smart Grid*, 2026.<br>
> [DOI 10.1109/TSG.2026.3719674](https://doi.org/10.1109/TSG.2026.3719674) &middot; [Open-access preprint (arXiv:2608.00213)](https://arxiv.org/abs/2608.00213)

## What's inside the Simulink model?

[`model.slx`](model.slx) represents a 230 V, 60 Hz microgrid with two grid-forming (GFM) inverters and two grid-following (GFL) inverters. Each inverter has its own phasor measurement unit (PMU) and secondary control block.

The converter library [`utils/lib_IBR.slx`](utils/lib_IBR.slx) contains three groups of blocks.

- **GFM and GFL inverters** include their inner control loops and primary controllers. The GFM inverters support droop control and virtual synchronous generator (VSG) operation. The GFL inverters use a phase-locked loop (PLL) for synchronization.
- **PMU blocks** sample three-phase terminal voltages and currents with configurable measurement noise. They report voltage magnitude, phase angle, angular frequency, active and reactive power, and dq-axis currents.
- **Secondary control blocks** supply each inverter with setpoints for active power, angular frequency, reactive power, and voltage magnitude.

The current demo implements PI secondary control. More advanced secondary controllers presented in the paper will be available in future releases.

## Demo cases

Run [`demo.mlx`](demo.mlx) to get familiar with the model.

| Case                       | Secondary control | Experiment                                                                                                                                                                                         |
| -------------------------- | ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| 1. Small-signal excitation | Disabled          | Apply small perturbations to the load and inverter setpoints and observe each inverter's response.                                                                                                 |
| 2. Large-signal transients | Disabled          | Increase the active load at 2 s and the reactive load at 2.5 s. Disconnect line 23-2 at 3 s, reconnect the microgrid to the distribution grid at 3.5 s, and return to islanded operation at 4.5 s. |
| 3. Large-signal transients | PI enabled at 1 s | Repeat the disturbances in Case 2. Compare frequency and voltage recovery with and without PI control, particularly during the grid-connected interval from 3.5 to 4.5 s.                          |

## Requirements

Use MATLAB R2024a with Simulink, Simscape, Simscape Electrical (Specialized Power Systems), and Signal Processing Toolbox.

## Run the demo

1. Open `demo.mlx` in the MATLAB Live Editor.
2. Select a case and click **Run Section**.

## Citation and license

If you use this model or converter library in your research, please cite the following paper.

```bibtex
@article{du2026physically,
  author  = {Du, Mohan and Lai, Jiayi and Liu, Rong-Peng and Wang, Xiaozhe},
  title   = {Physically Consistent {SINDy} (Sparse Identification of Nonlinear Dynamics) for Microgrid Identification and Real-Time Frequency Control},
  journal = {IEEE Transactions on Smart Grid},
  year    = {2026},
  month   = aug,
  note    = {Early Access},
  doi     = {10.1109/TSG.2026.3719674},
  url     = {https://ieeexplore.ieee.org/document/11641624}
}
```

The model, converter library, and demo are distributed under the [MIT License](LICENSE).
