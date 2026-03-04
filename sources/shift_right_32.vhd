----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/10/2025 10:23:32 AM
-- Design Name: 
-- Module Name: shift_right_32 - Behavioral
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

entity shift_right_32 is
    Port ( data_in  : in  std_logic_vector(31 downto 0);
           data_out : out std_logic_vector(31 downto 0);
           reset : in std_logic;
           clk : in std_logic;
           en : in STD_LOGIC);
end shift_right_32;

architecture Behavioral of shift_right_32 is

begin

process(clk, reset)
    begin
        if reset = '1' then
        data_out <= (others => '0');
    elsif rising_edge(clk) then
        if en = '1' then
            data_out <= '0' & data_in(31 downto 1);
        else
            data_out <= data_in;
        end if;
    end if;
    end process;


end Behavioral;
