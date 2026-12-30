function makeTSDiagramPlot(rsk)
%
% Generates a basic TS diagram using downcast data. Since
% this is more for insitu review, we use potential
% temperature and salinity instead of TEOS-10 variables. If
% the RSK file contains multiple profiles, a figure is 
% generated for each one.
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% How many profiles are in the file?
numProf = rsk.numProfiles;

% Make Plot Labels.
% Since a ts diagram is always temperature and salinity, we
% can just search for those directly using the long name. As
% we are using potential temperature and not temperature, we
% will just make that label directly. While we are here, we
% grab the pressure index as well.
sidx = contains(rsk.namesLong,'Salinity');
xlab = makePlotLabel(rsk,sidx);
tidx = contains(rsk.namesLong,'Temperature');
ylab = 'Potential Temperature [^\circC]';
pidx = contains(rsk.namesLong,'Sea Pressure');

% Loop generates a figure per profile in the case that
% multiple profiles exist in a single file. If there is only
% one profile in the file, this does nothing. We only use
% the downcast data for the TS diagram.
for ii = 2:2:numProf*2

    % Get the downcast data
    xdat = rsk.data(ii-1).values(:,sidx);
    ydat = rsk.data(ii-1).values(:,tidx);

    % Need pressure for calculating potential temperature
    pdat = rsk.data(ii-1).values(:,pidx);

    % Calculate potential temperature referenced to zero
    ydat = sw_ptmp(xdat,ydat,pdat,0);

    % Start figure
    f = figure('Position',[453 304 560 501]);
    hold on
    title(rsk.fileName,'FontWeight','normal','Interpreter','none')
    scatter(xdat,ydat,100,'MarkerEdgeColor','k','MarkerFaceColor','c','LineWidth',1.5)
    xlabel(xlab)
    ylabel(ylab)
    axis square
    setFigureAttributes
    hold off

    % Save figure
    % If there are mulitple profiles in the file, append a
    % profile number to the end. 
    saveLabel = [extractBefore(rsk.fileName,'.rsk') '_TSDiagram'];
    if numProf==1
        exportgraphics(f,[saveLabel '.jpg'])
    end
    if numProf>1
        exportgraphics(f,[saveLabel '_' num2str(ii/2) '.jpg'])
    end
end
