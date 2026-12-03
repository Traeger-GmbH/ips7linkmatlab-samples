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
connection.Open();

% Errors of the .NET assembly of the toolbox are raised by MATLAB as a NET.NetException; its
% property ExceptionObject holds the .NET exception, whose class tells the kind of the error.

% 1. Way: Invalid argument
% DBD refers to a DWORD, but ReadInt16 reads an INT. The toolbox rejects the address with a
% System.ArgumentException before it accesses the PLC.
try
    connection.ReadInt16('DB111.DBD 6');
catch ex
    printError(ex);
end

% 2. Way: Errors of the PLC and the connection
% An access the PLC does not answer or rejects raises a PlcException, for example if the PLC is
% not reachable or if the data area does not exist. The following assumes that DB65535 does not
% exist in the PLC.
try
    connection.ReadInt16('DB65535.DBW 6');
catch ex
    printError(ex);
end

% 3. Way: Errors of the arguments checked by the toolbox itself
% Some arguments are checked in MATLAB, for example the range of rack and slot. These errors
% are an MException without identifier.
try
    IPDeviceEndPoint(address, 70000);
catch ex
    disp(ex.message);
end

connection.Close();

function printError(ex)
% Prints an error of the .NET assembly by its kind; raises any other error again.
if ~isa(ex, 'NET.NetException')
    rethrow(ex);
end

exception = ex.ExceptionObject;

if isa(exception, 'System.ArgumentException')
    fprintf('Invalid argument: %s\n', char(exception.Message));
elseif isa(exception, 'IPS7Lnk.Advanced.PlcException')
    fprintf('%s: %s\n', char(exception.Code), char(exception.Message));
else
    rethrow(ex);
end
end
