%% Quick start: detection of a target with unknown orientation and size
% A small example that runs on an ordinary laptop. Run it from the main folder of the toolbox.
clear; close all; clc;
setupPaths();

%% 1. Pre-computation: make the targets and their responses to white noise
settng.nImage = 20000;             % number of white-noise images
settng.radR = 50;                  % radius in pixels (images are 101 x 101)
settng.freq = 1/30;                % spatial frequency in cycles per pixel
settng.orientationSpace = 0:30:330; % 12 orientations
settng.scaleSpace = 1:0.5:3;       % 5 sizes
rng(2, "twister"); settng.RNG = rng;

T = raisedcosinetargets(settng);
T = preprocessTemplates(T, settng);

%% 2. Task: is a target present or absent?
settSim.nImage = 20000;                 % number of simulated trials
settSim.amplitudeSCALARS = 0.1:0.1:1.5; % target amplitudes (psychometric function)
rng(2, "twister"); settSim.RNG = rng;
settSim.models = [1 3];                 % 1: ideal observer, 2: NN-MAX, 3: SNN-MAX
settSim.singleCriteria = 1;

settSim.absentprior = 0.5;              % a target is present on half of the trials
settSim.absentCat_index = -2;           % index of background contrast
settSim.absentnCat_levels = 5;          % one background contrast
settSim.absentCat_priors = 1;

settSim.discriminationCat_index = 0;    % 0: detection
settSim.discriminationCat_levels = 1;
settSim.discriminationCat_priors = 1;

subCat.levels = {settng.orientationSpace, settng.scaleSpace, 1};
subCat.priors = cellfun(@(x) ones(1, numel(x)) / numel(x), subCat.levels, 'UniformOutput', false);
settSim = generateSubcategoryMatrix(settSim, subCat, [1 2 -1], [0 1 1]);
settSim = process_settings(T, settSim);

%% 3. Run the observers and plot percent correct
tic;
varEXP = prepareExperiment(T, settSim);
allResults = runModels(varEXP, settSim);
figure_1
