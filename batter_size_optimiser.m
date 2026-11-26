%% BATTERY SIZING OPTIMIZER
% Goal: Find the battery size that makes the most money.
clearvars; clc;

% 1. Load the project basics
run('setup_project.m'); % Loads weights and weather data

% 2. Define the Experiment
sizes_to_test = 10:10:200; % Test batteries from 10kWh to 200kWh
net_profit = zeros(length(sizes_to_test), 1);

disp('Starting Optimization Loop... (This may take a minute)');

% 3. The Loop
for i = 1:length(sizes_to_test)
    
    % Set the specific size for this run
    Bat_Size = sizes_to_test(i);
    assignin('base', 'Bat_Size', Bat_Size); % Send variable to Workspace
    
    % Run the Simulation silently
    simOut = sim('EV_Project_modified_diff_model.slx');
    
    % Get the V2G Revenue from the simulation
    % Works whether To Workspace saves a timeseries or a plain array
    r = simOut.Profit_Result;
    if isa(r, 'timeseries'), r = r.Data; end
    daily_revenue = r(end);
    
    % COST CALCULATION (The Engineering Part)
    % A real battery costs ~$150 per kWh.
    % It lasts ~10 years (3650 days).
    % Daily Cost = (Size * 150) / 3650
    battery_cost_per_day = (Bat_Size * 150) / 3650;
    
    % Calculate Pure Profit (Revenue - Cost)
    net_profit(i) = daily_revenue - battery_cost_per_day;
    
    fprintf('Testing %d kWh Battery -> Revenue: $%.2f -> Net Profit: $%.2f\n', ...
        Bat_Size, daily_revenue, net_profit(i));
end

% 4. Find the Winner
[max_profit, index] = max(net_profit);
optimal_size = sizes_to_test(index);

% 5. Plot the Results
figure;
plot(sizes_to_test, net_profit, '-o', 'LineWidth', 2, 'MarkerFaceColor', 'r');
xlabel('Battery Size (kWh)');
ylabel('Daily Net Profit ($)');
title(['Optimization Result: Best Size is ', num2str(optimal_size), ' kWh']);
grid on;

disp('------------------------------------------------');
disp(['OPTIMAL BATTERY SIZE: ', num2str(optimal_size), ' kWh']);
disp(['MAX DAILY PROFIT: $', num2str(max_profit)]);