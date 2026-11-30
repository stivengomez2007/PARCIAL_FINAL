library ieee;
use ieee.std_logic_1164.all;

entity alu_top is
	port
	(
		A       : in  std_logic_vector(7 downto 0); -- SW0 a SW7
		B       : in  std_logic_vector(7 downto 0); -- Dipswitch externo (8 bits)
		ALU_Sel : in  std_logic_vector(2 downto 0); -- SW8, SW9 y GPIO0_D0
		NZVC    : out std_logic_vector(3 downto 0); -- LEDG3(N), LEDG2(Z), LEDG1(V), LEDG0(C)
		HEX3    : out std_logic_vector(6 downto 0); -- Resultado ALU (dígito alto)
		HEX2    : out std_logic_vector(6 downto 0); -- Resultado ALU (dígito bajo)
		HEX1    : out std_logic_vector(6 downto 0); -- Registro B (dígito alto)
		HEX0    : out std_logic_vector(6 downto 0)  -- Registro B (dígito bajo)
	);
end alu_top;

architecture behavior of alu_top is

	component alu is
		port
		(
			A       : in  std_logic_vector(7 downto 0);
			B       : in  std_logic_vector(7 downto 0);
			ALU_Sel : in  std_logic_vector(2 downto 0);
			NZVC    : out std_logic_vector(3 downto 0);
			Result  : out std_logic_vector(7 downto 0)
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

	signal res      : std_logic_vector(7 downto 0);
	signal flags_in : std_logic_vector(3 downto 0);

begin

	ALU1 : alu
		port map (
			A       => A,
			B       => B,
			ALU_Sel => ALU_Sel,
			NZVC    => flags_in,
			Result  => res
		);

	-- Garantiza que NZVC(3) (LEDG3) encienda siempre que el resultado sea negativo (bit 7 = '1')
	NZVC(3)          <= res(7);
	NZVC(2 downto 0) <= flags_in(2 downto 0);

	DEC1 : deco_hex_8bit
		port map (
			data_in  => res,
			seg_high => HEX3,
			seg_low  => HEX2
		);

	DEC2 : deco_hex_8bit
		port map (
			data_in  => B,
			seg_high => HEX1,
			seg_low  => HEX0
		);

end behavior;