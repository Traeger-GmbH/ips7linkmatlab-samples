% This sample demonstrates how to select the device type of a SimaticDevice.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The sample does not access a PLC.

% The address of the PLC. Set the variable address before you run the script to use another PLC.
if ~exist('address', 'var')
    address = '192.168.0.80';
end

% Connecting to another device type needs no special knowledge: only one argument of the
% constructor or one property differs.

% 1. Way: Default device type
% Without a device type, the device is an S7-300 or S7-400.
device = SimaticDevice(IPDeviceEndPoint(address));
disp(device.Type);

% 2. Way: Explicit device type
device1 = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.Logo);
disp(device1.Type);

device2 = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.S7300_400);
disp(device2.Type);

device3 = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.S71200);
disp(device3.Type);

device4 = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.S71500);
disp(device4.Type);

% 3. Way: Change the device type later
% The device type can also be changed after the device was created.
device5 = SimaticDevice(IPDeviceEndPoint(address));
device5.Type = SimaticDeviceType.S71500;
disp(device5.Type);

device6 = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.S71500);
device6.Type = SimaticDeviceType.S7300_400;
disp(device6.Type);

% Rack and slot of the CPU are part of the end point; an S7-300 usually has rack 0 and slot 2.
device7 = SimaticDevice(IPDeviceEndPoint(address, 0, 2), SimaticDeviceType.S7300_400);
fprintf('Rack %d, slot %d\n', device7.EndPoint.Rack, device7.EndPoint.Slot);

% The channel type selects how the connection operates on the device, for example as an
% operator panel or as a programming device.
device7.ChannelType = SimaticChannelType.ProgrammerDevice;
disp(device7.ChannelType);
