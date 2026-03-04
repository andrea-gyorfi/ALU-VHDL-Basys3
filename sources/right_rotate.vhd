----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/10/2025 12:34:18 AM
-- Design Name: 
-- Module Name: right_rotate - Behavioral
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

entity right_rotate is
    Port ( clk : in STD_LOGIC;
           right : in STD_LOGIC;
           a : in STD_LOGIC_VECTOR(31 downto 0);
           res : out STD_LOGIC_VECTOR(31 downto 0));
end right_rotate;

architecture Behavioral of right_rotate is

signal ff_q : std_logic_vector(31 downto 0);
signal mux_out : std_logic_vector(31 downto 0);

component D_ff is
    Port ( clk : in STD_LOGIC;
           D : in STD_LOGIC;
           Q : out STD_LOGIC);
end component;

component mux2to1 is
    Port ( a : in STD_LOGIC;
           b : in STD_LOGIC;
           sel : in STD_LOGIC;
           y : out STD_LOGIC);
end component;

begin

gen_mux: for i in 0 to 31 generate
    mux_inst: mux2to1
        port map(
            sel => right,
            a => a(i),
            b => ff_q((i+1) mod 32), 
            y => mux_out(i));
end generate;

gen_ff: for i in 0 to 31 generate
    ff_inst: D_ff
        port map(
            clk => clk,
            d => mux_out(i),
            q => ff_q(i));
end generate;

res <= ff_q;

end Behavioral;
