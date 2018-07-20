function [d] = create_disturbance(DM,VS)

Gx = 0; d = 0;  
inv_count = find(DM.grid_supp+DM.grid_form,1,'last');
if (DM.PCC == 1) || sum(DM.grid_supp)>0
    if DM.PCC == 1
        d(1,1) = DM.Eod*(sqrt(VS.var_disturbance_relative(1,1))*randn(1));
        d(2,1) = DM.Eoq*(sqrt(VS.var_disturbance_relative(2,2))*randn(1));
    end
    if sum(DM.grid_supp_PV)>0
        Gx = 1;
        d(2*DM.PCC+Gx,1) = DM.G*(sqrt(VS.var_disturbance_relative(2*DM.PCC+1,2*DM.PCC+1))*randn(1));
    end
    if sum(DM.grid_supp_PQ)>0
        for x = 1 : DM.Nnode
            if DM.grid_supp_PQ(x)==1
                d(2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ(1:x-1)) +1 ,1) = DM.P_obj(x)*(sqrt(VS.var_disturbance_relative(2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ(1:x-1)) +1,2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ(1:x-1)) +1))*randn(1));
                d(2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ(1:x-1)) +2 ,1) = DM.Q_obj(x)*(sqrt(VS.var_disturbance_relative(2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ(1:x-1)) +2,2*DM.PCC + Gx + 2*sum(DM.grid_supp_PQ(1:x-1)) +2))*randn(1));
            end
        end
    end
else
    d = 0;
end
end

