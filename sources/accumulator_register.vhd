----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/24/2025 10:19:57 PM
-- Design Name: 
-- Module Name: accumulator_register - Behavioral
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

entity accumulator_register is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           load : in STD_LOGIC;
           data_in : in STD_LOGIC_VECTOR(63 downto 0);
           data_out : out STD_LOGIC_VECTOR(63 downto 0));
end accumulator_register;

architecture Behavioral of accumulator_register is

signal acc_reg : std_logic_vector(63 downto 0) := (others => '0');

begin
    
 process(clk, reset)
    begin
        if reset = '1' then
            acc_reg <= (others => '0');
        elsif rising_edge(clk) then
            if load = '1' then
                acc_reg <= data_in;
            end if;
        end if;
end process;

data_out <= acc_reg;

end Behavioral;
