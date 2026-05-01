function scores = evaluate_population(positions, fitnessFcn)
popSize = size(positions, 1);
scores = zeros(popSize, 1);
for i = 1:popSize
    scores(i) = fitnessFcn(positions(i, :));
end
end
