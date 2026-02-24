library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity g58_sine_oscillator is
    Port (
        CLK    : in  STD_LOGIC;
        RESET  : in  STD_LOGIC;
        f      : in  signed(23 downto 0);  -- Q0.24   
        cosine : out signed(23 downto 0);
        sine   : out signed(23 downto 0)
    );
end g58_sine_oscillator;

architecture behavioral of g58_sine_oscillator is
    signal cos_reg : signed(23 downto 0);
    signal sin_reg : signed(23 downto 0);
begin
    process(RESET, CLK)
    variable mult1 : signed(47 downto 0);
    variable mult2 : signed(47 downto 0);
    variable f_times_sin : signed(23 downto 0);
    variable f_times_cos : signed(23 downto 0);
    variable cos_next : signed(23 downto 0);
	 variable sin_next : signed(23 downto 0);
    begin
	     if RESET = '1' then
            cos_reg <= (23 => '0', others => '1');
            sin_reg <= (others => '0');
        elsif rising_edge(CLK) then
				-- C[n+1] = C[n] - fS[n]
            mult1 := f * sin_reg;
            f_times_sin := mult1(47 downto 24);
            cos_next := cos_reg - f_times_sin;

				-- S[n+1] = S[n] + fC[n+1]
            mult2 := f * cos_next;
            f_times_cos := mult2(47 downto 24);
            sin_next := sin_reg + f_times_cos;

            cos_reg <= cos_next;
            sin_reg <= sin_next;
        end if;
    end process;

    cosine <= cos_reg;
    sine   <= sin_reg;

end behavioral;