# TLX-S LINK MATLAB Toolbox Samples
Here you will find sample scripts for MATLAB to guide developers of applications using our TLX-S LINK MATLAB Toolbox. Each sample is provided as it is without any promise regarding its accuracy and correctness especially in productive environments.

## Toolbox
All the samples provided in this repository rely on our TLX-S LINK MATLAB Toolbox (IPS7LnkNet.Advanced.MatLab):
<!-- TODO: link to the download of the toolbox (release server) -->
 * [Documentation](https://www.traeger.de/en/docs/development/link/logic/matlab/)

## Requirements
 * MATLAB on Windows. The toolbox is a .NET Framework 4.7.2 assembly, which MATLAB loads with the .NET Framework on Windows only.
 * The folder `IPS7LnkNet.Advanced.MatLab` of the toolbox (from `IPS7LnkNet.Advanced.MatLab.zip` of the package) on the MATLAB search path, for example using `addpath('C:\Tools\IPS7LnkNet.Advanced.MatLab')`. Keep all files of the folder together: the toolbox loads its assemblies from this folder.

## Usage
The samples are implemented to use them quite headless with an absolute minimum number of dependencies (per sample). We want to encourage you to copy and use them as you want to fulfil your needs accordingly without any restrictions.

### Structure
Each sample is a MATLAB script in a folder of its own, `matlab/Basic/<Name>/<Name>.m` or `matlab/Scenarios/<Name>/<Name>.m`. The first line of a script describes the sample, so `help <Name>` shows it.

### Address of the PLC
The samples use the address `192.168.0.80` and an S7-300/400. To use another PLC, set the variable `address` before you run a sample, or replace the address in the script. If the device type, rack or slot of your PLC differ, change the arguments of `SimaticDevice` and `IPDeviceEndPoint` (see the sample DeviceTypes).

The sample HelloWorld writes to the PLC. Check the addresses before you run it.

### Evaluation
Without a license key, the toolbox runs as an evaluation for 30 minutes per MATLAB session. After that, every access fails with a license error until MATLAB is started again. The sample License shows how to set up a license key.

### Run a sample
In MATLAB, add the toolbox to the search path, change to the folder of the sample and run the script by its name:

```matlab
addpath('C:\Tools\IPS7LnkNet.Advanced.MatLab')
cd('C:\Src\ips7linkmatlab-samples\matlab\Basic\Connection')
address = '192.168.0.80';
Connection
```

From the Windows command line, `matlab -batch` runs the same statements without the MATLAB desktop:

```
matlab -batch "addpath('C:\Tools\IPS7LnkNet.Advanced.MatLab'); cd('C:\Src\ips7linkmatlab-samples\matlab\Basic\Connection'); Connection"
```

## Samples
### Basic
 * **Address**: specify the address of a data area as a PlcAddress or as text.
 * **BulkAccess**: read many values in one call and handle a missing data area among them.
 * **Connection**: configure, establish and monitor a connection, including timeouts, break detection and the repetition of an access after a connection break.
 * **DeviceTypes**: select the device type, rack, slot and channel type of a SimaticDevice.
 * **Events**: be notified when the state of a connection changes, using the events of the connection.
 * **Exceptions**: handle the errors of the toolbox with try/catch.
 * **HelloWorld**: write a message to the PLC and read it back.
 * **License**: set up the license of the toolbox, query the license in use and check the license when the script starts.

### Scenarios
 * **DataAcquisition**: read values cyclically with a timer, collect them with time stamps in a timetable, plot them and export them to a CSV file.
 * **Temperature**: read the temperature from the PLC once per second and plot it.
