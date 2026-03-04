library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_multiplication is
--  Port ( );
end tb_multiplication;

architecture Behavioral of tb_multiplication is

component multiplication
        Port ( clk : in STD_LOGIC;
               reset : in STD_LOGIC;
               load_a : in STD_LOGIC;
               load_b : in STD_LOGIC;
               load_q : in STD_LOGIC;
               add_en : in STD_LOGIC;
               shift_b : in STD_LOGIC;
               shift_q : in STD_LOGIC;
               q0 : out STD_LOGIC;
               a_in : in  STD_LOGIC_VECTOR (31 downto 0);
               b_in : in  STD_LOGIC_VECTOR (31 downto 0);
               product : out STD_LOGIC_VECTOR (63 downto 0);
               flags : out STD_LOGIC_VECTOR(6 downto 0));
end component;

signal clk_tb : std_logic := '0';
signal reset_tb : std_logic := '0';
signal load_a_tb : std_logic := '0';
signal load_b_tb : std_logic := '0';
signal load_q_tb : std_logic := '0';
signal add_en_tb : std_logic := '0';
signal shift_b_tb : std_logic := '0';
signal shift_q_tb : std_logic := '0';
signal q0_tb : std_logic;
signal a_in_tb : std_logic_vector(31 downto 0) := (others => '0');
signal b_in_tb : std_logic_vector(31 downto 0) := (others => '0');
signal product_tb : std_logic_vector(63 downto 0);
signal flags_tb : std_logic_vector(6 downto 0);

constant clk_period : time := 10 ns;

begin

mul: multiplication
    port map (
        clk => clk_tb,
        reset => reset_tb,
        load_a => load_a_tb,
        load_b => load_b_tb,
        load_q => load_q_tb,
        add_en => add_en_tb,
        shift_b => shift_b_tb,
        shift_q => shift_q_tb,
        q0 => q0_tb,
        a_in => a_in_tb,
        b_in => b_in_tb,
        product => product_tb,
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
    variable i : integer;
    begin
        
        reset_tb <= '1';
        wait for clk_period*2;
        reset_tb <= '0';
        wait for clk_period;

        a_in_tb <= x"00000004";  
        b_in_tb <= x"00000007";  
        load_a_tb <= '1';
        load_b_tb <= '1';
        load_q_tb <= '1';
        wait for clk_period;
        load_a_tb <= '0';
        load_b_tb <= '0';
        load_q_tb <= '0';
        
        wait for clk_period; 

        for i in 0 to 31 loop
            add_en_tb <= q0_tb;
            wait for clk_period;
            add_en_tb <= '0';

            shift_b_tb <= '1';
            wait for clk_period;
            shift_b_tb <= '0';

            shift_q_tb <= '1';
            wait for clk_period;
            shift_q_tb <= '0';
        end loop;

        wait for clk_period*5;

        wait;
    end process;

end Behavioral;
