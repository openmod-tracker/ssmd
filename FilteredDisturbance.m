function [d] = FilteredDisturbance(DM,VS,Nt)
Gx = 0;
if sum(DM.grid_supp_PV)>0
    Gx = 1;
end
d = zeros(2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ),floor(Nt));

for z = 1 : Nt
    if DM.PCC == 1
        d(1,z) = DM.Eod*(sqrt(VS.var_disturbance_relative(1,1))*randn(1));
        d(2,z) = DM.Eoq*(sqrt(VS.var_disturbance_relative(2,2))*randn(1));
    end
    if Gx == 1
        d(2*DM.PCC+Gx,z) = DM.G*(sqrt(VS.var_disturbance_relative(2*DM.PCC+1,2*DM.PCC+1))*randn(1));
    end
    if sum(DM.grid_supp_PQ)>0
        for x = 1 : DM.Nnode
            if DM.grid_supp_PQ(x)==1
                d(2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ(1:x-1)) +1 ,z) = DM.P_obj(x)*(sqrt(VS.var_disturbance_relative(2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ(1:x-1)) +1,2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ(1:x-1)) +1))*randn(1));
                d(2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ(1:x-1)) +2 ,z) = DM.Q_obj(x)*(sqrt(VS.var_disturbance_relative(2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ(1:x-1)) +2,2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ(1:x-1)) +2))*randn(1));
            end
        end
    end
end
end

