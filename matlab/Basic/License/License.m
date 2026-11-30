% This sample demonstrates how to set up the license of the toolbox and how to query the license in use.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The sample does not access a PLC. Without a license key, the toolbox runs as an evaluation for
% 30 minutes per MATLAB session.

% 1. License key
% Set the license key at the start of each MATLAB session, before the first access to a PLC;
% the toolbox does not store it.
% SimaticMatLabToolbox.LicenseKey('<insert your license key here>');

% 2. License in use
fprintf('Evaluation: %d\n', SimaticMatLabToolbox.IsEvaluation());
fprintf('Expired: %d\n', SimaticMatLabToolbox.IsExpired());
fprintf('Expiry date: %s\n', char(SimaticMatLabToolbox.ExpiryDate()));
fprintf('Support expired: %d\n', SimaticMatLabToolbox.IsSupportExpired());
fprintf('Support expiry date: %s\n', char(SimaticMatLabToolbox.SupportExpiryDate()));
