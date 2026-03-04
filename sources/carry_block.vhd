----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/09/2025 11:24:39 PM
-- Design Name: 
-- Module Name: carry_block - Behavioral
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

entity carry_block is
    generic(i : integer := 0);
    Port ( a : in STD_LOGIC_VECTOR (i downto 0);
           b : in STD_LOGIC_VECTOR (i downto 0);
           c0 : in STD_LOGIC;
           cout : out STD_LOGIC);
end carry_block;

architecture Behavioral of carry_block is

signal g, p : std_logic_vector(i downto 0);
signal carry_terms : std_logic_vector(i downto 0);

begin

gen_pg: for j in 0 to i generate
    g(j) <= a(j) and b(j);
    p(j) <= a(j) xor b(j);
end generate;

process(g, p, c0)
    variable temp : std_logic;
     begin
        temp := g(0) or (p(0) and c0);
        for j in 1 to i loop
            temp := g(j) or (p(j) and temp);
        end loop;
        cout <= temp;
end process;

end Behavioral;
