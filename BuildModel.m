clc
clear all
close all
format longg

Nnodes = 10; % Paper model

%1 : get steady state initial conditions
%This functions bring the initial point of the simulation to the steady
%state value. It has to be run only the first time. You can regulate Ntime
%and time_delta to adjust the duration of the simulation.
name_save =  strcat('SimulationData_',num2str(Nnodes),'.mat');
try
    load(name_save)
catch
    % In Dynamic_Model you can modify the parameters of the grid, inverters
    % and loads
    [DM,SD] = Dynamic_Model( Nnodes); % DM: dynamic model, SD: status data, VS: variance status
    
    print_figure = 0; 
    time_delta = 1e-3; %time resolution of the test
    Ntime = 5*1e3; %number of time points to simulate
    unc_disturb_Eo1 = 0.00;unc_disturb_G1  = 0.00;unc_distur_PQ1 = 0.00;
    [VS] = calc_VS(DM,unc_disturb_Eo1,unc_disturb_G1,unc_distur_PQ1);
    [SD] = StatusRegime(Ntime,time_delta,DM,SD,VS,print_figure);
    save(name_save,'DM','SD','VS')
end

%2: Obtain Model
[Atot,B_input,B_disturbance,CLINE_tot] = calc_A_B_matrices(DM,SD);

%3: Obtain Eigenvalues
[eigA,t_cost,damp,pulse,part_fact,eig_index] = calc_eig(Atot);



