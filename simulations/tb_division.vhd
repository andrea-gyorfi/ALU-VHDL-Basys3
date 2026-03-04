library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_division is
--  Port ( );
end tb_division;

architecture Behavioral of tb_division is

signal a_in : std_logic_vector(31 downto 0);
signal b_in : std_logic_vector(31 downto 0);
signal clk : std_logic := '0';
signal reset : std_logic := '0';
signal load_a : std_logic := '0';
signal load_b : std_logic := '0';
signal load_q : std_logic := '0';
signal sub_en : std_logic := '0';
signal shift_b : std_logic := '0';
signal shift_q : std_logic;
signal q0 : std_logic;
signal quotient : std_logic_vector(31 downto 0);
signal remainder : std_logic_vector(31 downto 0);
signal a_neg : std_logic;
signal flags : STD_LOGIC_VECTOR(6 downto 0);

constant clk_period : time := 10 ns;

begin

div: entity work.division
    port map (
        a_in => a_in,
        b_in => b_in,
        clk => clk,
        reset => reset,
        load_a => load_a,
        load_b => load_b,
        load_q => load_q,
        sub_en => sub_en,
        shift_b => shift_b,
        shift_q => shift_q,
        q0 => q0,
        quotient => quotient,
        remainder => remainder,
        flags => flags,
        a_neg => a_neg
        );

   
 process
    begin
        while true loop
            clk <= '0';
            wait for clk_period/2;
            clk <= '1';
            wait for clk_period/2;
        end loop;
end process;


process
    begin
        
        reset <= '1';
        wait for clk_period;
        reset <= '0';

        a_in <= std_logic_vector(to_unsigned(28, 32)); 
        b_in <= std_logic_vector(to_unsigned(4, 32));   

        load_a <= '1';
        load_b <= '1';
        load_q <= '1';
        wait for clk_period;

        load_a <= '0';
        load_b <= '0';
        load_q <= '0';

       
        for i in 0 to 32 loop
            if a_neg = '1' then 
                q0<='0';
            else 
                q0<='1';
            end if;
            sub_en <= '1';
            shift_q <= '1';
            wait for clk_period;
            sub_en <= '0';
            shift_q <= '0';

            shift_b <= '1';
            wait for clk_period;
            shift_b <= '0';
              
        end loop;

        wait for 50 ns;

        wait;
    end process;

end Behavioral;
