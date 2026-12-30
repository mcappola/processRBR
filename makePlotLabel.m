function out = makePlotLabel(rsk,idx)
%
% Generates a plot label using the RSK structure namesLong
% field and an index number. Returns a char array of the
% long name and unit.
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% Get values and change to char type.
name = char(rsk.namesLong(idx));
unit = char(rsk.units(idx));

% Remove blank space.
name(name == ' ') = [];
unit(unit == ' ') = [];

% Combine name and unit into a char array.
out = [name ' [' unit ']'];