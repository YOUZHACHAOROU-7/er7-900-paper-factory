function coeffs = solve_353_coeffs(qPts, tSeg)
t1 = tSeg(1);
t2 = tSeg(2);
t3 = tSeg(3);

% Unknown vector:
% [a13 a12 a11 a10 a25 a24 a23 a22 a21 a20 a33 a32 a31 a30]'
A = zeros(14, 14);
b = zeros(14, 1);

% Segment 1 start conditions
A(1, 4) = 1;                      b(1) = qPts(1); % q1(0) = q0
A(2, 3) = 1;                                      % q1'(0) = 0
A(3, 2) = 2;                                      % q1''(0) = 0

% Segment 1 end / point 1
A(4, 1:4) = [t1^3, t1^2, t1, 1];  b(4) = qPts(2); % q1(t1) = q1

% Segment 2 start / point 1
A(5, 10) = 1;                     b(5) = qPts(2); % q2(0) = q1

% Continuity at joint 1-2
A(6, 1:3) = [3*t1^2, 2*t1, 1];
A(6, 9) = -1;                                     % q1'(t1)=q2'(0)
A(7, 1:2) = [6*t1, 2];
A(7, 8) = -2;                                     % q1''(t1)=q2''(0)

% Segment 2 end / point 2
A(8, 5:10) = [t2^5, t2^4, t2^3, t2^2, t2, 1];
b(8) = qPts(3);                                   % q2(t2) = q2

% Segment 3 start / point 2
A(9, 14) = 1;                     b(9) = qPts(3); % q3(0) = q2

% Continuity at joint 2-3
A(10, 5:9) = [5*t2^4, 4*t2^3, 3*t2^2, 2*t2, 1];
A(10, 13) = -1;                                   % q2'(t2)=q3'(0)
A(11, 5:8) = [20*t2^3, 12*t2^2, 6*t2, 2];
A(11, 12) = -2;                                   % q2''(t2)=q3''(0)

% Segment 3 end / point 3
A(12, 11:14) = [t3^3, t3^2, t3, 1];
b(12) = qPts(4);                                  % q3(t3) = q3
A(13, 11:13) = [3*t3^2, 2*t3, 1];                % q3'(t3) = 0
A(14, 11:12) = [6*t3, 2];                        % q3''(t3) = 0

x = A \ b;
coeffs.seg1 = x(1:4).';
coeffs.seg2 = x(5:10).';
coeffs.seg3 = x(11:14).';
end
