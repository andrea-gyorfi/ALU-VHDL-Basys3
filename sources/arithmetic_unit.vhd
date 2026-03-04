----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/09/2025 11:01:12 PM
-- Design Name: 
-- Module Name: arithmetic_unit - Behavioral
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

entity arithmetic_unit is
    Port ( a : in STD_LOGIC_VECTOR (31 downto 0);
           b : in STD_LOGIC_VECTOR (31 downto 0);
           res : out STD_LOGIC_VECTOR (31 downto 0);
           sub : in STD_LOGIC;
           neg : in STD_LOGIC;
           flags : out STD_LOGIC_VECTOR (6 downto 0));
end arithmetic_unit;

architecture Behavioral of arithmetic_unit is

signal x : std_logic_vector(31 downto 0);
signal y : std_logic_vector(31 downto 0);
signal cin_adder : std_logic;
signal cout : std_logic;
signal temp_res : std_logic_vector(31 downto 0);

component adder is
    Port ( a : in std_logic_vector(31 downto 0);
           b : in std_logic_vector(31 downto 0);
           cin : in std_logic;
           sum : out std_logic_vector(31 downto 0);
           cout : out std_logic );
end component;

begin

x <= a when neg = '0' else not a;
y <= b when sub = '0' else not b;
cin_adder <= sub;


adder_inst: adder port map(
                    a => x,
                    b => y,
                    cin => cin_adder,
                    sum => temp_res,
                    cout => cout);
           
res <= temp_res;           
                    
flags(0) <= '1' when temp_res = x"00000000" else '0'; --zero
flags(1) <= cout; --carry
flags(2) <= temp_res(0) xor temp_res(1) xor temp_res(2) xor temp_res(3) xor
             temp_res(4) xor temp_res(5) xor temp_res(6) xor temp_res(7) xor
             temp_res(8) xor temp_res(9) xor temp_res(10) xor temp_res(11) xor
             temp_res(12) xor temp_res(13) xor temp_res(14) xor temp_res(15) xor
             temp_res(16) xor temp_res(17) xor temp_res(18) xor temp_res(19) xor
             temp_res(20) xor temp_res(21) xor temp_res(22) xor temp_res(23) xor
             temp_res(24) xor temp_res(25) xor temp_res(26) xor temp_res(27) xor
             temp_res(28) xor temp_res(29) xor temp_res(30) xor temp_res(31); --parity
flags(3) <= (x(31) and y(31) and not temp_res(31)) or (not x(31) and not y(31) and temp_res(31)); --overflow
flags(4) <= (x(3) and y(3)) or ((x(3) xor y(3)) and cin_adder); --auxiliary carry
flags(5) <= temp_res(31); --sign
flags(6) <= '0';  --div by 0


end Behavioral;
