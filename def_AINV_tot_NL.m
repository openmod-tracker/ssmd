function AINV_tot = def_AINV_tot_NL (AINV,DM)
% combined matrix of all inverters - non linear
AINV_tot = AINV(DM.ref).AINV;
for x = DM.ref+1 : DM.inv_count
    if DM.grid_form(x)~=0 || DM.grid_supp(x)~=0
        AINV_tot = blkdiag(AINV_tot,AINV(x).AINV);
        if DM.grid_form(x)~=0 || DM.grid_supp(x) ~= 0
            AINV_tot( 12*(sum(DM.grid_supp(1:x-1)) + sum(DM.grid_form(1:x-1)))-1 + 1,1) =   DM.ki_PLL(DM.ref);
            AINV_tot( 12*(sum(DM.grid_supp(1:x-1)) + sum(DM.grid_form(1:x-1)))-1 + 1,10) = - DM.kp_PLL(DM.ref);
        end
    end
end
end