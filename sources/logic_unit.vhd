----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/10/2025 12:13:08 AM
-- Design Name: 
-- Module Name: logic_unit - Behavioral
-- Project Name: 
-- Target Devices: 
-- Tool Versions: 
-- Description: 
-- 
-- Dependencies: 
-- 
-- Revision:
-- Revision 0.01 - File Created
-- Additional Comments:
-- 
----------------------------------------------------------------------------------


library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity logic_unit is
    Port ( a : in STD_LOGIC_VECTOR (31 downto 0);
           b : in STD_LOGIC_VECTOR (31 downto 0);
           res : out STD_LOGIC_VECTOR (31 downto 0);
           sel_op : in STD_LOGIC_VECTOR (2 downto 0);
           left : in STD_LOGIC;
           right : in STD_LOGIC;
           clk : in STD_LOGIC;
           flags : out STD_LOGIC_VECTOR (6 downto 0));
end logic_unit;

architecture Behavioral of logic_unit is

signal and_res : STD_LOGIC_VECTOR(31 downto 0);
signal or_res : STD_LOGIC_VECTOR(31 downto 0);
signal not_res : STD_LOGIC_VECTOR(31 downto 0);
signal rol_res : STD_LOGIC_VECTOR(31 downto 0);
signal ror_res : STD_LOGIC_VECTOR(31 downto 0);
signal temp_res : std_logic_vector(31 downto 0);

component logical_and is
    Port ( a : in STD_LOGIC;
           b : in STD_LOGIC;
           res : out STD_LOGIC);
end component;

component logical_or is
    Port ( a : in STD_LOGIC;
           b : in STD_LOGIC;
           res : out STD_LOGIC);
end component;

component logical_not is
    Port ( a : in STD_LOGIC;
           not_a : out STD_LOGIC);
end component;

component left_rotate is
    Port ( clk : in STD_LOGIC;
           left : in STD_LOGIC;
           a : in STD_LOGIC_VECTOR (31 downto 0);
           res : out STD_LOGIC_VECTOR (31 downto 0));
end component;

component right_rotate is
    Port ( clk : in STD_LOGIC;
           right : in STD_LOGIC;
           a : in STD_LOGIC_VECTOR(31 downto 0);
           res : out STD_LOGIC_VECTOR(31 downto 0));
end component;

begin

gen_and: for i in 0 to 31 generate
  and_inst: logical_and
    port map(
      a => a(i),
      b => b(i),
      res => and_res(i));
end generate;

gen_or: for i in 0 to 31 generate
  or_inst: logical_or
    port map(
      a => a(i),
      b => b(i),
      res => or_res(i));
end generate;

gen_not: for i in 0 to 31 generate
  not_inst: logical_not
    port map(
      a => a(i),
      not_a => not_res(i));
end generate;


rol_inst: left_rotate
    port map(
        clk => clk,
        left => left,   
        a => a, 
        res => rol_res);

ror_inst: right_rotate
    port map(
        clk => clk,
        right => right,   
        a => a, 
        res => ror_res);

process(sel_op, and_res, or_res, not_res, rol_res, ror_res)
begin
    case sel_op is
        when "000" => temp_res <= and_res;
        when "001" => temp_res <= or_res;
        when "010" => temp_res <= not_res;
        when "011" => temp_res <= rol_res;
        when "100" => temp_res <= ror_res;
        when others => temp_res <= (others => '0');
    end case;
end process;


res <= temp_res;

flags(0) <= '1' when temp_res = x"00000000" else '0';  --zero
flags(1) <= '0';  --carry
flags(2) <= temp_res(0) xor temp_res(1) xor temp_res(2) xor temp_res(3) xor
            temp_res(4) xor temp_res(5) xor temp_res(6) xor temp_res(7) xor
            temp_res(8) xor temp_res(9) xor temp_res(10) xor temp_res(11) xor
            temp_res(12) xor temp_res(13) xor temp_res(14) xor temp_res(15) xor
            temp_res(16) xor temp_res(17) xor temp_res(18) xor temp_res(19) xor
            temp_res(20) xor temp_res(21) xor temp_res(22) xor temp_res(23) xor
            temp_res(24) xor temp_res(25) xor temp_res(26) xor temp_res(27) xor
            temp_res(28) xor temp_res(29) xor temp_res(30) xor temp_res(31);  --parity
flags(3) <= '0';  --overflow               
flags(4) <= '0';  --auxiliary carry
flags(5) <= temp_res(31);  --sign
flags(6) <= '0';  --div by 0

end Behavioral;
