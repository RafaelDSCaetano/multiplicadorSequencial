library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity mux is
    generic ( 
        n	: integer := 8
    );
    Port (
        a	    : in	STD_LOGIC_VECTOR(n - 1 downto 0);
        b		: in	STD_LOGIC_VECTOR(n - 1 downto 0);
        sel     : in    STD_LOGIC;
        q		: out	STD_LOGIC_VECTOR(n - 1 downto 0)
    );
end mux;

architecture arq of mux is
begin
    process(sel, a, b)
    begin
		case sel is
		  
			when '0' => 
				 q <= a;
			when '1' => 
				 q <= b;
					 
			when others => 
				 q <= (others => '0'); 
        end case;
    end process;
end arq;