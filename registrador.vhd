library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity registrador is
    generic ( 
        n	: integer := 8
    );
    Port (
        clock	: in	STD_LOGIC;
        reset	: in	STD_LOGIC;
        load	: in	STD_LOGIC;
        d		: in	STD_LOGIC_VECTOR(n - 1 downto 0);
        q		: out	STD_LOGIC_VECTOR(n - 1 downto 0)
    );
end registrador;

architecture arq of registrador is
    signal q_reg : STD_LOGIC_VECTOR(n - 1 downto 0) := (others => '0');
begin
    process(clock, reset)
    begin
        if reset = '1' then
            q_reg <= (others => '0');
        elsif rising_edge(clock) then
            if load = '1' then
                q_reg <= d;
            end if;
        end if;
    end process;

    q <= q_reg;
end arq;