# Binary Distillation Column Design – Water and Acetic Acid

## Description
MATLAB-based modeling and design of a binary distillation column for separating a water–acetic acid mixture. The program calculates vapor-liquid equilibrium (VLE), operating conditions and the theoretical number of separation stages required to achieve specified product purities.

## Methodology
- Calculation of vapor-liquid equilibrium using modified Raoult's law and activity coefficients.
- Implementation of the NRTL thermodynamic model to estimate non-ideal liquid-phase behavior.
- Calculation and polynomial regression of the equilibrium (X-Y) curve.
- Determination of the minimum reflux ratio and operating conditions.
- Application of the McCabe-Thiele method to determine the theoretical separation stages.
- Calculation of internal liquid and vapor flow rates.
- Estimation of the column height based on the equivalent height per stage.

## Results
The script provides:
- Vapor-liquid equilibrium diagrams.
- Rectifying and stripping operating lines.
- Feed line and pinch point.
- Graphical representation of theoretical separation stages.
- Estimated number of theoretical stages and column height.
- Distillate and bottom product compositions.
- Internal liquid and vapor flow rates.

## Main Inputs
- Feed molar flow rate.
- Water mole fraction in the feed.
- Desired distillate and bottom product purities.
- Operating pressure.
- Feed thermal condition (q).
- Reflux ratio.

## Tools & Concepts
- MATLAB
- Numerical methods (`fzero`, `polyfit`, `polyval`, `roots`)
- VLE thermodynamics
- NRTL activity coefficient model
- Modified Raoult's law
- McCabe-Thiele method
- Distillation column design

## Additional Notes
The model uses selected thermodynamic parameters and design assumptions. Some input values and model parameters may require further validation and refinement. The calculated results should therefore be considered preliminary.
