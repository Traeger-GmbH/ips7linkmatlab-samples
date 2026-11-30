% This sample demonstrates how to specify the address of a data area, either as a PlcAddress or as text.
% Copyright (c) Traeger Industry Components GmbH.  All Rights Reserved.
%
% The sample does not access a PLC.

% 1. Way: PlcAddress
% The constructor is useful if the address is put together while the script runs, so that you do
% not have to compose the text of the address yourself.

% The following example results into the address 'DB100.DBX 1.0'.
address1 = PlcAddress(PlcOperand.DataBlock(100), PlcRawType.Bit, 1, 0);
disp(address1.Value);

% Areas without a number, like the inputs, use the operand without a number.
% The following example results into the address 'E 1.0'.
address2 = PlcAddress(PlcOperand.Input, PlcRawType.Bit, 1, 0);
disp(address2.Value);

% The parts of an address are available as properties.
fprintf('Operand %s, number %d, byte %d, bit %d\n', char(address1.OperandType), ...
    address1.OperandNumber, address1.ByteNumber, address1.BitNumber);

% 2. Way: Text
% Every function of the toolbox which accepts a PlcAddress also accepts the address as text, for
% example connection.ReadBoolean('DB100.DBX 1.0'). This is the most comfortable way, especially
% for those used to the address format of the PLC.
texts = {'DB100.DBX 1.0', 'E 1.0'};

% The text is interpreted with some flexibility: case and blanks do not matter. The following
% text refers to the same data area as the first one above.
flexibleText = ' dB 100  . Db 1    . 0  ';

% The text can use the Siemens notation (E for input) or the IEC notation (I for input).
notations = {'E 1.0', 'I 1.0'};

fprintf('''%s'' is the same as ''%s''.\n', texts{1}, flexibleText);
fprintf('%s and %s refer to the same input; %s is also an input.\n', notations{1}, notations{2}, texts{2});
