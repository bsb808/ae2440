function [tt, yy] = euler(odefun, tspan, y0)
% EULER  Solve a first-order differential equation with Euler's method.
%   [TT, YY] = EULER(ODEFUN, TSPAN, Y0) steps the solution of y' = odefun(t, y)
%   from TSPAN(1) to TSPAN(2) in 100 equal steps, starting from Y0.
% Time step
dt = (tspan(2) - tspan(1))/100;
% Initial conditions
tt(1) = tspan(1);
yy(1) = y0;
% Loop for each time step
for i = 1:100
    r = odefun(tt(i), yy(i));    % Slope at the start of the step
    tt(i+1) = tt(i) + dt;
    yy(i+1) = yy(i) + r*dt;
end
end
