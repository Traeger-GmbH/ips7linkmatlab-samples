% This sample demonstrates a Hello World! application: it writes the message 'Hello World!' to the PLC, reads it back and prints it.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The sample writes to DB111.DBB 100 of the PLC. Check the address before you run it.

% The address of the PLC. Set the variable address before you run the script to use another PLC.
if ~exist('address', 'var')
    address = '192.168.0.80';
end

device = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.S7300_400);

connection = device.CreateConnection();
connection.Open();

connection.WriteString('DB111.DBB 100', 'Hello World!');

message = connection.ReadString('DB111.DBB 100', 16);
disp(message);

connection.Close();
