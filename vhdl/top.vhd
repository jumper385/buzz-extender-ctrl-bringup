library ieee;
use ieee.std_logic_1164.all;

entity top is
	port (
		dev_sel_i : in std_logic;
		clk_100mhz_i : in std_logic;
		lt_tx_o : out std_logic;
		sys_rstn_i : in std_logic;

		led_r_o : out std_logic;
		led_g_o : out std_logic;
		led_b_o : out std_logic;

		-- ULPI Interface
		ulpi_rst_o : out std_logic;
		ulpi_clk_i : in std_logic;
		ulpi_stp_o : out std_logic;
		ulpi_dir_i : in std_logic;
		ulpi_nxt_i : in std_logic;
		ulpi_data_io : inout std_logic_vector(7 downto 0);

		-- aux usb phy 
		usb_aux_dp : inout std_logic;
		usb_aux_dn : inout std_logic;
		usb_aux_ctrl_host : out std_logic;
		usb_aux_ctrl_ls : out std_logic;

		-- main usb phy 
		usb_main_dp : inout std_logic;
		usb_main_dn : inout std_logic;
		usb_main_ctrl_host : out std_logic;
		usb_main_ctrl_ls : out std_logic

	);
end top;

architecture rtl of top is

	-- ulpi fsm 
	type ulpi_fsm_states is (IDLE, CONFIG_FS);
	signal ulpi_cs, ulpi_ns : ulpi_fsm_states;

begin
	ulpi_rst_o <= '1';

	led_r_o <= dev_sel_i;
	led_g_o <= dev_sel_i;
	led_b_o <= dev_sel_i;

	lt_tx_o <= ulpi_clk_i;

	usb_aux_ctrl_host <= '1';
	usb_aux_ctrl_ls <= '0';

	usb_main_ctrl_host <= '0';
	usb_main_ctrl_ls <= '0';

end architecture;
