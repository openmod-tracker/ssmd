function BLOAD_tot = def_BLOAD_tot (BLOAD,DM)
% B matrix of all loads combined
BLOAD_tot = [];
if sum(DM.plac_load)>0
    for x = 1 : length(DM.plac_load)
        if DM.plac_load(x)==1
            BLOAD_tot = [BLOAD_tot;BLOAD(x).BLOAD];
        end
    end
end
end