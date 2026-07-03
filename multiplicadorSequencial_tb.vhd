library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity multiplicadorSequencial_tb is
end multiplicadorSequencial_tb;

architecture behavior of multiplicadorSequencial_tb is

    constant n : integer := 8;
    constant clk_period : time := 40 ns;

    signal clock    : STD_LOGIC := '0';
    signal reset    : STD_LOGIC := '0';
    signal MD       : STD_LOGIC_VECTOR(n - 1 downto 0) := (others => '0');
    signal MR       : STD_LOGIC_VECTOR(n - 1 downto 0) := (others => '0');
    signal PR       : STD_LOGIC_VECTOR(2*n - 1 downto 0);
    signal Finished : STD_LOGIC := '0';

begin

    uut: entity work.multiplicadorSequencial
        generic map (
            n => n
        )
        port map (
            clock    => clock,
            reset    => reset,
            MD       => MD,
            MR       => MR,
            PR       => PR,
            Finished => Finished
        );

    -- Clock
    clk_process : process
    begin
        clock <= '0';
        wait for clk_period/2;
        clock <= '1';
        wait for clk_period/2;
    end process;

    -- Processo de estímulos
    stim_proc: process
    begin
        --rst
        reset <= '1';
        wait for clk_period;
        reset <= '0';
        
        -- =============
        -- 5 * 6 = 30
        -- =============
        MD <= std_logic_vector(to_unsigned(5, n));
        MR <= std_logic_vector(to_unsigned(6, n));
        
        wait until Finished = '1';
        wait for clk_period;
        
        reset <= '1';
        wait for clk_period;
        reset <= '0';

        -- =================
        -- 15 * 10 = 150
        -- =================
        MD <= std_logic_vector(to_unsigned(15, n));
        MR <= std_logic_vector(to_unsigned(10, n));
        
        wait until Finished = '1';
        wait for clk_period;
        
        reset <= '1';
        wait for clk_period;
        reset <= '0';
        
        -- =================
        -- 255 * 2 = 510
        -- =================
        MD <= std_logic_vector(to_unsigned(255, n));
        MR <= std_logic_vector(to_unsigned(2, n));
        
        wait until Finished = '1';
        wait for clk_period;
        wait;
    end process;

end behavior;