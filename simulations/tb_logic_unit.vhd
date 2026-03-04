library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_logic_unit is
--  Port ( );
end tb_logic_unit;

architecture Behavioral of tb_logic_unit is

signal a_tb, b_tb : std_logic_vector(31 downto 0);
signal res_tb : std_logic_vector(31 downto 0);
signal sel_op_tb : std_logic_vector(2 downto 0);
signal left_tb, right_tb : std_logic;
signal clk_tb : std_logic := '0';
signal flags_tb : std_logic_vector(6 downto 0);


constant clk_period : time := 10 ns;

begin

logic_tb: entity work.logic_unit
    port map(
        a => a_tb,
        b => b_tb,
        res => res_tb,
        sel_op => sel_op_tb,
        left => left_tb,
        right => right_tb,
        clk => clk_tb,
        flags => flags_tb
        );

process
    begin
        while true loop
            clk_tb <= '0';
            wait for clk_period/2;
            clk_tb <= '1';
            wait for clk_period/2;
        end loop;
    end process;

process
  begin
        -- initialize
        a_tb <= (others => '0');
        b_tb <= (others => '0');
        sel_op_tb <= "000";
        left_tb <= '0';
        right_tb <= '0';
        wait for 20 ns;

        -- AND: 0xF0F0F0F0 & 0x0F0F0F0F
        a_tb <= x"F0F0F0F0";
        b_tb <= x"0F0F0F0F";
        sel_op_tb <= "000";  -- AND
        wait for 20 ns;

        -- OR: 0xF0F0F0F0 | 0x0F0F0F0F
        sel_op_tb <= "001";  -- OR
        wait for 20 ns;

        -- NOT: ~0xF0F0F0F0
        sel_op_tb <= "010";  -- NOT
        wait for 20 ns;

        -- Left rot
        sel_op_tb <= "011";  -- Left rotate
        a_tb <= x"80000001";  
        left_tb <= '1';
        wait for clk_period*2;  
        left_tb <= '0';
        wait for 20 ns;

        -- Right rot
        sel_op_tb <= "100";  -- Right rotate
        a_tb <= x"80000001";  
        right_tb <= '1';
        wait for clk_period*2;
        right_tb <= '0';
        wait for 20 ns;

        wait;
end process;


end Behavioral;
