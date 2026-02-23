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
	signal f       : signed(23 downto 0) := ';
   signal cosine  : signed(23 downto 0);
	signal sine    : signed(23 downto 0);
	
   constant COS_RESET : signed(23 downto 0) := (23 => '0', others => '1');
   constant SIN_RESET : signed(23 downto 0) := (others => '0');

begin
	dut : g58_sine_oscillator
		port map (
			CLK    => CLK,
			RESET  => RESET,
			f      => f,
			cosine => cosine,
			sine   => sine
		);
	 
	clock : process
	begin
		clk <= '0';
		wait for 5 ns;
		clk <= '1';
		wait for 5 ns;
	end process;

	reset_gen : process
	begin
		reset <= '0';
		wait for 15 ns;
		reset <= '1';
		wait for 17 ns;
		reset <= '0';
		wait;
	end process;
  
	monitor : process
   begin
		wait until reset = '1';
		wait for 0 ns;  -- allow delta cycle for async reset to propagate
		assert (sine = SIN_RESET and cosine = COS_RESET)
			report "ERROR: During reset, Sine/Cosine not at required reset values."
			severity error;
	end process;

end architecture;