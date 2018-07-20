function Forz_matrix = calc_Forz_matrix(Tmatrix,Atot,B)
%Calculate the forcing matrix of the system
Forz_matrix = 0;
if size(B,2)>0
    %invAtot = inv(Atot);
    C = Atot\B;
    Forz_matrix = (Tmatrix - eye(size(Tmatrix,1))) * C;
end
end
