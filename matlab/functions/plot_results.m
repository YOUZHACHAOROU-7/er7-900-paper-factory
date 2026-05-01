function plot_results(outputDir, resultPSO, resultGWO, resultIGWO, trajectory, params)
fig1 = figure("Color", "w");
plot(resultPSO.history, "LineWidth", 1.5); hold on;
plot(resultGWO.history, "LineWidth", 1.5);
plot(resultIGWO.history, "LineWidth", 1.8);
grid on;
xlabel("Iteration");
ylabel("Best fitness");
legend("PSO", "GWO", "IGWO", "Location", "northeast");
title("Optimizer convergence");
exportgraphics(fig1, fullfile(outputDir, "convergence.png"), "Resolution", 200);

fig2 = figure("Color", "w", "Position", [100 100 1200 900]);
t = trajectory.time;

subplot(3,1,1);
plot(t, trajectory.positionDeg.', "LineWidth", 1.2);
grid on;
ylabel("Position (deg)");
title("Joint position profiles");

subplot(3,1,2);
plot(t, trajectory.velocityDeg.', "LineWidth", 1.2); hold on;
for i = 1:params.axes
    yline(params.jointVelocityMaxDeg(i), "--");
    yline(-params.jointVelocityMaxDeg(i), "--");
end
grid on;
ylabel("Velocity (deg/s)");
title("Joint velocity profiles");

subplot(3,1,3);
plot(t, trajectory.accelerationDeg.', "LineWidth", 1.2); hold on;
for i = 1:params.axes
    yline(params.jointAccelerationMaxDeg(i), "--");
    yline(-params.jointAccelerationMaxDeg(i), "--");
end
grid on;
xlabel("Time (s)");
ylabel("Acceleration (deg/s^2)");
title("Joint acceleration profiles");
exportgraphics(fig2, fullfile(outputDir, "joint_profiles.png"), "Resolution", 200);
end
