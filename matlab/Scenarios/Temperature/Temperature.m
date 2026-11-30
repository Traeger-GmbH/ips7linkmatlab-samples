% This sample demonstrates a temperature monitor which reads the temperature from the PLC once per second and plots it.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The sample reads the REAL value at DB10.DBD 20 for one minute. It reads from the PLC only.

% The address of the PLC. Set the variable address before you run the script to use another PLC.
if ~exist('address', 'var')
    address = '192.168.0.80';
end

device = SimaticDevice(IPDeviceEndPoint(address), SimaticDeviceType.S7300_400);
connection = device.CreateConnection();
connection.Open();

temperatures = nan(1, 60);
chart = plot(1:numel(temperatures), temperatures);
xlabel('Time (s)');
ylabel('Temperature (°C)');

for index = 1:numel(temperatures)
    temperatures(index) = connection.ReadReal('DB10.DBD 20');
    fprintf('Current temperature is %.1f °C\n', temperatures(index));

    chart.YData = temperatures;
    drawnow;
    pause(1);
end

connection.Close();
