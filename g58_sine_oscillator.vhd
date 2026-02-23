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
    -- Z^-1 registers
    signal cos_reg : signed(23 downto 0);
    signal sin_reg : signed(23 downto 0);

    -- Multiplier results (48-bit)
    signal mult1 : signed(47 downto 0);
    signal mult2 : signed(47 downto 0);

    -- Scaled results (back to Q0.24)
    signal f_times_sin : signed(23 downto 0);
    signal f_times_cos : signed(23 downto 0);

    -- Next-state signals
    signal cos_next : signed(23 downto 0);
    signal sin_next : signed(23 downto 0);

begin
    process(RESET, CLK)
    begin
	     if RESET = '1' then
            cos_reg <= (23 => '0', others => '1');
            sin_reg <= (others => '0');
        elsif rising_edge(CLK) then
            mult1 <= f * sin_reg;
            f_times_sin <= mult1(47 downto 24);
				-- C[n+1] = C[n] - fS[n]
            cos_next <= cos_reg + f_times_sin;

            mult2 <= f * cos_next;
            f_times_cos <= mult2(47 downto 24);
				-- S[n+1] = S[n] + fC[n+1]
            sin_next <= sin_reg - f_times_cos;

            cos_reg <= cos_next;
            sin_reg <= sin_next;
        end if;
    end process;

    cosine <= cos_reg;
    sine   <= sin_reg;

end behavioral;