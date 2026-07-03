library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity multiplicadorSequencial is
    generic ( 
        n	: integer := 8
    );
    Port (
            clock         :   in  STD_LOGIC;
            reset         :   in  STD_LOGIC;
			      MD	   		    :   in	STD_LOGIC_VECTOR(n - 1 downto 0);
			      MR				    :   in	STD_LOGIC_VECTOR(n - 1 downto 0);
			      PR				    :   out	STD_LOGIC_VECTOR(2*n - 1 downto 0);
			      Finished   	  :   out STD_LOGIC  := '0'
    );
end multiplicadorSequencial;

architecture arq of multiplicadorSequencial is

    signal md_mux           : STD_LOGIC_VECTOR(n - 1 downto 0);
    signal mr_mux           : STD_LOGIC;
    signal mux_somador      : STD_LOGIC_VECTOR(n - 1 downto 0);

    signal regduplo_somador : STD_LOGIC_VECTOR(n - 1 downto 0);
    signal somador_regduplo : STD_LOGIC_VECTOR(n-1 downto 0);
    signal carry            : STD_LOGIC;
	 
    signal load             :   STD_LOGIC := '0';
    signal loadtop          :   STD_LOGIC := '0';

    type state_type is (s0, s1, s2);
    signal state            : state_type;
    signal counter          : integer range 0 to n;
	 

begin

    registrador_inst: entity work.registrador
    generic map (
      n => n
    )
    port map (
      clock => clock,
      reset => reset,
      load  => load,
      d     => MD,
      q     => md_mux
    );

    mux_inst: entity work.mux
    generic map (
      n => n
    )
    port map (
      a   => (others => '0'),
      b   => md_mux,
      sel => mr_mux,
      q   => mux_somador
    );


    somador_inst: entity work.somador
    generic map (
      n => n
    )
    port map (
      a     => mux_somador,
      b     => regduplo_somador,
      q     => somador_regduplo,
      carry => carry
    );

    registrador_duplo_inst: entity work.registrador_duplo
    generic map (
      n => n
    )
    port map (
      clock   => clock,
      reset   => reset,
      loadtop => loadtop,
      loadmr  => load,
      carry   => carry,
      top     => somador_regduplo,
      mr      => mr,
      q       => pr,
      q_top   => regduplo_somador,
      q_bottom => mr_mux
    );

    process(reset, clock)
    begin
      if reset = '1' then
        Finished <= '0';
        state <= s0;
      elsif (rising_edge(clock)) then
        case state is
          when s0=>
          --start
            counter <= 0;
            Finished <= '0';
            load <= '1';
						state <= s1;
				  when s1=>
          load <= '0';
          --soma
				  	if counter = n then
              loadtop <= '0';
						  state <= s2;
					  else
              counter <= counter + 1;
              loadtop <= '1';
              state <= s1;
					  end if;
          when s2 =>
          --finished
            Finished <= '1';
            state <= s2;
			  end case;
		  end if;

    end process;
end arq;