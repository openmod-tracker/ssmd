function CINV = def_CINV(DM,SD,x)
% C matrix for inverter
grid_form = DM.grid_form;
ref = DM.ref;
Nnode = DM.Nnode;
delta = SD.delta(x);
cos_delta = cos(delta);
sin_delta = sin(delta);
CINV1= ([[0, 0, 0, 0, 0, 0, 0, 0, cos_delta, sin_delta];...
    [0, 0, 0, 0, 0, 0, 0, 0, -sin_delta, cos_delta]]);
if x == ref
    CINV1=([[ 0, 0, 0, 0, 0, 0, 0, 0, 1, 0];...
        [0, 0, 0, 0, 0, 0, 0, 0, 0, 1]]);
end
if grid_form(x)==1
    CINV1 = [zeros(2,1),CINV1];
    CINV = zeros(2*Nnode,11);
    CINV(2*(x-1)+1:2*x,:) = CINV1;
else
    CINV = zeros(2*Nnode,10);
    CINV(2*(x-1)+1:2*x,:) = CINV1;
end
end