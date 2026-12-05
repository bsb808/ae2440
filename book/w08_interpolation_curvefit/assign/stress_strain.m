%[text] # Stress-Strain: Nonlinear Regression with `nlinfit`
%[text] A tensile test stretches a metal specimen and records the stress (load per unit area) against the strain (elongation per unit length). At low stress the specimen is elastic and strain is proportional to stress. Beyond the yield point the metal deforms plastically and the strain grows much faster.
%[text] The Ramberg-Osgood equation is a standard model for this behavior. It gives the strain $\\epsilon$ as a function of the stress $\\sigma$,
%[text] $\\epsilon = \\frac{\\sigma}{E} + \\left(\\frac{\\sigma}{K}\\right)^n$
%[text] where $E$ is Young's modulus, $K$ is the strength coefficient and $n$ is the hardening exponent. The first term is the elastic strain and the second is the plastic strain.
%[text] In this exercise you find the values of $K$ and $n$ that best describe a set of measurements. The model is **nonlinear with respect to its parameters**: $n$ is an exponent, and $K$ is inside a power. `polyfit` cannot fit it. As with the battery discharge model in the lesson, this is a job for `nlinfit`.
%%
%[text] ## Data
%[text] The measured stress-strain pairs are:
% Strain (mm/mm)
strain_exp = [0, 0.002381, 0.003749, 0.005235, 0.007632, ...
    0.011446, 0.017385, 0.026405, 0.039776];
% Stress (MPa)
stress_exp = [0, 500, 550, 600, 660, 720, 780, 840, 900];
%[text] Plot the data, with markers only. By convention,  a stress-strain curve has strain on the horizontal axis;  and stress on the vertical axis.
figure
clf
plot(strain_exp, stress_exp, 'ro', "DisplayName","Data");
hold on
xlabel("Strain (mm/mm)")
ylabel("Stress (MPa)")
legend("show", Location="northwest")
grid on
%%
%[text] ## The Ramberg-Osgood Model
%[text] Young's modulus is known for this material,
%[text] $E = 210{,}000 \\:\\: \\text{MPa}$
%[text] which leaves two fit parameters, $K$ (in MPa) and $n$ (dimensionless).
%[text] Complete the local function so that it implements the model with the interface `nlinfit` expects: the first input is the vector of parameters, the second is the independent variable, and the output is the model's prediction. Here the independent variable is the stress and the prediction is the strain.
function strain = ROE_model(params, stress)
E = 210000;  % Young's modulus (MPa)
% Your code here.
end
%[text] Test the function with the nominal values $K = 1000$ MPa and $n = 5$. These double as the initial guess for the solver in the next section.
params0 = [1000, 5];
strain_guess = ROE_model(params0, stress_exp)
%[text] **Checkpoint.** With these values the model should return a strain of zero at zero stress and about 0.59 at 900 MPa.
%[text] Rhetorical question (RQ) : How does the prediction with the initial guess compare with the measured strain at 900 MPa?
%%
%[text] ## Fit with `nlinfit`
%[text] Call [`nlinfit`](https://www.mathworks.com/help/stats/nlinfit.html) with the data, a handle to the model function and the initial guess. Capture the additional outputs to get the mean squared error (MSE). Report the fitted $K$ and $n$ with units.
% Your code here.
%%
%[text] ## Plot the Fit
%[text] Evaluate the fitted model on a fine grid of stress values and overlay it on the data. Label the axes, with units, and show the MSE in the legend.
% Your code here.
%[text] RQ: Where does the model describe the data well, and where does it miss?

%[appendix]{"version":"1.0"}
%---
%[metadata:view]
%   data: {"layout":"inline"}
%---
