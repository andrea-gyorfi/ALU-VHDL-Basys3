----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/09/2025 11:32:20 PM
-- Design Name: 
-- Module Name: adder - Behavioral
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

entity adder is
    Port ( a : in STD_LOGIC_VECTOR (31 downto 0);
           b : in STD_LOGIC_VECTOR (31 downto 0);
           cin : in STD_LOGIC;
           sum : out STD_LOGIC_VECTOR (31 downto 0);
           cout : out STD_LOGIC);
end adder;

architecture Behavioral of adder is

signal carry_signals : std_logic_vector(32 downto 0);

component carry_block is
    generic(i : integer := 0);
    Port ( a : in STD_LOGIC_VECTOR (i downto 0);
           b : in STD_LOGIC_VECTOR (i downto 0);
           c0 : in STD_LOGIC;
           cout : out STD_LOGIC);
end component;

component bit_adder is
    Port ( a : in STD_LOGIC;
           b : in STD_LOGIC;
           cin : in STD_LOGIC;
           sum : out STD_LOGIC);
end component;

begin

carry_signals(0) <= cin;

gen_carries: for i in 0 to 31 generate
    carry_i: carry_block
      generic map(i => i)
      port map(
        a => a(i downto 0),
        b => b(i downto 0),
        c0 => cin,
        cout => carry_signals(i+1));
end generate;

gen_adders: for i in 0 to 31 generate
   adder_i: bit_adder
     port map(
        a => a(i),
        b => b(i),
        cin => carry_signals(i),
        sum => sum(i));
end generate;

cout <= carry_signals(32);

end Behavioral;
