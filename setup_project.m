%% MASTER SETUP SCRIPT
% Run this ONCE before opening Simulink.
clearvars; clc; disp('Initializing Project...');
rng(1); % fixed random seed -> same data & results every run

%% STEP 1: Create the Weather Data (Excel)
% Simulate a 24-hour day (0 to 1440 minutes)
Time_Min = (0:1:1440)'; 
Hour_Dec = Time_Min / 60; % Convert to Hours (0-24)

% Simulate Temperature: Peak at 2 PM (Hour 14)
Temp_Profile = 20 + 15*sin((Time_Min-480)/1440 * pi); 
% Add realistic sensor noise
Temp_Final = Temp_Profile + randn(length(Time_Min), 1)*0.5;

% Save to Excel for Simulink to read
% Columns: [Time, Hour, Temp]
T = table(Time_Min, Hour_Dec, Temp_Final, 'VariableNames', {'Time', 'Hour', 'Temp'});
if isfile('EV_Data.xlsx')
    delete('EV_Data.xlsx'); % Delete old file if exists
end
writetable(T, 'EV_Data.xlsx');
disp('Data File Created: EV_Data.xlsx');

%% STEP 2: Train the AI Model (The Weights)
% Generate 1000 random historical points to teach the AI
h_train = rand(1000, 1) * 24;      
t_train = 20 + randn(1000, 1) * 5; 

% The "Ground Truth" Equation (What real life looks like)
% Load = 40 - 0.2*(Hour-14)^2 + 0.5*Temp
Ideal_Load = 40 - 0.25 * (h_train - 14).^2 + (0.5 * t_train);
Load_Train = Ideal_Load + randn(1000,1); % Add noise
Load_Train(Load_Train < 0) = 0; % No negative power

% TRAIN: Solve for weights [Bias, Hour, Hour^2, Temp]
X_Matrix = [ones(1000,1), h_train, h_train.^2, t_train]; 
weights = X_Matrix \ Load_Train;

disp('AI Model Trained. Variable "weights" is ready.');
disp('-----------------------------------------------');
disp('READY! You can now open and run your Simulink model.');

%% STEP 3: Default battery size for running the Smart model directly
% (batter_size_optimiser.m overrides this for each size it tests)
Bat_Size = 120; % [kWh]
disp('Bat_Size = 120 kWh set.');
