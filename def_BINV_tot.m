function BINV_tot = def_BINV_tot (BINV,DM)
% B matrix of all inverters combined
BINV_tot = [];
for x = DM.ref : DM.inv_count
    BINV_tot = [BINV_tot;BINV(x).BINV];
end
end