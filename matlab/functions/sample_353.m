function [timeCell, qCell, qdCell, qddCell] = sample_353(coeffs, tSeg, samplePerSegment)
timeCell = cell(1, 3);
qCell = cell(1, 3);
qdCell = cell(1, 3);
qddCell = cell(1, 3);

segments = {coeffs.seg1, coeffs.seg2, coeffs.seg3};
orders = [3, 5, 3];

for idx = 1:3
    t = linspace(0, tSeg(idx), samplePerSegment);
    c = segments{idx};
    order = orders(idx);
    [q, qd, qdd] = eval_poly(c, order, t);
    timeCell{idx} = t;
    qCell{idx} = q;
    qdCell{idx} = qd;
    qddCell{idx} = qdd;
end
end

function [q, qd, qdd] = eval_poly(c, order, t)
if order == 3
    a3 = c(1); a2 = c(2); a1 = c(3); a0 = c(4);
    q = a3*t.^3 + a2*t.^2 + a1*t + a0;
    qd = 3*a3*t.^2 + 2*a2*t + a1;
    qdd = 6*a3*t + 2*a2;
else
    a5 = c(1); a4 = c(2); a3 = c(3); a2 = c(4); a1 = c(5); a0 = c(6);
    q = a5*t.^5 + a4*t.^4 + a3*t.^3 + a2*t.^2 + a1*t + a0;
    qd = 5*a5*t.^4 + 4*a4*t.^3 + 3*a3*t.^2 + 2*a2*t + a1;
    qdd = 20*a5*t.^3 + 12*a4*t.^2 + 6*a3*t + 2*a2;
end
end
