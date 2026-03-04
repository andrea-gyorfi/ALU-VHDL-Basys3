----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/14/2025 08:27:20 PM
-- Design Name: 
-- Module Name: top_basys3 - Behavioral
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

entity top_basys3 is
    Port (
        clk : in STD_LOGIC;               
        sw : in STD_LOGIC_VECTOR (1 downto 0);
        btnR : in STD_LOGIC;              
        btnS : in STD_LOGIC;               
        btnE : in STD_LOGIC;               
        cat : out STD_LOGIC_VECTOR (6 downto 0);
        an : out STD_LOGIC_VECTOR (3 downto 0);
        led : out STD_LOGIC_VECTOR (6 downto 0));
end top_basys3;

architecture Behavioral of top_basys3 is

signal reset_s : STD_LOGIC := '0';
signal start_s : STD_LOGIC := '0';
signal en_s : STD_LOGIC := '0';
signal stop_s : STD_LOGIC;
signal result_s : STD_LOGIC_VECTOR (63 downto 0);
signal flags_s : STD_LOGIC_VECTOR (6 downto 0);
signal digits : STD_LOGIC_VECTOR (15 downto 0);
signal d0 : STD_LOGIC_VECTOR (3 downto 0);
signal d1 : STD_LOGIC_VECTOR (3 downto 0);
signal d2 : STD_LOGIC_VECTOR (3 downto 0);
signal d3 : STD_LOGIC_VECTOR (3 downto 0);

begin

d_reset : entity work.debouncer(Behavioral)
    port map (
        clk => clk,
        btn => btnR,
        en => reset_s
        );

d_start : entity work.debouncer(Behavioral)
    port map (
        clk => clk,
        btn => btnS,
        en => start_s
        );

d_enable : entity work.debouncer(Behavioral)
    port map (
        clk => clk,
        btn => btnE,
        en => en_s
        );

    
top : entity work.top(Behavioral)
    port map (
        clk => clk,
        reset => reset_s,
        start => start_s,
        stop => stop_s,
        en_instr => en_s,
        result => result_s,
        flags => flags_s
        );

    
with sw select
    digits <= result_s(15 downto 0) when "00",
              result_s(31 downto 16) when "01",
              result_s(47 downto 32) when "10",
              result_s(63 downto 48) when others;

   
d0 <= digits(3 downto 0);
d1 <= digits(7 downto 4);
d2 <= digits(11 downto 8);
d3 <= digits(15 downto 12);

   
display_inst : entity work.display_7seg(Behavioral)
    port map (
        clk => clk,
        digit0 => d0,
        digit1 => d1,
        digit2 => d2,
        digit3 => d3,
        cat => cat,
        an => an
        );

   
led <= flags_s;

end Behavioral;
