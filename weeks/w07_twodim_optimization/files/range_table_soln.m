%[text] # Reproducing a Naval Range Table: the 16-inch/50 Gun
%[text] Data from Bureau of Ordnance, Ordnance Pamphlet 770, Range Tables for the 16-inch/50 Caliber Gun, October 1941 (2700 lb projectile, initial velocity 2500 ft/s).
%[text] ## Range table data
%[text] Each row is one line of the table: 
%[text] 1. range in yards,
%[text] 2. angle of elevation in degrees
%[text] 3. and minutes,
%[text] 4. time of flight in seconds,
%[text] 5. striking velocity in ft/s and
%[text] 6. maximum ordinate in feet. \
rt = [ 5000   2  21.3    6.29   2279     158
    10000   5   2.9   13.24   2074     703
    25000  16   1.7   39.30   1632    6230
    35000  27  22.3   63.22   1556   16120
    42345  45   0.0   95.32   1686   36610];
range_yd = rt(:,1);           % Range from the table [yd]
elev = rt(:,2) + rt(:,3)/60;  % Angle of elevation - decimal degrees
tof = rt(:,4);                % Time of flight [s]
strikev = rt(:,5);            % Striking velocity [ft/s]
ymax = rt(:,6);               % Maximum ordinate [ft]
%%
%[text] ## Model
%[text] The shell moves in a vertical plane: $x$ is downrange distance and $y$ is height, both in feet, with time in seconds. Drag opposes the velocity and is proportional to the square of the speed:
%[text] $\\ddot{x} = -d\_p \\, \\dot{x} \\sqrt{\\dot{x}^2 + \\dot{y}^2}, \\qquad \\ddot{y} = -g - d\_p \\, \\dot{y} \\sqrt{\\dot{x}^2 + \\dot{y}^2}$
%[text] The state vector convention is
%[text] $\\mathbf{x}(t) = \\left\\{ \\matrix{x \\cr y \\cr v\_x \\cr v\_y} \\right\\}$
%[text] and the state-space form (the derivative of state is a function of the state and time) is
%[text] $\\dot{\\mathbf{x}} = \\left\\{ \\matrix{v\_x \\cr v\_y \\cr -d\_p \\, v\_x \\, v \\cr -g - d\_p \\, v\_y \\, v} \\right\\}, \\qquad v = \\sqrt{v\_x^2 + v\_y^2}$
%[text] Initial velocity \[ft/s\]
v0 = 2500;
%[text] Drag coefficient \[1/ft\]
dp = 5.81e-6;
%%
%[text] ## Rate function
%[text] The drag parameter is an input argument, so the same function covers every value of $d\_p$.
function dxxdt = shell_rate(~, xx, dp)
g = 32.2;
vx = xx(3);
vy = xx(4);
% Velocity magnitude
v = sqrt(vx^2 + vy^2);
% ODE
dxxdt = [vx;
    vy;
    -dp*vx*v;
    -g - dp*vy*v];
end
%[text] Verification test: consider a level shot, call the rate command and compare with the expected horizontal deceleration, $d\_p v\_0^2$.
init_rates = shell_rate(0, [0; 0; v0; 0], dp)

%[text] We would expect the following...
%[text] -  that the velocity in the x direction would be very close to the initial velocity \
expected = v0;
test_error = expected - init_rates(1)
%[text] - that the velocity in the y direction would be zero \
test_error = init_rates(2)
%[text] - that the acceleration in the x direction would be negative and of magnitude $d\_p v\_0^2$ \
expected = -dp*v0^2;
test_error = expected - init_rates(3)
%[text] - that the acceleration in the y direction would be negative and the magnitude $g\n$ \
expected = -32.2
test_error = expected - init_rates(4)
%%
%[text] ## One shot: the 25,000 yd row
%[text] . The elevation is converted from degrees to radians once, when the initial condition is set up.
%[text] To find the initial conditions, use the elevation angle to specify the x and y components of velocity.
theta = elev(3)*pi/180;
xx0 = [0; 0; v0*cos(theta); v0*sin(theta)];
%[text] An anonymous function wraps the rate function, fixing $d\_p$, so that `ode45` sees the two-argument form it expects
wrapped_rate = @(t, xx) shell_rate(t, xx, dp);
%[text] As a demonstration and a test, we can verify that the parameterized rate function and the anonymous function produce the same results for the initial conditions
test_error = wrapped_rate(0, xx0) - shell_rate(0, xx0, 5.81e-6)
%[text] The the solver, with the specified time span
[tt, X] = ode45(wrapped_rate, 0:0.01:120, xx0);
%[text] Find the index of the first y value that is below the level of the gun
ii = find(X(:,2) < 0, 1);
%[text] Unpack the solution matrix using the index
range_model = X(ii,1)/3                       % Note converting ft to yds
tof_model = tt(ii)                             % [s]
v_model = sqrt(X(ii,3)^2 + X(ii,4)^2)        % [ft/s]
ymax_model = max(X(:,2))                      % [ft]
%[text] **Solution:** 
%[text] - The table row is 25,000 yd, 39.30 s, 1632 ft/s and 6230 ft.
%[text] - The model gives 25,003 yd, 39.27 s, 1652 ft/s and 6232 ft.
%[text] - The range matches because $d\_p$ was chosen to match this row.
%[text] - The other three quantities were not fitted: the time of flight and maximum ordinate agree to within 0.1%, and the striking velocity is 1.2% high.
%[text] - Interpolating between the last sample above the level of the gun and the first sample below it gives 24,999 yd and 39.26 s; either answer is fine. \
%%
%[text] ## Reproduce the table
%[text] There are multiple ways to reproduce the processing above for the rest of the rows of the firing table.   Here we create a function to *encapsulate* the inputs and outputs
%[text] The steps above are collected in a function so they can be repeated for every row. It also returns the trajectory up to impact, for plotting.
function [R, T, V, Ymax, x_yd, y_ft] = fire_shell(rate, elev_deg)
    % Muzzle velocity [ft/s]
    v0 = 2500;                                  
    % Angle of elevation [rad]
    theta = elev_deg*pi/180;
    % Initial conditions
    xx0 = [0; 0; v0*cos(theta); v0*sin(theta)]; 
    % Solver call
    [tt, X] = ode45(rate, 0:0.01:120, xx0);
    % Find first sample below level of the gun
    ii = find(X(:,2) < 0, 1);                 
    % Return values
    R = X(ii,1)/3;                             % Range [yd]
    T = tt(ii);                                 % Time of flight [s]
    V = sqrt(X(ii,3)^2 + X(ii,4)^2);          % Striking velocity [ft/s]
    Ymax = max(X(:,2));                        % Maximum ordinate [ft]
    x_yd = X(1:ii,1)/3;                        % Trajectory up to impact
    y_ft = X(1:ii,2);
