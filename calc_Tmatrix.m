function Tmatrix1 = calc_Tmatrix(Atot,time_delta)
% calculate the transition state matrix
At_delta = Atot*time_delta;
Tmatrix1 = expm(At_delta);
end