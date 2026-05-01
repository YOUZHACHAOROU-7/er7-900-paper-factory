function result = run_igwo(fitnessFcn, dim, lb, ub, popSize, maxIter)
positions = tent_population(popSize, dim, lb, ub);
scores = evaluate_population(positions, fitnessFcn);
history = zeros(maxIter, 1);

for iter = 1:maxIter
    [scores, order] = sort(scores, "ascend");
    positions = positions(order, :);

    alpha = positions(1, :);
    beta = positions(2, :);
    delta = positions(3, :);

    phase = (iter - 1) / max(1, maxIter - 1);
    a = 1 + cos(pi * phase);

    for i = 1:popSize
        for d = 1:dim
            [x1, x2, x3] = gwo_components(positions(i, d), alpha(d), beta(d), delta(d), a);
            positions(i, d) = (x1 + x2 + x3) / 3;
        end
    end

    positions = min(max(positions, lb), ub);

    alphaMutant = alpha .* (1 + 0.05 * tan(pi * (rand(1, dim) - 0.5)));
    alphaMutant = min(max(alphaMutant, lb), ub);
    mutantScore = fitnessFcn(alphaMutant);
    if mutantScore < scores(1)
        positions(1, :) = alphaMutant;
        scores(1) = mutantScore;
    end

    scores = evaluate_population(positions, fitnessFcn);
    history(iter) = min(scores);
end

[bestScore, idx] = min(scores);
result.bestScore = bestScore;
result.bestPosition = positions(idx, :);
result.history = history;
end

function [x1, x2, x3] = gwo_components(x, alpha, beta, delta, a)
r1 = rand(); r2 = rand();
A1 = 2 * a * r1 - a;
C1 = 2 * r2;
Dalpha = abs(C1 * alpha - x);
x1 = alpha - A1 * Dalpha;

r1 = rand(); r2 = rand();
A2 = 2 * a * r1 - a;
C2 = 2 * r2;
Dbeta = abs(C2 * beta - x);
x2 = beta - A2 * Dbeta;

r1 = rand(); r2 = rand();
A3 = 2 * a * r1 - a;
C3 = 2 * r2;
Ddelta = abs(C3 * delta - x);
x3 = delta - A3 * Ddelta;
end

function positions = tent_population(popSize, dim, lb, ub)
seed = rand(popSize, dim);
positions = zeros(popSize, dim);
for i = 1:popSize
    x = seed(i, :);
    for k = 1:6
        leftMask = x < 0.5;
        x(leftMask) = 2 .* x(leftMask);
        x(~leftMask) = 2 .* (1 - x(~leftMask));
        x = min(max(x, 1e-6), 1 - 1e-6);
        if k == 6
            positions(i, :) = lb + x .* (ub - lb);
        end
    end
end
end
