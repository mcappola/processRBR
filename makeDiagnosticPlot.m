function makeDiagnosticPlot(rsk,idx)
%
% Generates a basic diagnostic plot of a single variable,
% selected by the index argument. Plots variable against 
% time.
%
% Michael Cappola (mcappola@udel.edu)
% ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~

% Make Plot Labels.
% Y Label is always time.
ylab = makePlotLabel(rsk,idx);
xlab = 'Time';

% Get data. Covert date to matlab datetime
xdat = rsk.data.tstamp;
xdat = datetime(datevec(xdat));
ydat = rsk.data.values(:,idx);

% Start figure
f = figure('Position',[313 432 886 373]);
hold on
title(rsk.fileName,'FontWeight','normal','Interpreter','none')
plot(xdat,ydat,'k.-','LineWidth',1.5);
xlabel(xlab)
ylabel(ylab)
setFigureAttributes
xlim([min(xdat)-0.0005 max(xdat)+0.0005])
hold off

% Save figure
exportgraphics(f,[makeSaveLabel(rsk,idx) '_diagnostic.jpg'])

