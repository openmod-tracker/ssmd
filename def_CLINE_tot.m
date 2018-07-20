function CLINE_tot = def_CLINE_tot (CLINE,Nline)
% C matrix of all lines combined
CLINE_tot = [];
for x = 1 : Nline
    CLINE_tot = [CLINE_tot,CLINE(x).CLINE];
end
end