clear;
clc;
close all;

rootDir = fileparts(mfilename('fullpath'));
addpath(rootDir);
addpath(fullfile(rootDir, "functions"));

outputDir = fullfile(rootDir, "output");
if ~exist(outputDir, "dir")
    mkdir(outputDir);
end

params = robot_params_er7900();
waypointsDeg = example_waypoints_er7900();

opts.population = 30;
opts.maxIter = 120;
opts.lowerBound = [0.20, 0.20, 0.20];
opts.upperBound = [4.50, 4.50, 4.50];
opts.samplePerSegment = 200;
opts.rngSeed = 42;

fitnessFcn = @(x) fitness_time_optimal(x, waypointsDeg, params, opts.samplePerSegment);

rng(opts.rngSeed);
resultPSO = run_pso(fitnessFcn, 3, opts.lowerBound, opts.upperBound, opts.population, opts.maxIter);
rng(opts.rngSeed);
resultGWO = run_gwo(fitnessFcn, 3, opts.lowerBound, opts.upperBound, opts.population, opts.maxIter);
rng(opts.rngSeed);
resultIGWO = run_igwo(fitnessFcn, 3, opts.lowerBound, opts.upperBound, opts.population, opts.maxIter);

allResults = [resultPSO.bestScore, resultGWO.bestScore, resultIGWO.bestScore];
[~, bestIdx] = min(allResults);
resultNames = ["PSO", "GWO", "IGWO"];
resultStructs = {resultPSO, resultGWO, resultIGWO};
bestResult = resultStructs{bestIdx};

trajectory = evaluate_trajectory(bestResult.bestPosition, waypointsDeg, params, opts.samplePerSegment);
plot_results(outputDir, resultPSO, resultGWO, resultIGWO, trajectory, params);

summary.algorithm = resultNames(bestIdx);
summary.segmentTimes = bestResult.bestPosition;
summary.totalTime = bestResult.bestScore;
summary.params = params;
summary.waypointsDeg = waypointsDeg;

save(fullfile(outputDir, "summary.mat"), "summary", "resultPSO", "resultGWO", "resultIGWO", "trajectory");

disp("=== Optimization Summary ===");
disp(summary.algorithm);
disp("Segment times [s]:");
disp(summary.segmentTimes);
disp("Total time [s]:");
disp(summary.totalTime);
