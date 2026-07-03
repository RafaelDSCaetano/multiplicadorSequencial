library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity somador is
    generic ( 
        n	: integer := 8
    );
    Port (
        a	    : in	STD_LOGIC_VECTOR(n - 1 downto 0);
        b		: in	STD_LOGIC_VECTOR(n - 1 downto 0);
        q		: out	STD_LOGIC_VECTOR(n - 1 downto 0);
        carry   : out   STD_LOGIC
    );
end somador;

architecture arq of somador is
signal result : STD_LOGIC_VECTOR(n downto 0);
begin

    result <= std_logic_vector(unsigned('0' & a) + unsigned('0' & b));
    carry <= result(n);
    q <= result(n-1 downto 0);
end arq;