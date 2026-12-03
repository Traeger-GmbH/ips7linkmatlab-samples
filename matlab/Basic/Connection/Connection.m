% This sample demonstrates how to configure, establish and monitor a connection, including timeouts, break detection and the repetition of an access after a connection break.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The sample reads MB 0 once per second and ends after ten readings. It reads from the PLC only.

% The address of the PLC. Set the variable address before you run the script to use another PLC.
if ~exist('address', 'var')
    address = '192.168.0.80';
end

% 1. Address, rack and slot of the PLC
endPoint = IPDeviceEndPoint(address, 0, 2);
device = SimaticDevice(endPoint, SimaticDeviceType.S7300_400);
connection = device.CreateConnection();

% 2. Timeouts in milliseconds
connection.ConnectTimeout = 5000;
connection.ReceiveTimeout = 5000;
connection.TransmitTimeout = 5000;

% 3. Break detection
% The break detection keeps the TCP connection alive and detects a break with the next access.
connection.UseBreakDetection = true;
connection.BreakDetectionTimeout = 5000;

% 4. Events
% The connection raises an event for each change of its state; see the sample Events.

% 5. Connect
% Open prepares the connection, Connect establishes it. Without Connect, the first access
% establishes the connection.
connection.Open();
connection.Connect();
fprintf('State: %s\n', char(connection.State));

% 6. Access and connection break
% If an access fails because the connection broke, the next access connects again.
for reading = 1:10
    try
        value = connection.ReadByte('MB 0');
        fprintf('MB 0 = %d\n', value);
    catch ex
        fprintf('Access failed: %s\n', errorText(ex));
    end

    pause(1);
end

connection.Close();
fprintf('State: %s\n', char(connection.State));

function text = errorText(ex)
% Returns the message of an error; for an error of the .NET assembly the message of its
% .NET exception.
if isa(ex, 'NET.NetException')
    text = char(ex.ExceptionObject.Message);
else
    text = ex.message;
end
end
