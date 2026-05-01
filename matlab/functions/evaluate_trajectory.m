function trajectory = evaluate_trajectory(segmentTimes, waypointsDeg, params, samplePerSegment)
numJoints = size(waypointsDeg, 2);
numSegments = numel(segmentTimes);

timeCell = cell(1, numSegments);
posCell = cell(1, numSegments);
velCell = cell(1, numSegments);
accCell = cell(1, numSegments);

totalOffset = 0;
violationPenalty = 0;

for jointIdx = 1:numJoints
    coeffs = solve_353_coeffs(waypointsDeg(:, jointIdx).', segmentTimes);
    [t, q, qd, qdd] = sample_353(coeffs, segmentTimes, samplePerSegment);
    qSeries = stitch_one_joint(q, numSegments);
    qdSeries = stitch_one_joint(qd, numSegments);
    qddSeries = stitch_one_joint(qdd, numSegments);

    if jointIdx == 1
        timeCell = t;
    end
    posCell{jointIdx} = q;
    velCell{jointIdx} = qd;
    accCell{jointIdx} = qdd;

    qMin = params.jointPositionMinDeg(jointIdx);
    qMax = params.jointPositionMaxDeg(jointIdx);
    qdMax = params.jointVelocityMaxDeg(jointIdx);
    qddMax = params.jointAccelerationMaxDeg(jointIdx);

    violationPenalty = violationPenalty + sum(max(0, qSeries - qMax).^2, "all");
    violationPenalty = violationPenalty + sum(max(0, qMin - qSeries).^2, "all");
    violationPenalty = violationPenalty + sum(max(0, abs(qdSeries) - qdMax).^2, "all");
    violationPenalty = violationPenalty + sum(max(0, abs(qddSeries) - qddMax).^2, "all");
end

trajectory.time = [];
for seg = 1:numSegments
    tSeg = timeCell{seg} + totalOffset;
    totalOffset = tSeg(end);
    if seg > 1
        tSeg = tSeg(2:end);
    end
    trajectory.time = [trajectory.time, tSeg]; %#ok<AGROW>
end

trajectory.positionDeg = stitch_segments(posCell, numSegments);
trajectory.velocityDeg = stitch_segments(velCell, numSegments);
trajectory.accelerationDeg = stitch_segments(accCell, numSegments);
trajectory.segmentTimes = segmentTimes;
trajectory.isFeasible = violationPenalty < 1e-9;
trajectory.violationPenalty = violationPenalty;
end

function stacked = stitch_segments(cellSeries, numSegments)
numJoints = numel(cellSeries);
stacked = [];
for jointIdx = 1:numJoints
    jointSeries = [];
    for seg = 1:numSegments
        values = cellSeries{jointIdx}{seg};
        if seg > 1
            values = values(2:end);
        end
        jointSeries = [jointSeries, values]; %#ok<AGROW>
    end
    stacked(jointIdx, :) = jointSeries; %#ok<AGROW>
end
end

function series = stitch_one_joint(valuesBySegment, numSegments)
series = [];
for seg = 1:numSegments
    values = valuesBySegment{seg};
    if seg > 1
        values = values(2:end);
    end
    series = [series, values]; %#ok<AGROW>
end
end
