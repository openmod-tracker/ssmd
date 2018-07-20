function BLOAD = def_BLOAD(DM,x)
% B matrix of RL loads
BLOAD1=([[-(2*DM.f*pi*(1 - DM.PF(x)^2)^(1/2))/DM.PF(x), 0];...
    [0, -(2*DM.f*pi*(1 - DM.PF(x)^2)^(1/2))/DM.PF(x)]]);
BLOAD = zeros(2,2*DM.Nnode);
BLOAD(:,2*(x-1)+1:2*x) = BLOAD1;
end