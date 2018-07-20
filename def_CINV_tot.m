function CINV_tot = def_CINV_tot(CINV,DM)
% C matrix of all inverters combined
CINV_tot = [];
for x = DM.ref : DM.inv_count
    CINV_tot = [CINV_tot,CINV(x).CINV];
end
end