end
%[text] Fire at each tabulated elevation and store the results in vectors, one element for each row of the table. The trajectories are plotted as we go.
%[text] Pre-allocate storage
n = length(range_yd);
R_all = zeros(n, 1);      % Model range [yd]
T_all = zeros(n, 1);      % Model time of flight [s]
V_all = zeros(n, 1);      % Model striking velocity [ft/s]
Ymax_all = zeros(n, 1);   % Model maximum ordinate [ft]
%[text] Step through each solution and plot on the same axes.
figure
hold on
for k = 1:n
    [R_all(k), T_all(k), V_all(k), Ymax_all(k), x_yd, y_ft] = fire_shell(wrapped_rate, elev(k));
    plot(x_yd, y_ft)
end
hold off
legend('5,000 yd', '10,000 yd', '25,000 yd', '35,000 yd', '42,345 yd', 'Location', 'northwest')
xlabel('Downrange distance (yd)')
ylabel('Height (ft)')
title('Constant air density')
grid on
%[text] The error in range is model minus table, as a percentage of the table value, so a negative error means the model falls short.
err_all = 100*(R_all - range_yd)./range_yd;   
%[text] ### Display option 1: `fprintf`
%[text] This is the display the assignment asks for, using only tools from the course. 
fprintf('%7s %7s %7s | %6s %6s | %6s %6s | %7s %7s\n', 'Range', 'Model', 'Error', 'Time', 'Model', 'Vel', 'Model', 'Ymax', 'Model')
fprintf('%7s %7s %7s | %6s %6s | %6s %6s | %7s %7s\n', '(yd)', '(yd)', '(%)', '(s)', '(s)', '(ft/s)', '(ft/s)', '(ft)', '(ft)')
for k = 1:n
    fprintf('%7d %7.0f %7.2f | %6.2f %6.2f | %6d %6.0f | %7d %7.0f\n', range_yd(k), R_all(k), err_all(k), tof(k), T_all(k), strikev(k), V_all(k), ymax(k), Ymax_all(k))
end
%[text] ### Display option 2: a table
%[text] A `table` is a MATLAB data type. It holds columns of data, with a name for each column, and a live script displays it as a formatted grid. One statement replaces the `fprintf` statements above, with no format strings to get right. It is not required for the assignment; it is shown here as another option for displaying results.
comparison = table(range_yd, R_all, err_all, tof, T_all, strikev, V_all, ymax, Ymax_all, ...
    'VariableNames', {'Range_yd', 'Model_yd', 'Error_pct', 'Time_s', 'Model_s', 'Vel_fps', 'Model_fps', 'Ymax_ft', 'Model_ft'})
%[text] **Solution:** 
%[text] - From 5,000 to 25,000 yd the model reproduces the table to within 1% in range, and the time of flight, striking velocity and maximum ordinate agree closely. 
%[text] - Beyond that the model falls short: by 4% at 35,000 yd and by 14% at the maximum range, where it predicts 36,400 yd against the table's 42,345 yd. 
%[text] - The maximum ordinate shows why. The shots out to 25,000 yd stay within about 6,000 ft of the surface, but the longest climbs above 30,000 ft, where the air is much thinner than at sea level. 
%[text] - A constant drag parameter assumes the same air all the way, so it overestimates the drag on the high trajectories. \

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline"}
%---
