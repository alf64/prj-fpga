-- Copyright (C) 2020  Intel Corporation. All rights reserved.
-- Your use of Intel Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Intel Program License 
-- Subscription Agreement, the Intel Quartus Prime License Agreement,
-- the Intel FPGA IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Intel and sold by Intel or its authorized distributors.  Please
-- refer to the applicable agreement for further details, at
-- https://fpgasoftware.intel.com/eula.

-- ***************************************************************************
-- This file contains a Vhdl test bench template that is freely editable to   
-- suit user's needs .Comments are provided in each section to help the user  
-- fill out necessary details.                                                
-- ***************************************************************************
-- Generated on "11/15/2026 22:07:11"
                                                            
-- Vhdl Test Bench template for design  :  FreqDiv
-- 
-- Simulation tool : ModelSim-Altera (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY FreqDiv_vhd_tst IS
END FreqDiv_vhd_tst;
ARCHITECTURE FreqDiv_arch OF FreqDiv_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL clkInput : STD_LOGIC;
SIGNAL clkOutput0 : STD_LOGIC;
SIGNAL clkOutput1 : STD_LOGIC;
SIGNAL clkOutput2 : STD_LOGIC;
SIGNAL clkOutput3 : STD_LOGIC;
COMPONENT FreqDiv
	PORT (
	clkInput : IN STD_LOGIC;
	clkOutput0 : BUFFER STD_LOGIC;
	clkOutput1 : BUFFER STD_LOGIC;
	clkOutput2 : BUFFER STD_LOGIC;
	clkOutput3 : BUFFER STD_LOGIC
	);
END COMPONENT;
BEGIN
	i1 : FreqDiv
	PORT MAP (
-- list connections between master ports and signals
	clkInput => clkInput,
	clkOutput0 => clkOutput0,
	clkOutput1 => clkOutput1,
	clkOutput2 => clkOutput2,
	clkOutput3 => clkOutput3
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
    -- code that executes only once

    -- lines below could be an alternative to loop
--    clkInput <= '0';
--    wait for 50ns;
--    clkInput <= '1';
--    wait for 50ns;
--    clkInput <= '0';
--    wait for 50ns;
--    clkInput <= '1';
--    wait for 50ns;
--    clkInput <= '0';
--    wait for 50ns;
--    clkInput <= '1';
--    wait for 50ns;
--    clkInput <= '0';
--    wait for 50ns;
--    clkInput <= '1';
--    wait for 50ns;
--    clkInput <= '0';

    -- loop version
    clkInput <= '0'; -- Starting condition
    -- toggle the clk input x100 times
    for cnt_val in 0 to 99 loop
        --clkInput <= '0';
        --wait for 10ns;
        --clkInput <= '1';
        --wait for 10ns;
        wait for 10ns;
        clkInput <= NOT clkInput;
    end loop;

WAIT;   -- waits forever - the proces stucks here and is never reactivated
END PROCESS init;                                           
always : PROCESS                                              
-- optional sensitivity list                                  
-- (        )                                                 
-- variable declarations                                      
BEGIN                                                         
        -- code executes for every event on sensitivity list  
WAIT; -- waits forever - the proces stucks here and is never reactivated
END PROCESS always;                                          
END FreqDiv_arch;
