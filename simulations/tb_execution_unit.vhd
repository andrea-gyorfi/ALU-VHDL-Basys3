library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_execution_unit is
--  Port ( );
end tb_execution_unit;

architecture Behavioral of tb_execution_unit is


signal a, b : std_logic_vector(31 downto 0);
signal res : std_logic_vector(63 downto 0);
signal sub, neg : std_logic;
signal sel_op : std_logic_vector(2 downto 0);
signal left, right : std_logic;
signal clk : std_logic := '0';
signal reset_mul, load_a_mul, load_b_mul, load_q_mul : std_logic;
signal add_en, shift_b_mul, shift_q_mul : std_logic;
signal q0_mul : std_logic;
signal reset_div, load_a_div, load_b_div, load_q_div : std_logic;
signal sub_en, shift_b_div, shift_q_div : std_logic;
signal q0_div : std_logic;
signal a_neg : std_logic;
signal flags : std_logic_vector(6 downto 0);
signal sel : std_logic_vector(1 downto 0);

constant clk_period : time := 10 ns;

begin

process
    begin
        while true loop
            clk <= '0';
            wait for clk_period / 2;
            clk <= '1';
            wait for clk_period / 2;
        end loop;
    end process;

exec: entity work.execution_unit
    port map(
        a => a,
        b => b,
        res => res,
        sub => sub,
        neg => neg,
        sel_op => sel_op,
        left => left,
        right => right,
        clk => clk,
        reset_mul => reset_mul,
        load_a_mul => load_a_mul,
        load_b_mul => load_b_mul,
        load_q_mul => load_q_mul,
        add_en => add_en,
        shift_b_mul => shift_b_mul,
        shift_q_mul => shift_q_mul,
        q0_mul => q0_mul,
        reset_div => reset_div,
        load_a_div => load_a_div,
        load_b_div => load_b_div,
        load_q_div => load_q_div,
        sub_en => sub_en,
        shift_b_div => shift_b_div,
        shift_q_div => shift_q_div,
        q0_div => q0_div,
        a_neg => a_neg,
        flags => flags,
        sel => sel
        );

process
    begin
        a <= (others => '0');
        b <= (others => '0');
        sub <= '0';
        neg <= '0';
        sel_op <= "000";
        left <= '0';
        right <= '0';
        reset_mul <= '1';
        reset_div <= '1';
        load_a_mul <= '0';
        load_b_mul <= '0';
        load_q_mul <= '0';
        add_en <= '0';
        shift_b_mul <= '0';
        shift_q_mul <= '0';
        load_a_div <= '0';
        load_b_div <= '0';
        load_q_div <= '0';
        shift_b_div <= '0';
        shift_q_div <= '0';
        q0_div <= '0';
        sel <= "00"; 

        wait for clk_period;
        reset_mul <= '0';
        reset_div <= '0';

        -- Arithmetic
        a <= std_logic_vector(to_unsigned(15,32));
        b <= std_logic_vector(to_unsigned(10,32));
        sub <= '0'; -- addition
        sel <= "00";
        wait for clk_period;
        
        sub <= '1'; -- subtraction
        wait for clk_period;

        -- Logic 
        a <= "10101010101010101010101010101010";
        b <= "11001100110011001100110011001100";
        sel_op <= "001"; -- OR
        sel <= "01";
        wait for clk_period;
        
        sel_op <= "000"; -- AND
        wait for clk_period;
        
        -- Multiplication 
        a <= std_logic_vector(to_signed(-6,32));
        b <= std_logic_vector(to_signed(2,32));

        sel <= "10"; 
        load_a_mul <= '1';
        load_b_mul <= '1';
        load_q_mul <= '1';
        wait for clk_period;
        load_a_mul <= '0';
        load_b_mul <= '0';
        load_q_mul <= '0';

        for i in 0 to 31 loop
            add_en <= q0_mul;
            wait for clk_period;
            add_en <= '0';

            shift_b_mul <= '1';
            wait for clk_period;
            shift_b_mul <= '0';

            shift_q_mul <= '1';
            wait for clk_period;
            shift_q_mul <= '0';
        end loop;

        wait for clk_period*5; 

        --- Division 
        a <= std_logic_vector(to_unsigned(28,32)); 
        b <= std_logic_vector(to_unsigned(4,32));   
        sel <= "11"; 

        load_a_div <= '1';
        load_b_div <= '1';
        load_q_div <= '1';
        wait for clk_period;
        load_a_div <= '0';
        load_b_div <= '0';
        load_q_div <= '0';

        for i in 0 to 32 loop
            if a_neg = '1' then
                q0_div <= '0';
            else
                q0_div <= '1';
            end if;

            sub_en <= '1';
            shift_q_div <= '1';
            wait for clk_period;
            sub_en <= '0';
            shift_q_div <= '0';
    
            shift_b_div <= '1';
            wait for clk_period;
            shift_b_div <= '0';
        end loop;

        wait for clk_period*5;
end process;

end Behavioral;
