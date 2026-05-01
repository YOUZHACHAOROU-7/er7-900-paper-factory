function score = fitness_time_optimal(segmentTimes, waypointsDeg, params, samplePerSegment)
if any(~isfinite(segmentTimes)) || any(segmentTimes <= 0)
    score = inf;
    return;
end

trajectory = evaluate_trajectory(segmentTimes, waypointsDeg, params, samplePerSegment);

if trajectory.isFeasible
    score = sum(segmentTimes);
else
    score = 1e6 + sum(segmentTimes) + trajectory.violationPenalty;
end
end
