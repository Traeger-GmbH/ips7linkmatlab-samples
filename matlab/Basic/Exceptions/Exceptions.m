% This sample demonstrates how to handle the errors of the toolbox with try/catch.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The sample reads from the PLC only.

% The address of the PLC. Set the variable address before you run the script to use another PLC.
if ~exist('address', 'var')
    address = '192.168.0.80';
end

device = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();

% 1. Way: Errors of the PLC, the connection and the address
% These errors come from the .NET assembly of the toolbox. MATLAB raises them as a
% NET.NetException; its property ExceptionObject holds the .NET exception with the message.
% An error occurs, for example, if the PLC is not reachable or if the address is invalid, like
% in the following example: DBD refers to a DWORD, but ReadInt16 reads an INT.
try
    connection.Open();
    connection.ReadInt16('DB111.DBD 6');
catch ex
    if isa(ex, 'NET.NetException')
        disp(char(ex.ExceptionObject.Message));
    else
        disp(ex.message);
    end
end

% 2. Way: Errors of the arguments checked by the toolbox itself
% Some arguments are checked in MATLAB, for example the range of rack and slot. These errors
% are an MException without identifier.
try
    IPDeviceEndPoint(address, 70000);
catch ex
    disp(ex.message);
end

connection.Close();
