function out = processDiagnosticData(filename)
%
% This function extracts the raw data from the RSK file for
% diagnostic purposes. Sea pressure and salinity are
% derived from uncorrected data. Output of this function is
% intended for diagnostic purposes, not science.
% 
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% Open the RSK file and read the data.
rsk = RSKopen(filename);
rsk = RSKreaddata(rsk);

% Calculate sea pressure and salinity
rsk = RSKderiveseapressure(rsk);
rsk = RSKderivesalinity(rsk);

% Store the raw data for later use.
out = rsk;
