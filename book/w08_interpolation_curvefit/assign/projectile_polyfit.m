%[text] # Projectile Trajectory: Linear Regression with a Quadratic Model
%[text] A small rocket was launched vertically from a 1.5 m launch tower and tracked by a noisy radar for six seconds. The altitude, in meters, was sampled every half second.
%[text] Newtonian physics says the trajectory should follow
%[text] $y(t) = y\_0 + v\_0 \\, t - \\frac{1}{2} g \\, t^2$
%[text] This physical model is
%[text] - quadratic (nonlinear) with respect to time, and
%[text] - linear with respect to its three parameters: the initial altitude $y\_0$, the initial vertical velocity $v\_0$ and the gravitational acceleration $g$. \
%[text] You will fit the data with a second-order polynomial using `polyfit`, then interpret the three coefficients it returns as the three physical parameters $y\_0$, $v\_0$ and $g$.
%[text] This is the same machinery as the quadratic example in the lesson, but here the polynomial coincides with the physics, so the coefficients carry units and physical meaning.
%%
%[text] ## 1. Data
%[text] The measurements are given as two arrays:
% Time (s)
tt = [0.0, 0.5, 1.0, 1.5, 2.0, 2.5, 3.0, 3.5, 4.0, 4.5, 5.0, 5.5, 6.0];
% Measured altitude (m)
yy = [3.054, 14.393, 27.288, 34.025, 43.577, 43.606, 45.362, ...
    44.681, 36.911, 40.277, 29.650, 16.890, 7.341];
%[text] Plot the data before fitting.  Plot the timeseries with label and units.  Use markers only, since these are discrete measurements.
% Your code here.
%%
%[text] ## 2. Fit a Quadratic with `polyfit`
%[text] Use `polyfit` with order $n = 2$. Request the second output to get the goodness of fit, $R^2$, and report it with `fprintf`.
% Your code here.
%[text] MATLAB returns the coefficients in descending order of power, so
%[text] $y(t) \\approx p(1) \\, t^2 + p(2) \\, t + p(3)$
%%
%[text] ## 3. Interpret the Coefficients as Physics
%[text] Match the fitted polynomial to the physical model
%[text] $y(t) = y\_0 + v\_0 \\, t - \\frac{1}{2} g \\, t^2$
%[text] term by term:
%[text] - $y\_0$, the initial altitude (m)
%[text] - $v\_0$, the initial vertical velocity (m/s)
%[text] - $g$, the gravitational acceleration (m/s^2) \
%[text] Use `fprintf` to report the values of these physical parameters, with units.
% Your code here.
%[text] Rhetorical Question: Are the recovered values physically reasonable? Compare $y\_0$ with the height of the launch tower and $g$ with the standard value.
%%
%[text] ## 4. Plot the Fit
%[text] Overlay the fitted polynomial, evaluated on a fine time grid, on the measured data. Show $R^2$ in the legend.
% Your code here.
%%
%[text] ## 5. Use the Model
%[text] A fitted model can answer questions the raw samples cannot. Use the fitted parameters to estimate the time at which the rocket reaches its peak altitude, where the velocity $v\_0 - g \\, t$ is zero, and the peak altitude itself.
% Your code here.
%[text] Rhetorical Question: How does the peak altitude from the model compare with the largest measured altitude? Which would you report, and why?
%%
%[text] ## Notes
%[text] - This was linear regression with a mechanistic (physics-derived) model. The parabolic form came from Newtonian kinematics, the model is linear with respect to its parameters $y\_0$, $v\_0$ and $g$, and the error metric was the sum of squared residuals. That combination is the closed-form, one-shot linear-algebra fit that `polyfit` is built around.
%[text] - The coefficients are reportable physical quantities (with engineering units) because the model came from physics. If we had picked the parabola only for convenience (curve fitting in the empirical sense), the same numbers would come out of `polyfit`, but they would not mean anything beyond "the quadratic that bends through the data".
%[text] - The recovered $g$ should be within several percent of 9.81 m/s^2. If it is far off, the problem is in the data (noise, missing samples near the apex) and not in `polyfit`. The optimization itself is exact: a model that is linear with respect to its parameters, with a squared-error metric, has a closed-form solution with no iteration. \

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline"}
%---
