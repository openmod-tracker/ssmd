function CLOAD = def_CLOAD(DM,SD,x)
% C matrix of RL loads
CLOAD1 = ([...
    [-SD.V0(x)^2/DM.Pg(x), 0];...
    [0, -SD.V0(x)^2/DM.Pg(x)]]);
CLOAD = zeros(2*DM.Nnode,2);
CLOAD(2*(x-1)+1:2*x,:) = CLOAD1;
end