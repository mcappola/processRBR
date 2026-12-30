function makeComboProfilePlot(rsk,idx)
%
% Generates a combo profile plot of variables selected by 
% the index argument. Plots downcast and upcast data. If the
% RSK file contains multiple profiles, a figure is generated
% for each one.
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% How many profiles are in the file?
numProf = rsk.numProfiles;

% How many variables are being plotted?
numVari = length(idx);

% Make Plot Labels.
xlab = string(nan(numVari,1));
for ii = 1:numVari
    xlab(ii) = string(makePlotLabel(rsk,idx(ii)));
end

% Y Label is always sea pressure, so we need to search for
% its index first. We don't need to remake this label for
% each plot.
pidx = contains(rsk.namesLong,'Sea Pressure');
ylab = makePlotLabel(rsk,pidx);

% Loop generates a figure per profile in the case that
% multiple profiles exist in a single file. If there is only
% one profile in the file, this does nothing.
for ii = 2:2:numProf*2

    % Start figure
    f = figure('Position',[192 101 1139 704]);
    tl = tiledlayout(1,numVari,'TileSpacing','compact');
    title(tl,rsk.fileName,'FontWeight','normal','fontsize',16,'interpreter','none')

    % Loop through variables
    for jj = 1:numVari

        % Get data
        xdatd = rsk.data(ii-1).values(:,idx(jj));
        ydatd = rsk.data(ii-1).values(:,pidx);
        xdatu = rsk.data(ii).values(:,idx(jj));
        ydatu = rsk.data(ii).values(:,pidx);

        % Start Tile
        nexttile
        hold on
        h2 = plot(xdatu,ydatu,'+-','Color',[0.7 0.7 0.7],'LineWidth',1.5);
        h1 = plot(xdatd,ydatd,'ko-','LineWidth',1.5);
        xlabel(xlab(jj))
        axis ij
        if jj==1
            ylabel(ylab)
            legend([h1 h2],'downcast','upcast','Location','southeast')
        end
        setFigureAttributes
        ylim([0 max(ydatd)])
        hold off
    end

    % Save figure
    % If there are mulitple profiles in the file, append a
    % profile number to the end. 
    if numProf==1
        exportgraphics(f,[makeComboSaveLabel(rsk,idx) '.jpg'])
    end
    if numProf>1
        exportgraphics(f,[makeComboSaveLabel(rsk,idx) '_' num2str(ii/2) '.jpg'])
    end
end
