library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL; 

entity tb_top is
--  Port ( );
end tb_top;

architecture Behavioral of tb_top is

component top
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           start : in STD_LOGIC;
           stop : out STD_LOGIC;
           en_instr : in STD_LOGIC;
           result : out STD_LOGIC_VECTOR (63 downto 0);
           flags : out STD_LOGIC_VECTOR (6 downto 0));
end component;

signal clk_tb : STD_LOGIC := '0';
signal reset_tb : STD_LOGIC := '1'; 
signal start_tb : STD_LOGIC := '0';
signal stop_tb : STD_LOGIC;
signal en_instr_tb : STD_LOGIC := '0';
signal result_tb : STD_LOGIC_VECTOR(63 downto 0);
signal flags_tb : STD_LOGIC_VECTOR(6 downto 0);

constant clk_period : time := 10 ns;

begin

top_tb: top
    Port map (
        clk => clk_tb,
        reset => reset_tb,
        start => start_tb,
        stop => stop_tb,
        en_instr => en_instr_tb,
        result => result_tb,
        flags => flags_tb
        );

process
    begin
        loop
            clk_tb <= '0';
            wait for clk_period/2;
            clk_tb <= '1';
            wait for clk_period/2;
        end loop;
end process;

process
    begin
        
        reset_tb <= '1';
        wait for 3 * clk_period;
        reset_tb <= '0';
        wait for 2 * clk_period;
        
        for instr_index in 0 to 35 loop
            
            en_instr_tb <= '1';
            wait until rising_edge(clk_tb);
            en_instr_tb <= '0';
            
            start_tb <= '1';
            wait until rising_edge(clk_tb);
            start_tb <= '0';
            
            wait until stop_tb = '1';
            wait until rising_edge(clk_tb);
            
        end loop;
       
        wait for 50 ns;
        wait; 
end process;

end Behavioral;