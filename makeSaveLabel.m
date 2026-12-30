function out = makeSaveLabel(rsk,idx)
%
% Generates a save label using the RSK filename and
% namesLong field. Returns a char array of the filename
% (without extention) and the selected variable.
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% Get the filename and remove the extention.
castName = extractBefore(rsk.fileName,'.rsk');

% Get the variable name and convert to char type. We use the
% longname instead of the shortname for this because the
% shortnames are not unique sometimes.
variName = char(rsk.namesLong(idx));

% Remove blank spaces.
variName(variName == ' ') = [];

% Combine into a save label.
out = [castName '_' variName];
