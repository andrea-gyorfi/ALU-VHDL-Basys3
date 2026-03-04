library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity tb_arithmetic_unit is
--  Port ( );
end tb_arithmetic_unit;

architecture Behavioral of tb_arithmetic_unit is
component arithmetic_unit
        Port ( a : in STD_LOGIC_VECTOR (31 downto 0);
               b : in STD_LOGIC_VECTOR (31 downto 0);
               res : out STD_LOGIC_VECTOR (31 downto 0);
               sub : in STD_LOGIC;
               neg : in STD_LOGIC;
               flags : out STD_LOGIC_VECTOR (6 downto 0));
end component;

   
signal a_tb, b_tb : std_logic_vector(31 downto 0);
signal res_tb : std_logic_vector(31 downto 0);
signal sub_tb, neg_tb : std_logic;
signal flags_tb : std_logic_vector(6 downto 0);

begin

    
arith_tb: arithmetic_unit
    port map(
        a => a_tb,
        b => b_tb,
        res => res_tb,
        sub => sub_tb,
        neg => neg_tb,
        flags => flags_tb
        );

process
  begin
      -- initialize
      a_tb <= (others => '0');
      b_tb <= (others => '0');
      sub_tb <= '0';
      neg_tb <= '0';
      wait for 20 ns;

      -- 5 + 3
      a_tb <= x"00000005";
      b_tb <= x"00000003";
      sub_tb <= '0'; -- add
      neg_tb <= '0';
      wait for 20 ns;

      --  5 - 3
      sub_tb <= '1'; -- subtract
      neg_tb <= '0';
      wait for 20 ns;

      -- negate first operand: -5 + 3
      a_tb <= x"00000005";
      b_tb <= x"00000003";
      sub_tb <= '0'; -- add
      neg_tb <= '1'; -- negate a
      wait for 20 ns;

      -- negate first operand: -5 -3
      a_tb <= x"00000005";
      b_tb <= x"00000003";
      sub_tb <= '1'; -- subtract
      neg_tb <= '1'; -- negate a
      wait for 20 ns;

      -- 8 - 8
      a_tb <= x"00000008";
      b_tb <= x"00000008";
      sub_tb <= '1'; -- subtract
      neg_tb <= '0';
      wait for 20 ns;

      -- test carry
      a_tb <= x"FFFFFFFF";
      b_tb <= x"00000001";
      sub_tb <= '0'; -- add
      neg_tb <= '0';
      wait for 20 ns;

      wait;
  end process;

end Behavioral;
