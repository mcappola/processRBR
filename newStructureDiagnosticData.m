function out = newStructureDiagnosticData(rsk)
%
% RSK structures are full of unnecessary fields. This 
% function extracts the relevant data and rebuilds the
% structure. This function expects rsk structures that were
% made using RSKreaddata.m.
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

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

% Prep data and time.
dt = rsk.data;
dttime = dt.tstamp;
dttime = datetime(datevec(dttime));

% Data Start Time and End Time
out.dataStart = string(min(dttime));
out.dataEnd = string(max(dttime));

% Variable Names and Units
out.namesLong = string(char(rsk.channels.longName));
out.namesShort = string(char(rsk.channels.shortName));
out.units = string(char(rsk.channels.units));

% Downcast Variable Datetime and Data
out.data = rsk.data;


