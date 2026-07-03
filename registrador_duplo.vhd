library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity registrador_duplo is
    generic ( 
        n	: integer := 8
    );
    Port (
			clock		: 		in	STD_LOGIC;
			reset		: 		in	STD_LOGIC;

            loadtop     :       in STD_LOGIC;
			loadmr		:		in STD_LOGIC;
			carry 		:		in STD_LOGIC;
			
            top         :       in STD_LOGIC_VECTOR(n - 1 downto 0);
			mr			:		in STD_LOGIC_VECTOR(n - 1 downto 0);
			q			: 		out	STD_LOGIC_VECTOR(2 * n - 1 downto 0);
			q_top		:		out STD_LOGIC_VECTOR(n - 1 downto 0);
            q_bottom    :       out std_logic
            
    );
end registrador_duplo;

architecture arq of registrador_duplo is
    signal q_reg : STD_LOGIC_VECTOR(2*n - 1 downto 0) := (others => '0');
begin
    process(clock, reset)
    begin
        if reset = '1' then
            q_reg <= (others => '0');
        elsif rising_edge(clock) then
            if loadmr = '1' then
            --load
                    q_reg(2*n - 1 downto n) <= (others => '0');
                    q_reg(n - 1 downto 0) <= mr;
									
            elsif loadtop = '1' then
            --soma
                    q_reg <= carry & top & q_reg(n-1 downto 1);

			end if;
        end if;
    end process;

    q <= q_reg;
	q_top <= q_reg(2*n-1 downto n);
    q_bottom <= q_reg(0);

end arq;