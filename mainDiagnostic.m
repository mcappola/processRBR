function mainDiagnostic(filename)
%
% mainDiagnostic.m processes and plots CTD data recorded on 
% the RBR Concerto CTD. This function loads the data, saves 
% a matfile, writes a CSV, and generates several diagnostic 
% plots. 
% 
% Input:    -filename as char array   
%               Example - mainProfile('filename.rsk')
%
% Output:   -Matfile containing raw data
%           -CSV of raw data
%           -Plots of the sensor channels (selected by user)
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% ~Version History~
% 1.0:  Function created.
%
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

versionString = 'Version 1.0'; 

if nargin==0
    disp(versionString)
    return
end

% Store the filename for later use.
castname = extractBefore(filename,'.rsk');

% Complete post-processing workflow for profile data.
% Returns RSK structures for raw data, processed data, and
% bin-averaged data.
[raw] = processDiagnosticData(filename);

% Write raw data to a CSV file
RSK2CSV(raw)

% Extracts relevant fields from the RSK structures. These
% are for later analysis in Matlab, as well as plots.
raw = newStructureDiagnosticData(raw);

% Save Data to Matfile
save([castname '_diagnostic.mat'],'raw','versionString')

% Make Select Diagnostic Plot. Here, we just plot the raw
% sensor channels that exist on our RBR concerto.
makeDiagnosticPlot(raw,1)       % Conductivity
makeDiagnosticPlot(raw,2)       % Temperature
makeDiagnosticPlot(raw,3)       % Pressure (raw, so air pressure)
makeDiagnosticPlot(raw,4)       % Voltage 1
makeDiagnosticPlot(raw,5)       % Voltage 2




