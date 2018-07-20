function CLINE = def_CLINE(topology,Nnode,x)
% C matrix of lines
CLINE = zeros(2*Nnode,2);
CLINE(2*(topology(1,x)-1)+1,1)=1;
CLINE(2*topology(1,x),2)=1;
CLINE(2*(topology(2,x)-1)+1,1)= -1;
CLINE(2*topology(2,x),2)= -1;
end