# Target Identification: an ideal-observer toolbox for MATLAB

How well can any observer, human or machine, find a target when its orientation, size, and contrast change on every trial? This toolbox computes the best possible (Bayesian ideal) performance in such tasks, and compares it with simpler observer models. The result is a benchmark for human observers and for deep networks.

It accompanies this paper:

> Oluk, C., & Geisler, W. S. (2025). Target identification under high levels of amplitude, size, orientation and background uncertainty. *Journal of Vision*, 25(2):3. https://doi.org/10.1167/jov.25.2.3

![Percent correct of the ideal and SNN-MAX observers](quickstart.png)

*Output of the quick start: detection of a target with unknown orientation and size.*

## What it does

- **Category hierarchies.** Targets are organized into categories and subcategories (for example flowers, then tulips, then single images). You choose which level the observer reports and which levels are uncertain.
- **Detection and discrimination tasks**, with any prior probabilities.
- **Several kinds of uncertainty at once:** the target pattern, its amplitude, and the background contrast.
- **Large simulations.** The responses of all targets to the noise images are computed once and saved. You can then change the task, priors, amplitudes, and background contrasts without computing them again.

The toolbox covers additive targets in white noise.

## Observers

| Number in `settSim.models` | Observer | Decision rule |
|---|---|---|
| 1 | Ideal observer | Sums the evidence over all possible targets in each category |
| 2 | NN-MAX | Uses only the single target with the largest likelihood ratio |
| 3 | SNN-MAX | Uses only the largest normalized template response |

## Requirements

- MATLAB (the quick start was tested with R2024b)
- Statistics and Machine Learning Toolbox
- Global Optimization Toolbox, only for observers 2 and 3 with a separate criterion for each category (`settSim.singleCriteria = 0`)

## Quick start

Open the main folder of the toolbox in MATLAB and run:

```matlab
quickstart
```

It makes 60 targets (12 orientations and 5 sizes), simulates 20,000 trials, and plots percent correct for the ideal and SNN-MAX observers. It takes less than a minute on a laptop and does not save any files. The comments in `quickstart.m` explain each setting.

## Demos

The demos reproduce larger simulations. Run them one at a time, because `demo.m` runs all four.

| File | Targets | Number of targets | Pre-computation time | Pre-computed data |
|---|---|---|---|---|
| `demo_example_1.m` | 36 orientations x 11 sizes, with amplitude and contrast uncertainty | 396 | 2 min | 400 MB |
| `demo_example_2.m` | 360 orientations x 51 sizes | 18,360 | 12 min | 11 GB |
| `demo_example_3.m` | CIFAR-100 test images | 10,000 | 2 min | 3 GB |
| `demo_example_4.m` | CIFAR-100 training images | 50,000 | 37 min | 57 GB |

Times are from a 16-core desktop computer with 128 GB of memory. Memory is the main limit, so start with the quick start or demo 1 on a smaller computer.

Demo 4 needs `CIFAR100_TRAIN.mat`. Download it from [Google Drive](https://drive.google.com/file/d/14C70h5eMv7lWAE9qQC9Wj9KSasgS1Zqp/view?usp=sharing) and put it in the main folder.

## Folders

- `Functions`: target generation, pre-computation, observer models, and analysis
- `Scripts`: settings for the demos, and figures
- `Info`: notes on the algorithm, and benchmarks on a second computer

## Citation

```bibtex
@article{oluk2025target,
  author  = {Oluk, Can and Geisler, Wilson S.},
  title   = {Target identification under high levels of amplitude, size, orientation and background uncertainty},
  journal = {Journal of Vision},
  volume  = {25},
  number  = {2},
  pages   = {3},
  year    = {2025},
  doi     = {10.1167/jov.25.2.3}
}
```

## License

The code is released under the [MIT License](LICENSE). The CIFAR-100 images in `CIFAR100_TEST.mat` come from Krizhevsky (2009), *Learning multiple layers of features from tiny images*, and are not covered by this license.
