# [cite_start]Design of EVCS Using Solar Cells and Battery Storage System [cite: 3]

## Overview
[cite_start]This repository contains the MATLAB and Simulink models for a grid-connected Hybrid Electric Vehicle Charging Station (EVCS), specifically tailored for the BITS Pilani - Hyderabad Campus[cite: 14]. [cite_start]The proposed infrastructure integrates a 45 kWp Solar PV array and a Battery Energy Storage System (BESS) designed to serve a daily load of approximately 20 vehicles[cite: 15]. 

[cite_start]The project features two primary simulation environments: a Rule-Based Energy Management System (EMS) for daily operational resilience [cite: 16, 17][cite_start], and a Smart Charging/V2G model for economic optimization[cite: 18].

## Key Features
* **Rule-Based Energy Management:** A centralized controller that dynamically routes power. [cite_start]It prioritizes solar generation to meet EV demand, uses the battery to store excess solar or supply deficit power, and relies on the utility grid only as a last resort[cite: 163, 164, 165].
* **Smart Charging & V2G Optimization:** A separate simulation evaluates the economic viability of the station using dynamic electricity pricing. [cite_start]It calculates Vehicle-to-Grid (V2G) revenue by exporting battery power during peak price hours[cite: 241, 245, 246].
* [cite_start]**Environmental Load Forecasting:** Integrates a time and temperature-based prediction model (including simulated heatwaves) to forecast realistic EV charging demands[cite: 221, 222, 224].
* **Scalable Sizing Analysis:** Demonstrates the trade-off between grid autonomy and profitability. [cite_start]While a 400 kWh battery ensures complete grid independence, our optimization loop identifies a 120 kWh capacity as the most economically viable size for maximum daily profit[cite: 279, 284].

## Station Specifications
[cite_start]The modeled physical station complies with BIS and CEA standards and includes[cite: 14]:
* [cite_start]**Solar Array:** 83 Monocrystalline panels (550 W each)[cite: 70].
* [cite_start]**Inverter:** 50 kW 3-phase Hybrid String Inverter with MPPT[cite: 73].
* [cite_start]**Charging Terminals:** * 4x Level 2 (7.4 kW, Type 2) [cite: 23]
  * [cite_start]2x DC Fast (60 kW, CCS2) [cite: 23]
  * [cite_start]1x DC Superfast (120 kW, CCS2) [cite: 23]
  * [cite_start]2x Bharat AC-001 (3.3 kW, IEC 60309) [cite: 23]

## Simulink Architecture
[cite_start]The main EMS model (`.slx`) is divided into five core subsystems[cite: 102]:
1. [cite_start]**PV Subsystem:** Uses a sine-wave approximation to simulate daily solar irradiance[cite: 106]. [cite_start](The Smart V2G model upgrades this with a Perturb and Observe MPPT algorithm [cite: 230]).
2. [cite_start]**EV Load Subsystem:** Models user demand profiles utilizing a feedback loop limited by the main controller[cite: 116, 117].
3. [cite_start]**Battery Subsystem:** Implements coulomb counting via a discrete-time integrator to track State of Charge (SOC), strictly maintained between 20% and 90%[cite: 138].
4. [cite_start]**Grid Subsystem:** Facilitates bidirectional power flow, applying saturation limits to simulate real-world transformer ratings[cite: 143, 144].
5. [cite_start]**EMS Controller:** The logic center coordinating power distribution among the other four subsystems[cite: 161].

## Prerequisites
* MATLAB (Include your version, e.g., R2023a)
* Simulink
* Simscape Electrical (if applicable to your blocks)

## How to Run
1. Clone the repository to your local machine.
2. Open MATLAB and navigate to the project directory.
3. To test standard operation, open the Hybrid EVCS System Model.
4. [cite_start]To test economic optimization, open the Smart EV Charging System model and run the associated initialization scripts to load temperature and pricing arrays[cite: 221].
5. Execute the simulation to view power routing, grid dependency, and SOC graphs in the Scope blocks.

## Authors
* Atul Kumar
* Rehaan Tahiliani
* Aadi Narayan Prakash
* Chandrapati Venkata Prajesh
* [cite_start]**Supervised by:** Dr. Pratyush Chakraborty [cite: 5, 7]
