function makeDeploymentReviewPlot(rsk)
%
% Generates a plot of pressure vs time and calculates the
% decent/ascent speeds in dbar/min. If the RSK file contains
% multiple profiles, a figure is generated for each one.
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% How many profiles are in the file?
numProf = rsk.numProfiles;

% Make Plot Labels.
% X label is always time and Y label is always sea pressure.
xlab = 'Time';
pidx = contains(rsk.namesLong,'Sea Pressure');
ylab = makePlotLabel(rsk,pidx);

% Loop generates a figure per profile in the case that
% multiple profiles exist in a single file. If there is only
% one profile in the file, this does nothing.
for ii = 2:2:numProf*2

    % Get data
    xdatd = rsk.data(ii-1).tstamp;
    ydatd = rsk.data(ii-1).values(:,pidx);
    xdatu = rsk.data(ii).tstamp;
    ydatu = rsk.data(ii).values(:,pidx);

    % Merge downcast and upcast. Upcast data needs to be
    % flipped to make this chronological as RBR stores the
    % upcast data starting at the surface.
    xx = [xdatd; flip(xdatu)];
    yy = [ydatd; flip(ydatu)];

    % Convert time to datetime
    xx = datetime(datevec(xx));

    % Calculate the average decent and ascent speed
    tt = datenum(xdatd);
    idx = ydatd>=3 & ydatd<=7;
    p1 = mean(ydatd(idx),'omitnan');
    t1 = mean(tt(idx),'omitnan');
    idx = ydatd>=max(ydatd)-5 & ydatd<=max(ydatd);
    p2 = mean(ydatd(idx),'omitnan');
    t2 = mean(tt(idx),'omitnan');
    x1 = t2 - t1;
    y1 = p2 - p1;
    m1 = y1/x1;
    m1 = m1/1440;           % Conversion to dbar/min

    tt = datenum(xdatu);
    idx = ydatu>=3 & ydatu<=7;
    p1 = mean(ydatu(idx),'omitnan');
    t1 = mean(tt(idx),'omitnan');
    idx = ydatu>=max(ydatu)-5 & ydatu<=max(ydatu);
    p2 = mean(ydatu(idx),'omitnan');
    t2 = mean(tt(idx),'omitnan');
    x2 = t2 - t1;
    y2 = p2 - p1;
    m2 = y2/x2;
    m2 = m2/1440;           % Conversion to dbar/bin

    % Make a text object for relevant information.
    tbox = {['Max Pressure: ' num2str(max(yy),'%.2f') ' dbar'],...
    ['Decent Rate:  ' num2str(m1,'%.2f') ' dbar/min'],...
    ['Ascent Rate: ' num2str(m2,'%.2f') ' dbar/min']};

    % Start figure
    f = figure('Position',[313 432 886 373]);
    hold on
    title(rsk.fileName,'FontWeight','normal','Interpreter','none')
    scatter(xx,yy,50,'Marker','.','MarkerEdgeColor','k')
    text(0.62,0.15,tbox,'units','normalized','FontName','fixedwidth','fontsize',14)
    xlabel(xlab)
    ylabel(ylab)
    axis ij
    setFigureAttributes
    xlim([min(xx)-0.0005 max(xx)+0.0005])
    hold off

    % Save figure
    % If there are mulitple profiles in the file, append a
    % profile number to the end.
    saveLabel = [extractBefore(rsk.fileName,'.rsk') '_deploymentReview'];
    if numProf==1
        exportgraphics(f,[saveLabel '.jpg'])
    end
    if numProf>1
        exportgraphics(f,[saveLabel '_' num2str(ii/2) '.jpg'])
    end
end

