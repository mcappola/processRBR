function mainProfile(filename)
%
% mainProfile.m processes and plots CTD data recorded on the
% RBR Concerto CTD being deployed as a profiler. This
% function loads the data, completes the post-processing
% workflow, saves a matfile, writes a CSV, and generates
% several plots. If there are multiple profiles in a file,
% it will generate a CSV and plot for each profile.
% 
% Input:    -filename as char array   
%               Example - mainProfile('filename.rsk')
%
% Output:   -Matfile containing raw, processed, and
%               bin-averaged data
%           -CSV of bin-averaged data
%           -Plot of Selected Profiles
%           -Plot of TS Diagram
%           -Plot of Decent and Ascent Speeds
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% ~Version History~
% 1.0:  Function created.
% 2.0:  Update for Pal2425. Integrated the TS diagram 
%       function as an internal function for ease. Added 
%       version string output. Station computer has a locked
%       "savepath". Added a manual add path operation.
% 2.1:  Removed the manual path operation. I don't think 
%       they will need it this year. Added an additional 
%       plot that calculates the max pressure, descent, and 
%       ascent rates.
% 3.0:  Cleaning up and making in to a small github package.
%       Separating data management, processing, and plotting
%       operations into separate functions. Applied RBR's
%       recommended workflow for post processing. Changed
%       function name to "mainProfile.m". Moved all 
%       diagnostic plots to a separate workflow.
%
% ~TO DO~
% Decide what to do with the voltage channel for turbidity.
%
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

versionString = 'Version 3.0'; 

if nargin==0
    disp(versionString)
    return
end

% Store the filename for later use.
castname = extractBefore(filename,'.rsk');

% Complete post-processing workflow for profile data.
% Returns RSK structures for raw data, processed data, and
% bin-averaged data.
[raw,cln,bin] = processProfileData(filename);

% Write bin-averaged data to a CSV file
RSK2CSV(bin)

% Extracts relevant fields from the RSK structures. These
% are for later analysis in Matlab, as well as plots.
raw = newStructureProfileData(raw);
cln = newStructureProfileData(cln);
bin = newStructureProfileData(bin);

% Save Data to Matfile
save([castname '.mat'],'bin','cln','raw','versionString')

% Make a combo plot of Temperature, Salinity, and the
% turbidity channel. We assume this is channel 1 for now.
makeComboProfilePlot(bin,[2 7 4])

% Make a TS diagram
makeTSDiagramPlot(bin)

% Make a deployment review plot
makeDeploymentReviewPlot(bin)




