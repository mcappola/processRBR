function out = makeComboSaveLabel(rsk,idx)
%
% Generates a save label using the RSK filename and
% the variable index. Returns a char array of the filename
% (without extention).
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% Get the filename and remove the extention.
castName = extractBefore(rsk.fileName,'.rsk');

% We don't want to make a filename with tons of variable
% names. Instead, we will just turn the index into a list
% separated by periods.
idxName = string(idx);
appendName = char(idxName(1));
for ii = 2:length(idx)
    appendName = [appendName '.' char(idxName(ii))];
end

% Combine into a save label.
out = [castName '_' appendName];
