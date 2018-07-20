function ALINE = def_ALINE(rline,Lline,f)
% A matrix for line
ALINE=([[-rline/Lline, 2*f*pi];...
    [-2*f*pi, -rline/Lline]]);
end