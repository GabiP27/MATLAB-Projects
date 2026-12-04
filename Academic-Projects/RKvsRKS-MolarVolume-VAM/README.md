# Molar Volume Calculation – RK vs RKS Equations of State

## Description

MATLAB-based thermodynamic modeling project focused on calculating and comparing the molar volume of Vinyl Acetate Monomer (VAM) using the Redlich-Kwong (RK) and Redlich-Kwong-Soave (RKS) equations of state.

The program evaluates both thermodynamic models over a selected temperature range at constant pressure, using the Newton-Raphson method to solve the corresponding nonlinear equations.

## Methodology

- Implementation of the Redlich-Kwong (RK) equation of state.
- Implementation of the Redlich-Kwong-Soave (RKS) equation of state.
- Numerical solution using the Newton-Raphson method.
- Numerical approximation of derivatives using finite differences.
- Calculation of molar volume at different temperatures.
- Comparison of the predictions obtained from both equations of state.
- Identification of the temperature at which the maximum difference between the models occurs.

## Results

The script generates:
- Molar volume versus temperature profiles for RK and RKS.
- Graphical comparison of both thermodynamic models.
- Maximum absolute difference between predicted molar volumes.
- Temperature corresponding to the maximum deviation.

## Input Parameters

The user can define:
- Minimum and maximum operating temperatures.
- Operating pressure.
- Number of temperature points.
- Critical properties of VAM.
- Acentric factor.

## Tools & Concepts

- MATLAB
- Newton-Raphson method
- Numerical differentiation
- Redlich-Kwong equation of state (RK)
- Redlich-Kwong-Soave equation of state (RKS)
- Thermodynamic modeling
- Molar volume calculations
- Numerical convergence analysis

## Additional Notes

The results depend on the selected operating conditions, thermodynamic properties and numerical convergence settings. Both equations of state are evaluated under the same conditions to facilitate comparison.
