function [raw,cln,bin] = processProfileData(filename)
%
% This function completes a standard post-processing
% procedure for profile data from an RBR CTD. Default 
% settings are used in most cases. Function returns RSK
% structures for raw data, processed data, and bin-averaged
% data.
% 
% Code was built following the online guide found at:
% 
% https://zeus.rbr-global.com/api/s3/rsktools/guides/post-processing-guide.html
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% Open the RSK file and read the data.
rsk = RSKopen(filename);
rsk = RSKreadprofiles(rsk);

% Calculate sea pressure and salinity
rsk = RSKderiveseapressure(rsk);
rsk = RSKderivesalinity(rsk);

% Store the raw data for later use.
raw = rsk;

% Correct for A2D zero-order hold
rsk = RSKcorrecthold(rsk, 'action', 'interp');

% Low-pass filtering
% The temperature sensor has a time constant near 0.1s which
% is slower than the nearly instantaneous conductivity 
% measurement. We smooth the conductivity channel to "slow" 
% down the sensor and better match the temperature sensor.
% This reduces noise in the salinity measurement.
rsk = RSKsmooth(rsk, 'channel', 'Conductivity', 'windowLength', 5);

% Alignment of conductivity and temperature. 
% The RBR concerto3 has fast sampling collocated temperature
% and conductivity sensors, so this step has a small effect.
lag = RSKcalculateCTlag(rsk, 'seapressureRange', [1 50], 'direction', 'down');
lag = mean(lag);
rsk = RSKalignchannel(rsk,'channel','Conductivity','lag',lag);

% Remove Loops
% Function needs pressure, depth, and velocity first. We
% only do this for the down cast data. 
rsk = RSKderiveseapressure(rsk);
rsk = RSKderivedepth(rsk);
rsk = RSKderivevelocity(rsk);
rsk = RSKremoveloops(rsk,'direction','down');

% Rederive variables from Clean Data
rsk = RSKderivesalinity(rsk);
rsk = RSKderivesigma(rsk);

% Save Clean Data
% Note that clean in this sense means that we have applied
% all required processing steps for "correctness". There
% still is likely surface noise from putting the sensor in
% the water. We handle this in the bin-averaged data and 
% leave it here for inspection.
cln = rsk;

% Bin-average the data
% we bound the data from 2 dbar to the bottom of the
% profile. This stops surface wave noise from interfering
% with the value of the first bin.
names = string(char(rsk.channels.longName));
value = rsk.data.values;
pres = value(:,contains(names,'Sea Pressure'));
maxp = round(max(pres));
bin = RSKbinaverage(rsk,'boundary',[2 maxp]);
bin = RSKbinaverage(bin,'boundary',[2 maxp],'direction','up');

