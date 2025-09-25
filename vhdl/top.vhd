library ieee;
use ieee.std_logic_1164.all;

entity top is
	port (
		-- system config inputs
		rst_i : in std_logic;
		clk_100mhz_i : in std_logic;

		-- inputs
		dev_sel_i: in std_logic;

		-- outputs
		led_r_o : out std_logic;
		led_g_o : out std_logic;
		led_b_o : out std_logic
	);
end top;

architecture rtl of top is
begin

	process (clk_100mhz_i, rst_i)
	begin
		if rst_i = '0' then
			led_r_o <= '1';
			led_g_o <= '1';
			led_b_o <= '1';
		elsif rising_edge(clk_100mhz_i) then
			led_r_o <= dev_sel_i;
			led_g_o <= dev_sel_i;
			led_b_o <= dev_sel_i;
		end if;

	end process;

end architecture;
