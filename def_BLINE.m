function BLINE = def_BLINE(Lline,topology,Nnode,x)
%B matrix for line element
BLINE = zeros(2,2*Nnode);
BLINE(1,2*(topology(1,x)-1)+1)=1/Lline;
BLINE(2,2*topology(1,x))=1/Lline;
BLINE(1,2*(topology(2,x)-1)+1)= -1/Lline;
BLINE(2,2*topology(2,x))= -1/Lline;
end