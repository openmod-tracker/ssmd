function BLINE_tot = def_BLINE_tot (BLINE,Nline)
%Complete B matrix for lines
BLINE_tot = [];
for x = 1 : Nline
    BLINE_tot = [BLINE_tot;BLINE(x).BLINE];
end
end