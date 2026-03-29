clear; clc;

Ts = 300;                 
T_total = 86400;          
time_vec = (0:Ts:T_total)'; 


E_batt_kWh = 400;         
E_batt_nom = E_batt_kWh * 1000 * 3600; 


soc_init = 0.50;    
soc_min = 0.20;          
soc_max = 0.90;           

eta_rt = 0.90;            
eta_ch = sqrt(eta_rt);    
eta_dis = sqrt(eta_rt);   

P_batt_ch_max = 100e3;   
P_batt_dis_max = 100e3;   


P_pv_rated = 45e3; 

day_center = 12 * 3600;   
day_width = 12 * 3600;    
irr_raw = sin((time_vec - (day_center - day_width/2)) * pi / day_width);
irr = max(0, irr_raw); 

PV.time = time_vec;
PV.signals.values = P_pv_rated .* irr;
PV.signals.dimensions = 1;


P_ev_rated_total = 280e3; 

% Eg: Load of 7kW from 6pm-9pm
P_ev_raw = zeros(size(time_vec));
idx_peak = (time_vec >= 18*3600) & (time_vec <= 21*3600);
P_ev_raw(idx_peak) = 7e3; 


EV.time = time_vec;
EV.signals.values = P_ev_raw;
EV.signals.dimensions = 1;

P_grid_max_import = 280e3; 
P_grid_max_export = 280e3; 

disp('Test 1 Ready');