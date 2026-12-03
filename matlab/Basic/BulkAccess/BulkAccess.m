% This sample demonstrates how to read many values in one call and how to handle a missing data area among them.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The sample reads from the PLC only.

% The address of the PLC. Set the variable address before you run the script to use another PLC.
if ~exist('address', 'var')
    address = '192.168.0.80';
end

device = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();
connection.Open();

% 1. Many values in one call
markers = cell(1, 100);

for index = 1:numel(markers)
    markers{index} = PlcByte(sprintf('MB %d', index - 1));
end

% The toolbox packs the values into as few telegrams as the PDU size allows. The first access
% connects to the PLC, so it also fails if the PLC is not reachable.
try
    values = connection.ReadValues(markers);
catch ex
    fprintf('Access failed: %s\n', errorText(ex));
    connection.Close();
    return;
end

fprintf('MB 0 = %d, MB 99 = %d\n', values{1}, values{100});

% 2. Arrays
% An array value reads consecutive values of one type, here five INT values from MW 10 on.
words = PlcInt16Array('MW 10', 5);
disp(words.GetValue(connection));

% 3. Missing data area
word = PlcInt16('MW 0');
doubleWord = PlcInt32('MD 4');

% The following assumes that DB65535 does not exist in the PLC.
missing = PlcInt32('DB65535.DBD 0');

try
    connection.ReadValues({word, doubleWord, missing});
catch ex
    fprintf('Access failed: %s\n', errorText(ex));
end

connection.Close();

function text = errorText(ex)
% Returns the message of an error; for an error of the .NET assembly the message of its
% .NET exception.
if isa(ex, 'NET.NetException')
    text = char(ex.ExceptionObject.Message);
else
    text = ex.message;
end
end
