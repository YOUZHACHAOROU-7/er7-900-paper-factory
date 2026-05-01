function positions = random_population(popSize, dim, lb, ub)
positions = rand(popSize, dim) .* (ub - lb) + lb;
end
