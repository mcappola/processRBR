function makeProfilePlot(rsk,idx)
%
% Generates a basic profile plot of a single variable,
% selected by the index argument. Plots downcast and upcast
% data. If the RSK file contains multiple profiles, a figure
% is generated for each one.
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% How many profiles are in the file?
numProf = rsk.numProfiles;

% Make Plot Labels.
% Y Label is always sea pressure, so we need to search for
% its index first.
xlab = makePlotLabel(rsk,idx);
pidx = contains(rsk.namesLong,'Sea Pressure');
ylab = makePlotLabel(rsk,pidx);

% Loop generates a figure per profile in the case that
% multiple profiles exist in a single file. If there is only
% one profile in the file, this does nothing.
for ii = 2:2:numProf*2

    % Get data
    xdatd = rsk.data(ii-1).values(:,idx);
    ydatd = rsk.data(ii-1).values(:,pidx);
    xdatu = rsk.data(ii).values(:,idx);
    ydatu = rsk.data(ii).values(:,pidx);

    % Start figure
    f = figure('Position',[453 101 560 704]);
    hold on
    title(rsk.fileName,'FontWeight','normal','Interpreter','none')
    h2 = plot(xdatu,ydatu,'+-','Color',[0.7 0.7 0.7],'LineWidth',1.5);
    h1 = plot(xdatd,ydatd,'ko-','LineWidth',1.5);
    xlabel(xlab)
    ylabel(ylab)
    legend([h1 h2],'downcast','upcast','Location','southeast')
    axis ij
    setFigureAttributes
    ylim([0 max(ydatd)])
    hold off

    % Save figure
    % If there are mulitple profiles in the file, append a
    % profile number to the end. 
    if numProf==1
        exportgraphics(f,[makeSaveLabel(rsk,idx) '.jpg'])
    end
    if numProf>1
        exportgraphics(f,[makeSaveLabel(rsk,idx) '_' num2str(ii/2) '.jpg'])
    end
end
