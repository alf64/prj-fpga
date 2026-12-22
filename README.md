# prj-fpga
The project with aim to learn the digital designing in FPGA.

### Details
This repo contains a set of simple FPGA designs (proejcts) that are being created for the purpose of training the FPGA skills.
The repo is divided into:
* MAX10 - projects meant for MAX10 FPGA family by Altera.
* CycloneIV - proejcts meant for CycloneIV FPGA family by Altera.

### Software required
* Quartus Prime 20.1
* ModelSim-ALtera that came with Quartus Prime 20.1
* Device support installed for: MAX10, CycloneIV

### Hardware required - MAX10
All designs for MAX10 are meant for the Kamami MAXimator development kit.
Maximator devkit has the following MAX10 FPGA onboard: 10M08DAF256C8GES.

### Hardware required - Cyclone IV
All designs for CycloneIV are meant for the Waveshare CoreEP4CE6 development kit.
CoreEP4CE6 devkit has the following CycloneIV FPGA onboard: EP4CE6E22C8N.

### How it works
clkInput:   _I-I_I-I_I-I_I-I
Output1:    _______|-------I
... and so on for the rest of the outputs, depending on the divider for each output.
