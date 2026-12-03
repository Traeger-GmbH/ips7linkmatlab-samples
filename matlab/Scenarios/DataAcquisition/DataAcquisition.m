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

device = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();
connection.Open();

% 1. Acquire
% The timer calls the local function readValues once per second, ten times, and collects the
% values with their time stamps in its UserData.
values = {PlcByte('MB 0'), PlcByte('MB 1')};
acquisition = timer('Period', 1, 'ExecutionMode', 'fixedRate', 'BusyMode', 'drop', ...
    'TasksToExecute', 10, 'UserData', struct('Time', NaT(0, 1), 'Values', zeros(0, 2)), ...
    'TimerFcn', @(source, ~) readValues(source, connection, values));

start(acquisition);
fprintf('Reading %d times, once per second ...\n', acquisition.TasksToExecute);
wait(acquisition);

data = acquisition.UserData;
samples = timetable(data.Time, data.Values(:, 1), data.Values(:, 2), 'VariableNames', {'MB0', 'MB1'});
disp(samples);

delete(acquisition);
connection.Close();

% 2. Plot
stackedplot(samples);

% 3. Export
% A time format with milliseconds keeps the time stamps exact in the CSV file.
samples.Time.Format = 'yyyy-MM-dd HH:mm:ss.SSS';
writetimetable(samples, 'DataAcquisition.csv');
fprintf('Wrote %d rows to %s\n', height(samples), fullfile(pwd, 'DataAcquisition.csv'));

function readValues(acquisition, connection, values)
% Reads the values once and appends them with a time stamp.
results = connection.ReadValues(values);
data = acquisition.UserData;
data.Time(end + 1, 1) = datetime('now');
data.Values(end + 1, :) = [double(results{1}), double(results{2})];
acquisition.UserData = data;
end
