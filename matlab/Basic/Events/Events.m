% This sample demonstrates how to be notified when the state of a connection changes, using the events of the connection.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The sample opens a connection, reads MB 0 once and closes the connection. It reads from the PLC
% only.

% The address of the PLC. Set the variable address before you run the script to use another PLC.
if ~exist('address', 'var')
    address = '192.168.0.80';
end

device = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();

% 1. Add listeners
% A listener calls its function with the connection and an event.EventData, whose EventName names
% the event. The connection raises the events within the call which changes its state, so State
% already is the state of the event.
eventNames = {'Opening', 'Opened', 'Connecting', 'Connected', ...
    'Disconnected', 'Closing', 'Closed', 'Faulted'};
listeners = cell(size(eventNames));

for index = 1:numel(eventNames)
    listeners{index} = addlistener(connection, eventNames{index}, @handleEvent);
end

% 2. Change the state
% Open opens the connection, the first access (or Connect) establishes the connection to the
% PLC, and Close closes it.
try
    connection.Open();
    value = connection.ReadByte('MB 0');
    fprintf('MB 0 = %d\n', value);
catch ex
    % If the PLC is not reachable, the connection raises Disconnected.
    fprintf('Access failed: %s\n', errorText(ex));
end

connection.Close();

% 3. Remove listeners
% Deleting the listeners ends the notifications; they also end when the connection is deleted.
cellfun(@delete, listeners);

function handleEvent(source, eventData)
fprintf('%s (State: %s)\n', eventData.EventName, char(source.State));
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
