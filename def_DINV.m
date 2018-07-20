function DINV = def_DINV(DM,x)
%D matrix of inverter
Nnode = DM.Nnode;
rc = DM.rc(x); 
DINV = zeros(2*Nnode,2*Nnode);
DINV(2*(x-1)+1,2*(x-1)+1) = -rc ;
DINV(2*x,2*x) = -rc ;
end