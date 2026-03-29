# Design of EVCS Using Solar Cells and Battery Storage System.

## Overview
This repository contains the MATLAB and Simulink models for a grid-connected Hybrid Electric Vehicle Charging Station (EVCS). The proposed infrastructure integrates a 45 kWp Solar PV array and a Battery Energy Storage System (BESS) designed to serve a daily load of approximately 20 vehicles. 

The project features two primary simulation environments: a Rule-Based Energy Management System (EMS) for daily operational resilience, and a Smart Charging/V2G model for economic optimization.

## Key Features
* **Rule-Based Energy Management:** A centralized controller that dynamically routes power. It prioritizes solar generation to meet EV demand, uses the battery to store excess solar or supply deficit power, and relies on the utility grid only as a last resort.

* **Smart Charging & V2G Optimization:** A separate simulation evaluates the economic viability of the station using dynamic electricity pricing.It calculates Vehicle-to-Grid (V2G) revenue by exporting battery power during peak price hours.

* **Environmental Load Forecasting:** Integrates a time and temperature-based prediction model (including simulated heatwaves) to forecast realistic EV charging demands.

* **Scalable Sizing Analysis:** Demonstrates the trade-off between grid autonomy and profitability.While a 400 kWh battery ensures complete grid independence, our optimization loop identifies a 120 kWh capacity as the most economically viable size for maximum daily profit.

## Station Specifications
The modeled physical station complies with BIS and CEA standards and includes:
* **Solar Array:** 83 Monocrystalline panels (550 W each).
* **Inverter:** 50 kW 3-phase Hybrid String Inverter with MPPT.
* **Charging Terminals:** 4x Level 2 (7.4 kW, Type 2)
  * 2x DC Fast (60 kW, CCS2)
  * 1x DC Superfast (120 kW, CCS2)
  * 2x Bharat AC-001 (3.3 kW, IEC 60309)

## Simulink Architecture

<img width="826" height="739" alt="image" src="https://github.com/user-attachments/assets/5b76dcfc-1181-463e-ab79-66ebcfe8ffac" />

The main EMS model is divided into five core subsystems:
1. **PV Subsystem:** Uses a sine-wave approximation to simulate daily solar irradiance. 
2. **EV Load Subsystem:** Models user demand profiles utilizing a feedback loop limited by the main controller.
3. **Battery Subsystem:** Implements coulomb counting via a discrete-time integrator to track State of Charge (SOC), strictly maintained between 20% and 90%.
4. **Grid Subsystem:** Facilitates bidirectional power flow, applying saturation limits to simulate real-world transformer ratings.
5. **EMS Controller:** The logic center coordinating power distribution among the other four subsystems.

## Prerequisites
* MATLAB (R2025a or later)
* Simulink

## How to Run
1. Clone the repository to your local machine.
2. Open MATLAB and navigate to the project directory.
3. To test standard operation, open the Hybrid EVCS System Model.
4. To test economic optimization, open the Smart EV Charging System model and run the associated initialization scripts to load temperature and pricing arrays.
5. Execute the simulation to view power routing, grid dependency, and SOC graphs in the Scope blocks.

