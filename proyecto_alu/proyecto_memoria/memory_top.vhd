library ieee;
use ieee.std_logic_1164.all;

entity memory_top is
	port
	(
		address  : in  std_logic_vector(7 downto 0); -- SW0 a SW7
		data_in  : in  std_logic_vector(7 downto 0); -- Dipswitch externo (GPIO0)
		writn    : in  std_logic;                    -- SW8
		reset    : in  std_logic;                    -- SW9
		clock    : in  std_logic;                    -- PIN_G21 (50 MHz)
		leds_dip : out std_logic_vector(7 downto 0); -- LEDG0 a LEDG7 (refleja data_in)
		HEX3     : out std_logic_vector(6 downto 0); -- data_out alto
		HEX2     : out std_logic_vector(6 downto 0); -- data_out bajo
		HEX1     : out std_logic_vector(6 downto 0); -- address alto
		HEX0     : out std_logic_vector(6 downto 0)  -- address bajo
	);
end memory_top;

architecture arch_memory_top of memory_top is

	component memory is
		port
		(
			address     : in  std_logic_vector(7 downto 0);
			data_in     : in  std_logic_vector(7 downto 0);
			writn       : in  std_logic;
			clock       : in  std_logic;
			reset       : in  std_logic;
			port_in_00  : in  std_logic_vector(7 downto 0);
			port_in_01  : in  std_logic_vector(7 downto 0);
			port_in_02  : in  std_logic_vector(7 downto 0);
			port_in_03  : in  std_logic_vector(7 downto 0);
			port_in_04  : in  std_logic_vector(7 downto 0);
			port_in_05  : in  std_logic_vector(7 downto 0);
			port_in_06  : in  std_logic_vector(7 downto 0);
			port_in_07  : in  std_logic_vector(7 downto 0);
			port_in_08  : in  std_logic_vector(7 downto 0);
			port_in_09  : in  std_logic_vector(7 downto 0);
			port_in_10  : in  std_logic_vector(7 downto 0);
			port_in_11  : in  std_logic_vector(7 downto 0);
			port_in_12  : in  std_logic_vector(7 downto 0);
			port_in_13  : in  std_logic_vector(7 downto 0);
			port_in_14  : in  std_logic_vector(7 downto 0);
			port_in_15  : in  std_logic_vector(7 downto 0);
			port_out_00 : out std_logic_vector(7 downto 0);
			port_out_01 : out std_logic_vector(7 downto 0);
			port_out_02 : out std_logic_vector(7 downto 0);
			port_out_03 : out std_logic_vector(7 downto 0);
			port_out_04 : out std_logic_vector(7 downto 0);
			port_out_05 : out std_logic_vector(7 downto 0);
			port_out_06 : out std_logic_vector(7 downto 0);
			port_out_07 : out std_logic_vector(7 downto 0);
			port_out_08 : out std_logic_vector(7 downto 0);
			port_out_09 : out std_logic_vector(7 downto 0);
			port_out_10 : out std_logic_vector(7 downto 0);
			port_out_11 : out std_logic_vector(7 downto 0);
			port_out_12 : out std_logic_vector(7 downto 0);
			port_out_13 : out std_logic_vector(7 downto 0);
			port_out_14 : out std_logic_vector(7 downto 0);
			port_out_15 : out std_logic_vector(7 downto 0);
			data_out    : out std_logic_vector(7 downto 0)
		);
	end component;

	component deco_hex_8bit is
		port
		(
			data_in  : in  std_logic_vector(7 downto 0);
			seg_high : out std_logic_vector(6 downto 0);
			seg_low  : out std_logic_vector(6 downto 0)
		);
	end component;

	signal mem_data_out : std_logic_vector(7 downto 0);
	constant ZERO_BYTE  : std_logic_vector(7 downto 0) := (others => '0');

begin

	leds_dip <= data_in;

	U_MEM : memory
		port map (
			address     => address,
			data_in     => data_in,
			writn       => writn,
			clock       => clock,
			reset       => reset,
			port_in_00  => ZERO_BYTE,
			port_in_01  => ZERO_BYTE,
			port_in_02  => ZERO_BYTE,
			port_in_03  => ZERO_BYTE,
			port_in_04  => ZERO_BYTE,
			port_in_05  => ZERO_BYTE,
			port_in_06  => ZERO_BYTE,
			port_in_07  => ZERO_BYTE,
			port_in_08  => ZERO_BYTE,
			port_in_09  => ZERO_BYTE,
			port_in_10  => ZERO_BYTE,
			port_in_11  => ZERO_BYTE,
			port_in_12  => ZERO_BYTE,
			port_in_13  => ZERO_BYTE,
			port_in_14  => ZERO_BYTE,
			port_in_15  => ZERO_BYTE,
			port_out_00 => open,
			port_out_01 => open,
			port_out_02 => open,
			port_out_03 => open,
			port_out_04 => open,
			port_out_05 => open,
			port_out_06 => open,
			port_out_07 => open,
			port_out_08 => open,
			port_out_09 => open,
			port_out_10 => open,
			port_out_11 => open,
			port_out_12 => open,
			port_out_13 => open,
			port_out_14 => open,
			port_out_15 => open,
			data_out    => mem_data_out
		);

	U_DECO_DATA : deco_hex_8bit
		port map (
			data_in  => mem_data_out,
			seg_high => HEX3,
			seg_low  => HEX2
		);

	U_DECO_ADDR : deco_hex_8bit
		port map (
			data_in  => address,
			seg_high => HEX1,
			seg_low  => HEX0
		);

end arch_memory_top;