clear; clc;


Ts = 300;
T_total = 86400; 
time_vec = (0:Ts:T_total)'; 


E_batt_kWh = 400;         
E_batt_nom = E_batt_kWh * 1000 * 3600; 
soc_init = 0.20;          

soc_min = 0.20; soc_max = 0.90;
eta_rt = 0.90; eta_ch = sqrt(eta_rt); eta_dis = sqrt(eta_rt);   
P_batt_ch_max = 100e3; P_batt_dis_max = 100e3;   


P_pv_rated = 0; 

PV.time = time_vec;
PV.signals.values = zeros(size(time_vec));
PV.signals.dimensions = 1;


P_ev_rated_total = 280e3; 
P_ev_raw = zeros(size(time_vec));
idx_peak = (time_vec >= 18*3600) & (time_vec <= 21*3600);
P_ev_raw(idx_peak) = 7e3; 

EV.time = time_vec;
EV.signals.values = P_ev_raw;
EV.signals.dimensions = 1;


P_grid_max_import = 280e3; 
P_grid_max_export = 280e3; 

disp('Test 2 Ready');