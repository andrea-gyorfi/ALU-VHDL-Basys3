----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/10/2025 06:23:24 PM
-- Design Name: 
-- Module Name: negation_circuit - Behavioral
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
use IEEE.STD_LOGIC_UNSIGNED.ALL;
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity negation_circuit is
    generic (n : integer := 32);
    Port ( data_in : in STD_LOGIC_VECTOR(n-1 downto 0);
           data_out : out STD_LOGIC_VECTOR(n-1 downto 0);
           en : in STD_LOGIC);
end negation_circuit;

architecture Behavioral of negation_circuit is

begin

data_out <= (not data_in + 1) when en = '1' else data_in;

end Behavioral;
