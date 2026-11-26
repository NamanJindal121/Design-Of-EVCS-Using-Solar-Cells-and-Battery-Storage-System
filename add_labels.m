%% ADD_LABELS  Name signals, rename display blocks and label all scopes.
% Run this ONCE (click Run). It only changes names, titles, legends and
% axis labels - no parameters - so simulation results are unchanged.
% Safe to run again: blocks already renamed are found by their new name.
clc; disp('Adding labels to both models...');
cd(fileparts(mfilename('fullpath')));

%% ===== Model A: BlockDiagram (rule-based EMS, units W, time in s) =====
A = 'BlockDiagram';
load_system(A);

% PV Subsystem
nameSignal(blk(A, 'PV Subsystem/P_PV_in'), 1, 'PV power [W]');
labelScope(blk(A, 'PV Subsystem/Scope', 'PV Subsystem/PV power'), ...
    'Solar PV output', 'Power (W)', false, true);
renameBlk(A, 'PV Subsystem/Scope', 'PV power');

% EV Load Subsystem
nameSignal(blk(A, 'EV Load Subsystem/Max'), 1, 'EV charging power [W]');
labelScope(blk(A, 'EV Load Subsystem/P_ev_actual'), ...
    'EV charging power actually delivered', 'Power (W)', false, true);

% Battery Subsystem
nameSignal(blk(A, 'Battery Subsystem/Saturation'), 1, 'Battery power [W] (+discharge, -charge)');
nameSignal(blk(A, ['Battery Subsystem/Discrete-Time' newline 'Integrator']), 1, 'SOC');
labelScope(blk(A, 'Battery Subsystem/Scope', 'Battery Subsystem/Battery power'), ...
    'Battery power (+ discharge, - charge)', 'Power (W)', false, true);
labelScope(blk(A, 'Battery Subsystem/Scope1', 'Battery Subsystem/State of charge'), ...
    'Battery state of charge (limits 0.2 - 0.9)', 'SOC (0-1)', false, true);
renameBlk(A, 'Battery Subsystem/Scope',  'Battery power');
renameBlk(A, 'Battery Subsystem/Scope1', 'State of charge');

% Grid Subsystem
nameSignal(blk(A, 'Grid Subsystem/Grid Limit'), 1, 'Grid power [W] (+import, -export)');
labelScope(blk(A, 'Grid Subsystem/Scope1', 'Grid Subsystem/Grid power'), ...
    'Grid power (+ import, - export)', 'Power (W)', false, true);
renameBlk(A, 'Grid Subsystem/Scope1', 'Grid power');

save_system(A);
disp(['  ' A ' labelled and saved.']);

%% ===== Model B: Smart charging / V2G (units kW, time in MINUTES) =====
B = 'EV_Project_modified_diff_model';
load_system(B);

% Remove leading spaces from block names
renameBlk(B, ' BMS', 'BMS');
renameBlk(B, ' Price Signal', 'Price Signal');
renameBlk(B, ' Solar Plant', 'Solar Plant');
renameBlk(B, 'MATLAB Function', 'Load Forecast');
renameBlk(B, 'Step', 'Heatwave +15C at noon');

% Signal names (these become the legend entries)
nameSignal(blk(B, 'Solar Plant'),   1, 'Solar power [kW]');
nameSignal(blk(B, 'Load Forecast'), 1, 'EV load (forecast) [kW]');
nameSignal(blk(B, 'Sum1'),          1, 'Net load (load - solar) [kW]');
nameSignal(blk(B, 'Sum2'),          1, 'Grid power [kW]');
nameSignal(blk(B, 'BMS'),           1, 'Battery power [kW]');
nameSignal(blk(B, 'Price Signal'),  1, 'Price [$/kWh]');
nameSignal(blk(B, 'Saturation'),    1, 'Battery energy [kWh]');
nameSignal(blk(B, 'Gain'),          1, 'Solar energy [kWh]');
nameSignal(blk(B, 'Gain1'),         1, 'V2G revenue [$]');
nameSignal(blk(B, 'Gain2'),         1, 'CO2 avoided [kg]');

% Scopes
labelScope(blk(B, 'duck plots'), ...
    'Duck curve: EV load, solar, net load and grid (x-axis = minutes)', 'Power (kW)', true, false);
labelScope(blk(B, 'Scope', 'Predicted EV load'), ...
    'Predicted EV charging load (x-axis = minutes)', 'Power (kW)', false, false);
labelScope(blk(B, 'Scope1', 'Battery energy'), ...
    'Battery stored energy (x-axis = minutes)', 'Energy (kWh)', false, false);
renameBlk(B, 'Scope',  'Predicted EV load');
renameBlk(B, 'Scope1', 'Battery energy');

% Displays
renameBlk(B, 'Display',     'Solar energy (kWh)');
renameBlk(B, 'V2G Revenue', 'V2G Revenue ($)');
renameBlk(B, 'CO2 avoided', 'CO2 avoided (kg)');

save_system(B);
disp(['  ' B ' labelled and saved.']);
disp('Done. Open the models to see the new labels.');

%% ===== Helper functions =====
function h = blk(sys, varargin)
% Return the handle of the first path that exists (old name, then new name).
    h = -1;
    for k = 1:numel(varargin)
        h = getSimulinkBlockHandle([sys '/' varargin{k}]);
        if h ~= -1, return; end
    end
    warning('Block not found: %s/%s', sys, varargin{1});
end

function nameSignal(h, port, name)
% Name the signal line leaving output port PORT of block H.
    if h == -1, return; end
    ph = get_param(h, 'PortHandles');
    lh = get_param(ph.Outport(port), 'Line');
    if lh ~= -1, set_param(lh, 'Name', name); end
end

function labelScope(h, ttl, ylab, showLegend, timeInHours)
% Set title, Y label, legend and grid on a Scope block.
    if h == -1, return; end
    try
        cfg = get_param(h, 'ScopeConfiguration');
        cfg.Title = ttl;
        cfg.YLabel = ylab;
        cfg.ShowLegend = showLegend;
        cfg.ShowGrid = true;
    catch err
        warning('Could not label scope %s: %s', getfullname(h), err.message);
    end
    if timeInHours   % Model A runs in seconds; show the axis in hours
        try
            cfg.TimeUnits = 'Hours';
        catch
            % older/newer releases may not support this property - skip
        end
    end
end

function renameBlk(sys, oldName, newName)
% Rename a block if it still has its old name.
    h = getSimulinkBlockHandle([sys '/' oldName]);
    if h ~= -1, set_param(h, 'Name', newName); end
end
