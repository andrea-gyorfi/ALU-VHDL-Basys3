library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_alu32 is
--  Port ( );
end tb_alu32;

architecture Behavioral of tb_alu32 is

signal clk : std_logic := '0';
signal start : std_logic := '0';
signal stop : std_logic;
signal reset : std_logic := '0';
signal a : std_logic_vector(31 downto 0) := (others=>'0');
signal b : std_logic_vector(31 downto 0) := (others=>'0');
signal idop : std_logic_vector(3 downto 0) := (others=>'0');
signal flags : std_logic_vector(6 downto 0);
signal result : std_logic_vector(63 downto 0);

constant CLK_PERIOD : time := 10 ns;

begin

process
    begin
        clk <= '0'; 
        wait for CLK_PERIOD/2;
        clk <= '1'; 
        wait for CLK_PERIOD/2;
    end process;


alu32_tb : entity work.alu32
    port map(
        clk => clk,
        start => start,
        stop => stop,
        a => a,
        b => b,
        reset => reset,
        idop => idop,
        flags => flags,
        result => result
        );


process
    begin

        reset <= '1';
        wait for 3*CLK_PERIOD;
        reset <= '0';
        wait for CLK_PERIOD;
        
        -- ADD 5 + 10
        a <= x"00000005"; 
        b <= x"0000000A"; 
        idop <= "0000"; -- ADD
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
    
        -- SUB 15 - 7
        a <= x"0000000F";
        b <= x"00000007";
        idop <= "0001"; -- SUB
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
    
        -- INC 8
        a <= x"00000008";
        b <= x"00000000";
        idop <= "0010"; -- INC
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
    
        -- DEC 12
        a <= x"0000000C";
        b <= x"00000000";
        idop <= "0011"; -- DEC
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
    
        -- NEG 7
        a <= x"00000007";
        b <= x"00000000";
        idop <= "0100"; -- NEG
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
    
        -- AND 5 & 3
        a <= x"00000005";
        b <= x"00000003";
        idop <= "0101"; -- AND
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
    
        -- OR 5 | 2
        a <= x"00000005";
        b <= x"00000002";
        idop <= "0110"; -- OR
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
    
        -- NOT 5
        a <= x"00000005";
        b <= x"00000000";
        idop <= "0111"; -- NOT
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
    
        -- ROL 0x80000001
        a <= x"80000001";
        b <= x"00000000";
        idop <= "1000"; -- LEFT ROT
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
    
        -- ROR 0x80000001
        a <= x"80000001";
        b <= x"00000000";
        idop <= "1001"; -- RIGHT ROT
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
    
        -- MUL 5 * 3
        a <= x"00000005";
        b <= x"00000003";
        idop <= "1010"; -- MUL
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
    
        -- DIV 11 / 2
        a <= x"0000000B";
        b <= x"00000000";
        idop <= "1011"; 
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
        
        a <= x"00000000"; 
        b <= x"00000001"; 
        idop <= "0000"; 
        wait until rising_edge(clk);
        start <= '1';
        wait until rising_edge(clk);
        start <= '0';
        wait until stop = '1';
        wait for 2*CLK_PERIOD;
    
        wait;
end process;

end Behavioral;
