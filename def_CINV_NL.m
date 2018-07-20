function CINV = def_CINV_NL(DM,SD,x)
% C matrix inverter non-linear
ref = DM.ref;
Nnode = DM.Nnode;
delta = SD.delta(x);
vod = SD.vod(x);
voq = SD.voq(x);
CINV1= ([[voq*cos(delta) - vod*sin(delta), 0, 0, 0, 0, 0, 0, 0, 0, 0, cos(delta), sin(delta)];...
    [- vod*cos(delta) - voq*sin(delta), 0, 0, 0, 0, 0, 0, 0, 0, 0, -sin(delta), cos(delta)]]);
CINV = zeros(2*Nnode,12);
CINV(2*(x-1)+1:2*x,:) = CINV1;
if x == ref
    CINV1=([[0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0];...
        [0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1]]);
    CINV = zeros(2*Nnode,11);
    CINV(2*(x-1)+1:2*x,:) = CINV1;
end
end