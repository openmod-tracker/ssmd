%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
% Calculates the combined A matrix of all inverters - non linear
%
% @author Andrea Angioni <aangioni@eonerc.rwth-aachen.de>
% @copyright 2018, Institute for Automation of Complex Power Systems, EONERC
% @license GNU General Public License (version 3)
%
% Statespacemodeldistribution
%
% This program is free software: you can redistribute it and/or modify
% it under the terms of the GNU General Public License as published by
% the Free Software Foundation, either version 3 of the License, or
% any later version.
%
% This program is distributed in the hope that it will be useful,
% but WITHOUT ANY WARRANTY; without even the implied warranty of
% MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
% GNU General Public License for more details.
%
% You should have received a copy of the GNU General Public License
% along with this program.  If not, see <http://www.gnu.org/licenses/>.
%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%
function AINV_tot = def_AINV_tot_NL (AINV,DM)
AINV_tot = AINV(DM.ref).AINV;
for x = DM.ref+1 : DM.inv_count
    if DM.grid_form(x)~=0 || DM.grid_supp(x)~=0
        AINV_tot = blkdiag(AINV_tot,AINV(x).AINV);
        if DM.grid_form(x)~=0 || DM.grid_supp(x) ~= 0
            AINV_tot( 12*(sum(DM.grid_supp(1:x-1)) + sum(DM.grid_form(1:x-1)))-1 + 1,1) =   DM.ki_PLL(DM.ref);
            AINV_tot( 12*(sum(DM.grid_supp(1:x-1)) + sum(DM.grid_form(1:x-1)))-1 + 1,10) = - DM.kp_PLL(DM.ref);
        end
    end
end
end