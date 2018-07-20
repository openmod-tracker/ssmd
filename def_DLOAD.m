function DLOAD = def_DLOAD(DM,SD,x)
DLOAD = zeros(2*DM.Nnode,2*DM.Nnode);
DLOAD(2*(x-1)+1,2*(x-1)+1) = -SD.V0(x)^2/DM.Pg(x);
DLOAD(2*x,2*x) = -SD.V0(x)^2/DM.Pg(x);
end
