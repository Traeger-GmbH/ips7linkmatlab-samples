% This sample demonstrates how to read values cyclically with a timer, collect them with time stamps in a timetable, plot them and export them to a CSV file.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The sample reads MB 0 and MB 1 once per second for ten seconds, shows them in a stacked plot and
% writes them to DataAcquisition.csv in the current folder. It reads from the PLC only. It needs
% MATLAB R2019a or later (timetable, stackedplot, writetimetable).

% The address of the PLC. Set the variable address before you run the script to use another PLC.
if ~exist('address', 'var')
    address = '192.168.0.80';
end

% 1. Acquire
% The local function acquireValues reads the values with a timer and returns a timetable.
samples = acquireValues(address, 10);
disp(samples);

% 2. Plot
stackedplot(samples);

% 3. Export
% A time format with milliseconds keeps the time stamps exact in the CSV file.
samples.Time.Format = 'yyyy-MM-dd HH:mm:ss.SSS';
writetimetable(samples, 'DataAcquisition.csv');
fprintf('Wrote %d rows to %s\n', height(samples), fullfile(pwd, 'DataAcquisition.csv'));

function samples = acquireValues(address, count)
% Reads MB 0 and MB 1 once per second with a timer and returns them with their time stamps.
device = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();
connection.Open();

values = {PlcByte('MB 0'), PlcByte('MB 1')};
acquisition = timer('Period', 1, 'ExecutionMode', 'fixedRate', 'BusyMode', 'drop', ...
    'TasksToExecute', count, 'UserData', struct('Time', NaT(0, 1), 'Values', zeros(0, 2)), ...
    'TimerFcn', @(source, ~) readValues(source, connection, values));

% Stop the timer and close the connection when this function ends, also after an error. In the
% script itself, onCleanup would run only when its variable is cleared.
release = onCleanup(@() releaseResources(acquisition, connection));

start(acquisition);
fprintf('Reading %d times, once per second ...\n', count);
wait(acquisition);

data = acquisition.UserData;
samples = timetable(data.Time, data.Values(:, 1), data.Values(:, 2), 'VariableNames', {'MB0', 'MB1'});
end

function readValues(acquisition, connection, values)
% Reads the values once and appends them with a time stamp. An error inside a timer function
% would stop the timer, so a failed access is reported and the next one is tried.
try
    results = connection.ReadValues(values);
    data = acquisition.UserData;
    data.Time(end + 1, 1) = datetime('now');
    data.Values(end + 1, :) = [double(results{1}), double(results{2})];
    acquisition.UserData = data;
catch ex
    fprintf('Access failed: %s\n', errorText(ex));
end
end

function releaseResources(acquisition, connection)
stop(acquisition);
delete(acquisition);
connection.Close();
end

function text = errorText(ex)
% Returns the message of an error; for an error of the .NET assembly the message of its
% .NET exception.
if isa(ex, 'NET.NetException')
    text = char(ex.ExceptionObject.Message);
else
    text = ex.message;
end
end
