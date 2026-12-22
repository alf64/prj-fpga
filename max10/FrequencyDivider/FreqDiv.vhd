-- This project is a Frequency Divider with 4 outputs

-- 1x Input: Clock (10MHz for MAXimator devkit)
-- 4x Output:
--  * clock divided by 20M (therefore 0,5Hz signal)
--  * clock divided by 10M (therefore 1Hz signal)
--  * clock divided by 5M (therefore 2Hz signal)
--  * clock divided by 2M (therefore 5Hz signal)
-- The duty cycle on each output is 50%.

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY FreqDiv IS
-- divisions here.
GENERIC(
    NDiv0        : NATURAL := 20000000; -- for test bench set it to: 2. For hw set it to: 20000000 (20M).
    NDiv1        : NATURAL := 10000000; -- for test bench set it to: 4. For hw set it to: 10000000 (10M).
    NDiv2        : NATURAL := 5000000; -- for test bench set it to: 8. For hw set it to:  5000000 (5M).
    NDiv3        : NATURAL := 2000000 -- for test bench set it to: 16. For hw set it to: 2000000 (2M).
);
PORT(
    clkInput        : IN STD_LOGIC;
    clkOutput0      : OUT STD_LOGIC := '0'; -- default state for all outputs is '0'
    clkOutput1      : OUT STD_LOGIC := '0';
    clkOutput2      : OUT STD_LOGIC := '0';
    clkOutput3      : OUT STD_LOGIC := '0'
);
END ENTITY FreqDiv;

-- clkInput is a clock signal of some unspecified frequency
-- clkOutput0 is the input frequency divided by NDiv0
-- clkOutput1 is the input frequency divided by NDiv1
-- clkOutput2 is the input frequency divided by NDiv2
-- clkOutput3 is the input frequency divided by NDiv3
ARCHITECTURE testArc OF FreqDiv IS
BEGIN
    PROCESS(clkInput)
        VARIABLE cnt        : INTEGER := 0;
        VARIABLE divRest0   : INTEGER := 0;
        VARIABLE divRest1   : INTEGER := 0;
        VARIABLE divRest2   : INTEGER := 0;
        VARIABLE divRest3   : INTEGER := 0;
    BEGIN
        IF falling_edge(clkInput) THEN
            cnt := cnt + 1;
            divRest0 := cnt mod (NDiv0 / 2);
            divRest1 := cnt mod (NDiv1 / 2);
            divRest2 := cnt mod (NDiv2 / 2);
            divRest3 := cnt mod (NDiv3 / 2);

            IF divRest0 = 0 THEN
                clkOutput0 <= NOT clkOutput0;
            END IF;

            IF divRest1 = 0 THEN
                clkOutput1 <= NOT clkOutput1;
            END IF;

            IF divRest2 = 0 THEN
                clkOutput2 <= NOT clkOutput2;
            END IF;

            IF divRest3 = 0 THEN
                clkOutput3 <= NOT clkOutput3;
                cnt := 0;
            END IF;

        END IF; -- falling edge
        
    END PROCESS;
    
END ARCHITECTURE testArc;
