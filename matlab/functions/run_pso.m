function result = run_pso(fitnessFcn, dim, lb, ub, popSize, maxIter)
positions = random_population(popSize, dim, lb, ub);
velocities = zeros(popSize, dim);
scores = evaluate_population(positions, fitnessFcn);

pBestPositions = positions;
pBestScores = scores;
[gBestScore, idx] = min(scores);
gBestPosition = positions(idx, :);

history = zeros(maxIter, 1);
w = 0.7;
c1 = 1.6;
c2 = 1.6;

for iter = 1:maxIter
    for i = 1:popSize
        r1 = rand(1, dim);
        r2 = rand(1, dim);
        velocities(i, :) = w .* velocities(i, :) ...
            + c1 .* r1 .* (pBestPositions(i, :) - positions(i, :)) ...
            + c2 .* r2 .* (gBestPosition - positions(i, :));
        positions(i, :) = positions(i, :) + velocities(i, :);
        positions(i, :) = min(max(positions(i, :), lb), ub);
    end

    scores = evaluate_population(positions, fitnessFcn);
    improved = scores < pBestScores;
    pBestScores(improved) = scores(improved);
    pBestPositions(improved, :) = positions(improved, :);

    [iterBestScore, idx] = min(scores);
    if iterBestScore < gBestScore
        gBestScore = iterBestScore;
        gBestPosition = positions(idx, :);
    end
    history(iter) = gBestScore;
end

result.bestScore = gBestScore;
result.bestPosition = gBestPosition;
result.history = history;
end
