% This sample demonstrates how to set up the license of the toolbox, how to query the license in use and how to check the license when the script starts.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The sample does not access a PLC. Without a license key, the toolbox runs as an evaluation for
% 30 minutes per MATLAB session, and the check ends the script.

% 1. License key
% Set the license key at the start of each MATLAB session, before the first access to a PLC;
% the toolbox does not store it.
% SimaticMatLabToolbox.LicenseKey('<insert your license code here>');

% 2. License in use
fprintf('Evaluation: %d\n', SimaticMatLabToolbox.IsEvaluation());
fprintf('Expired: %d\n', SimaticMatLabToolbox.IsExpired());
fprintf('Expiry date: %s\n', char(SimaticMatLabToolbox.ExpiryDate()));
fprintf('Support expired: %d\n', SimaticMatLabToolbox.IsSupportExpired());
fprintf('Support expiry date: %s\n', char(SimaticMatLabToolbox.SupportExpiryDate()));

% 3. Check the license on start
% Without a valid license, end the script before it accesses a PLC.
if ~checkLicense()
    disp('The toolbox is not licensed: the script ends.');
    return;
end

disp('The license check has passed.');

function licensed = checkLicense()
% Prints why the toolbox is not licensed and returns whether it is licensed.
if SimaticMatLabToolbox.IsEvaluation()
    disp('No license key, the toolbox runs as evaluation.');
elseif SimaticMatLabToolbox.IsExpired()
    disp(['The license expired on ' char(SimaticMatLabToolbox.ExpiryDate())]);
end

licensed = ~SimaticMatLabToolbox.IsEvaluation() && ~SimaticMatLabToolbox.IsExpired();
end
