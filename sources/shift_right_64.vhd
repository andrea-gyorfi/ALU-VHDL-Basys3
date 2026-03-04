----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/10/2025 05:34:51 PM
-- Design Name: 
-- Module Name: shift_right_64 - Behavioral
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

entity shift_right_64 is
    Port ( data_in  : in  std_logic_vector(63 downto 0);
           data_out : out std_logic_vector(63 downto 0);
           en : in STD_LOGIC);
end shift_right_64;

architecture Behavioral of shift_right_64 is

begin

process(en)
    begin
        if en = '1' then
            data_out <= '0' & data_in(63 downto 1);
        end if;
    end process;


end Behavioral;
