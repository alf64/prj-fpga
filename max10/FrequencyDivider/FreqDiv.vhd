-- This project is a Frequency Divider

-- 1x Input: Clock (10MHz)
-- 4x Output:
--  * clock divided by 20M (therefore 0,5Hz signal)
--  * clock divided by 10M (therefore 1Hz signal)
--  * clock divided by 5MHz (therefore 2Hz signal)
--  * clock divided by 2MHz (therefore 5Hz signal)
-- The duty cycle on each output is 50%.

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY FreqDiv IS
PORT(
    clkInput        : IN STD_LOGIC;
    clkOutput0      : OUT STD_LOGIC := '0'; -- default state for all outputs is '0'
    clkOutput1      : OUT STD_LOGIC := '0';
    clkOutput2      : OUT STD_LOGIC := '0';
    clkOutput3      : OUT STD_LOGIC := '0');
END ENTITY FreqDiv;

-- The testArc is a test architecture that uses different (smaller) clock divisions to support easier testbench simulation
-- (The timings are easier to observe and understand)
-- The following is assumed in this architecture:
--  * clkInput is a clock signal of some unspecified frequency
--  * clkOutput0 is the input frequency divided by 2
--  * clkOutput1 is the input frequency divided by 4
--  * clkOutput2 is the input frequency divided by 8
--  * clkOutput3 is the input frequency divided by 16
ARCHITECTURE testArc OF FreqDiv IS
BEGIN
    PROCESS(clkInput)
        VARIABLE cnt   : INTEGER := 0;
    BEGIN
        IF falling_edge(clkInput) THEN
            cnt := cnt + 1;
            clkOutput0 <= NOT clkOutput0;       -- divided by 2 by default as we only toggle it on one edge and do nothing on the other
            IF cnt = 2 THEN
                clkOutput1 <= NOT clkOutput1;   -- divided by 4
            ELSIF cnt = 4 THEN
                clkOutput2 <= NOT clkOutput2;   -- divided by 8
            ELSIF cnt = 8 THEN
                clkOutput3 <= NOT clkOutput3;   -- divided by 16
                cnt := 0;
            -- else: do nothing
            END IF;
        END IF;
        
    END PROCESS;
    
END ARCHITECTURE testArc;
