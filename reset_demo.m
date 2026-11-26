%% RESET_DEMO  Return MATLAB to a clean state between demo runs.
% Closes every Simulink model WITHOUT saving, closes all figures and
% clears the workspace. Files on disk are not touched.
bdclose('all');   % close all models, discard unsaved changes
close all;        % close figure windows (e.g. optimiser plot)
clear; clc;
disp('Reset done. Start again with evcs_parameters.m or setup_project.m.');
