library ieee;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity testbench is
end entity;

architecture tb of testbench is
component g58_sine_oscillator is
	Port (
      CLK    : in  STD_LOGIC;
      RESET  : in  STD_LOGIC;
      f      : in  signed(23 downto 0);
      cosine : out signed(23 downto 0);
		sine   : out signed(23 downto 0)
   );
end component;

	signal CLK     : std_logic := '0';
	signal RESET   : std_logic := '0';
	signal f       : signed(23 downto 0) := to_signed(7,24);
   signal cosine  : signed(23 downto 0);
	signal sine    : signed(23 downto 0);
	
	signal Nclocks : unsigned(23 downto 0) := (others => '0');

begin
	dut : g58_sine_oscillator
		port map (
			CLK    => CLK,
			RESET  => RESET,
			f      => f,
			cosine => cosine,
			sine   => sine
		);

		
	reset_gen : process
	begin
		reset <= '0';
		wait for 15 ns;
		reset <= '1';
		wait for 17 ns;
		reset <= '0';
		wait;
	end process;
	
	count_clocks : process(CLK, RESET)
   variable nc_next : unsigned(23 downto 0);
	begin
		if RESET = '1' then
			Nclocks <= (others => '0');
		elsif rising_edge(CLK) then
			nc_next := Nclocks + 1;
			Nclocks <= nc_next;
			if RESET='0' and Nclocks = 10 then
				assert cosine = to_signed(8388607,24) severity error;
				assert sine   = to_signed(30,24)      severity error;
			end if;
		end if;
   end process;
	
	clock : process
	begin
		while true loop
			clk <= '0';
			wait for 5 ns;
			clk <= '1';
			wait for 5 ns;
		end loop;
	end process;
	
	monitor : process
	constant COS_RESET : signed(23 downto 0) := (23 => '0', others => '1');
  	constant SIN_RESET : signed(23 downto 0) := (others => '0');
   begin
		wait until RESET = '1';
      wait for 1 ns;
      assert (sine = SIN_RESET and cosine = COS_RESET)
         report "ERROR: During RESET=1, outputs not at required reset values."
         severity error;
	end process;
	
end architecture;