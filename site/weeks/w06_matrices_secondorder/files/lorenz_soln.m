%[text] # Lorenz System
%[text] The Lorenz system is a model of convection in the atmosphere. Its solutions are chaotic: small changes in the initial conditions give large differences in the solution.
%[text] ## Model
%[text] The three coupled first-order differential equations are
%[text] $\\dot{x} = \\sigma (y - x), \\qquad \\dot{y} = x (\\rho - z) - y, \\qquad \\dot{z} = x y - \\beta z$
%[text] with the parameters $\\sigma = 10$, $\\beta = 8/3$ and $\\rho = 28$.
%[text] The state vector is
%[text] $\\mathbf{v}(t) = \\left\\{ \\matrix{x(t) \\cr y(t) \\cr z(t)} \\right\\}$
%[text] and the state-space form, $\\dot{\\mathbf{v}}(t) = \\mathbf{f}(\\mathbf{v}(t), t)$, is
%[text] $\\left\\{ \\matrix{\\dot{x} \\cr \\dot{y} \\cr \\dot{z}} \\right\\} = \\left\\{ \\matrix{\\sigma (y - x) \\cr x (\\rho - z) - y \\cr x y - \\beta z} \\right\\}$
%[text] The equations are already first order, so no new variables are needed. The order x, y, z chosen here is used everywhere below: in the rate function, the initial condition and the plots.
%%
%[text] ## Rate function
%[text] The rate function takes the time and the state vector and returns the three derivatives as a column vector.
function dvvdt = lorenz_rate(t, vv)
% Unpack the state vector
x = vv(1);
y = vv(2);
z = vv(3);
% Parameters
sigma = 10;
beta = 8/3;
rho = 28;
% Derivatives, packed as a column vector in the same order as the state
dxdt = sigma*(y - x);
dydt = x*(rho - z) - y;
dzdt = x*y - beta*z;
dvvdt = [dxdt; dydt; dzdt];
end
%[text] Test the function at $t = 0$ with $x = 1$, $y = 2$ and $z = 3$. By hand: $\\dot{x} = 10(2 - 1) = 10$, $\\dot{y} = 1(28 - 3) - 2 = 23$ and $\\dot{z} = (1)(2) - (8/3)(3) = -6$.
lorenz_rate(0, [1; 2; 3])
%[text] The output is shown here to compare with the hand calculation. Once the function checks out, end the line with a semicolon to suppress it.
%%
%[text] ## Solve with ode45
%[text] The initial condition is in the same order as the state vector. `ode45` accepts it as a row or a column; the rate function must return a column.
tspan = [0 30];
vv0 = [1; 2; 3];  % [x; y; z]
[tt, V] = ode45(@lorenz_rate, tspan, vv0);
%[text] `ode45` returns one row per time step and one column per element of the state vector.
size(tt)
size(V)
%%
%[text] ## Time series
%[text] First way: unpack the columns of the solution matrix into three vectors and plot each one with its own `plot` command. All three go on the same axes, with `hold on`, so that one legend labels them.
x = V(:,1);
y = V(:,2);
z = V(:,3);
figure
plot(tt, x)
hold on
plot(tt, y)
plot(tt, z)
hold off
xlabel('Time')
ylabel('State')
legend('x', 'y', 'z')
grid on
%[text] Second way: plot the time vector against the whole solution matrix. `plot` draws one line per column.
figure
plot(tt, V)
xlabel('Time')
ylabel('State')
legend('x', 'y', 'z')
grid on
%%
%[text] ## Trajectory in three dimensions
%[text] Plotting x, y and z against each other, with time left out, shows the butterfly shape. Rotate the figure to see both wings.
figure
plot3(x, y, z)
xlabel('x')
ylabel('y')
zlabel('z')
grid on

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline"}
%---
