function params = robot_params_er7900()
params.name = "ER7-900";
params.axes = 6;
params.reachMm = 911;
params.payloadKg = 7;
params.repeatabilityMm = 0.03;

params.jointPositionMinDeg = [-170, -135, -75, -190, -120, -360];
params.jointPositionMaxDeg = [ 170,  100, 200,  190,  120,  360];
params.jointVelocityMaxDeg = [300, 255, 320, 450, 450, 720];

% The manufacturer manual used here does not provide explicit joint acceleration
% limits. These conservative engineering placeholders should be replaced once
% controller data or measured limits are available.
params.jointAccelerationMaxDeg = 2.5 .* params.jointVelocityMaxDeg;
end
