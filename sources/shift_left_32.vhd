----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/10/2025 05:35:58 PM
-- Design Name: 
-- Module Name: shift_left_32 - Behavioral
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

entity shift_left_32 is
    Port ( data_in  : in  std_logic_vector(31 downto 0);
           data_out : out std_logic_vector(31 downto 0);
           en : in STD_LOGIC);
end shift_left_32;

architecture Behavioral of shift_left_32 is

begin

process(en)
    begin
        if en = '1' then
            data_out <= data_in(30 downto 0) & '0';
        end if;
    end process;

end Behavioral;
