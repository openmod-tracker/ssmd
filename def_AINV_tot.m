function AINV_tot = def_AINV_tot (AINV,DM)
% combined matrix of all inverters
AINV_tot = AINV(DM.ref).AINV;
for x = DM.ref+1 : DM.inv_count
    if DM.grid_form(x)~=0 || DM.grid_supp(x)~=0
        AINV_tot = blkdiag(AINV_tot,AINV(x).AINV);
    end
end
end