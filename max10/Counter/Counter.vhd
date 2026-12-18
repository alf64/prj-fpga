-- File: Counter.vhd

LIBRARY IEEE;
USE IEEE.STD_LOGIC_1164.ALL;
USE IEEE.NUMERIC_STD.ALL;

ENTITY counter IS
    GENERIC (
        N : INTEGER := 24; -- bit width of counter
        M : INTEGER := 10 -- bit widht of output
    );
    PORT (
        CLK : IN STD_LOGIC; 
        RST_N : IN STD_LOGIC;
        ENA : IN STD_LOGIC;
        Q : OUT STD_LOGIC_VECTOR(M - 1 DOWNTO 0);
        MAX_REACHED : OUT STD_LOGIC
    );
END ENTITY;

ARCHITECTURE rtl of counter IS
    CONSTANT MAX_VALUE : unsigned(N - 1 DOWNTO 0) := (OTHERS => '1');
    SIGNAL count : unsigned(N - 1 DOWNTO 0) := (OTHERS => '0');
BEGIN

    PROCESS (CLK, RST_N)
    BEGIN
        IF RST_N = '0' THEN
            count <= (OTHERS => '0');
        ELSIF rising_edge(CLK) THEN
            IF ENA = '1' THEN
                count <= count + 1;
            END IF;
        END IF;
    END PROCESS;

    Q <= STD_LOGIC_VECTOR(count(count'left DOWNTO count'left - M + 1));
    MAX_REACHED <= '1' WHEN count = MAX_VALUE ELSE '0';

END ARCHITECTURE;
