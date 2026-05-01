function result = run_gwo(fitnessFcn, dim, lb, ub, popSize, maxIter)
positions = random_population(popSize, dim, lb, ub);
scores = evaluate_population(positions, fitnessFcn);
history = zeros(maxIter, 1);

for iter = 1:maxIter
    [scores, order] = sort(scores, "ascend");
    positions = positions(order, :);

    alpha = positions(1, :);
    beta = positions(2, :);
    delta = positions(3, :);

    a = 2 - 2 * (iter - 1) / max(1, maxIter - 1);

    for i = 1:popSize
        for d = 1:dim
            [x1, x2, x3] = gwo_components(positions(i, d), alpha(d), beta(d), delta(d), a);
            positions(i, d) = (x1 + x2 + x3) / 3;
        end
    end

    positions = min(max(positions, lb), ub);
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
