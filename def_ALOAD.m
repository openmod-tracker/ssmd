function ALOAD = def_ALOAD(DM,x)
% A matrix for loads
ALOAD = ([[-(2*DM.f*pi*(1 - DM.PF(x)^2)^(1/2))/DM.PF(x), 2*DM.f*pi];...
    [-2*DM.f*pi, -(2*DM.f*pi*(1 - DM.PF(x)^2)^(1/2))/DM.PF(x)]]);
end
