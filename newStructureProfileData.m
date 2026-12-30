function out = newStructureProfileData(rsk)
%
% RSK structures are full of unnecessary fields. This 
% function extracts the relevant data and rebuilds the
% structure. This function expects rsk structures that were
% made using RSKreadprofiles.m.
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% Make this work with mulitiple profiles in a single file.
% Make the start and end time work if there are multiple
% profiles.

% File Name
out.fileName = rsk.toolSettings.filename;

% File Process Time
out.fileProcessed = string(datetime(datevec(now)));

% Sensor
out.instrument = [rsk.instruments.model ' ' rsk.instruments.firmwareVersion ' ' num2str(rsk.instruments.serialID)];

% Sampling Period
out.samplingPerod = [num2str(rsk.continuous.samplingPeriod/1000) ' s'];

% Ruskin Version
out.ruskinVersion = rsk.appSettings.ruskinVersion;

% Processing Log. We only take the information, not the
% timestamps.
out.processingLog = rsk.log(:,2);

% Prepare time for getting the start and stop timestamps.
dttime = cell2mat({rsk.data.tstamp}');
dttime = dttime(:);
dttime = datetime(datevec(dttime));

% Data Start Time and End Time
out.dataStart = string(min(dttime));
out.dataEnd = string(max(dttime));

% Variable Long Names and Units
out.namesLong = string(char(rsk.channels.longName));
out.namesShort = string(char(rsk.channels.shortName));
out.units = string(char(rsk.channels.units));

% Number of Profiles
out.numProfiles = max(cell2mat({rsk.data.profilenumber}));

% Data Structure
out.data = rsk.data;


