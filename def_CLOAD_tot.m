function CLOAD_tot = def_CLOAD_tot (CLOAD,DM)
% C matrix of all loads combined
CLOAD_tot =[];
for x = 1 : length(DM.plac_load)
    if DM.plac_load(x)==1
        CLOAD_tot = [CLOAD_tot,CLOAD(x).CLOAD];
    end
end
end