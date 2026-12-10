# Distillation Column Optimization – Parametric Analysis of Theoretical Stages

## Description

MATLAB-based modeling and parametric analysis of a binary distillation column for separating a water–acetic acid mixture.

The main objective is to investigate how different operating parameters affect the number of theoretical separation stages required to achieve the desired product purities.

The project evaluates the influence of reflux ratio, feed thermal condition, distillate purity and operating pressure on column performance.

## Methodology

- Calculation of vapor-liquid equilibrium (VLE) using modified Raoult's law and activity coefficients.
- Implementation of thermodynamic models to describe non-ideal liquid-phase behavior.
- Polynomial regression of the equilibrium X-Y curve.
- Application of the McCabe-Thiele method to calculate theoretical separation stages.
- Parametric analysis by varying selected operating conditions.
- Graphical representation of the relationship between operating parameters and the required number of stages.

## Parametric Studies

The project consists of four MATLAB scripts:

### 1. Reflux Ratio Analysis
**File:** `columna_agua_ac_etapas_reflujo.m`

Studies the effect of the reflux ratio on the number of theoretical stages.

- Varies the reflux ratio relative to the minimum reflux ratio.
- Evaluates the relationship between reflux ratio and separation stages.

### 2. Feed Thermal Condition Analysis
**File:** `columna_agua_ac_etapas_q.m`

Analyzes the influence of feed thermal condition (q) on the required number of stages.

- Varies q between 0.7 and 1.
- Evaluates how feed conditions affect column separation requirements.

### 3. Distillate Purity Analysis
**File:** `columna_agua_ac_etapas_pureza.m`

Investigates the influence of the desired distillate purity on the number of theoretical stages.

- Varies the distillate water mole fraction (xD).
- Evaluates the relationship between product purity and separation requirements.

### 4. Operating Pressure Analysis
**File:** `columna_agua_ac_etapas_presion.m`

Studies the effect of operating pressure on the number of theoretical stages.

- Varies the operating pressure from 1 to 10 bar.
- Evaluates the influence of pressure on vapor-liquid equilibrium and column performance.

## Results

Each script generates graphical representations showing the relationship between the investigated operating parameter and the calculated number of theoretical stages.

These results allow comparisons between operating conditions and help identify favorable conditions for reducing the number of stages.

## Tools & Concepts

- MATLAB
- Numerical methods (`fzero`, `polyfit`, `polyval`, `roots`)
- Vapor-liquid equilibrium (VLE)
- Activity coefficient models
- Modified Raoult's law
- McCabe-Thiele method
- Distillation column design
- Parametric analysis and process optimization

## Additional Notes

The simulations use selected thermodynamic parameters and design assumptions. The results are dependent on the accuracy of these parameters and the selected operating conditions.

The analysis focuses on theoretical separation stages and does not include a complete mechanical design of the distillation column.

## Results

### McCabe-Thiele diagram
![McCabe-Thiele](images/McCabeThiele_Agua_ac.png)

### Stages vs P for optimisation diagram
![Stages vs P](images/Optim_etapas_P.png)

### Stages vs purity for optimisation diagram
![Stages vs purity](images/Optim_etapas_pureza.png)

### Stages vs q for optimisation diagram
![Stages vs q](images/Optim_etapas_q.png)

### Stages vs r for optimisation diagram
![Stages vs r](images/Optim_etapas_r.png)

