function [ Tmatrix,Forz_matrix,Dist_matrix] = calc_TDF(T,Atot,B_input,B_disturbance)
Tmatrix  = calc_Tmatrix(Atot,T);
Forz_matrix = calc_Forz_matrix(Tmatrix,Atot,B_input);
Dist_matrix = calc_Forz_matrix(Tmatrix,Atot,B_disturbance);
end

