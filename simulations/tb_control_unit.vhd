library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
use IEEE.NUMERIC_STD.ALL;

entity tb_control_unit is
--  Port ( );
end tb_control_unit;

architecture Behavioral of tb_control_unit is

constant clk_period : time := 10 ns;

signal clk : std_logic := '0';
signal reset : std_logic := '0';
signal start : std_logic := '0';
signal idop : std_logic_vector(3 downto 0) := (others => '0');
signal q0_mul : std_logic := '0';
signal a_neg : std_logic := '0';
signal stop : std_logic;
signal sub : std_logic;
signal neg : std_logic;
signal sel_op : std_logic_vector(2 downto 0);
signal left : std_logic;
signal right : std_logic;
signal reset_mul : std_logic;
signal load_a_mul : std_logic;
signal load_b_mul : std_logic;
signal load_q_mul : std_logic;
signal add_en : std_logic;
signal shift_b_mul : std_logic;
signal shift_q_mul : std_logic;
signal reset_div : std_logic;
signal load_a_div : std_logic;
signal load_b_div : std_logic;
signal load_q_div : std_logic;
signal sub_en : std_logic;
signal shift_b_div : std_logic;
signal shift_q_div : std_logic;
signal q0_div : std_logic;
signal load_acc : std_logic;
signal load_res_or_op1 : std_logic;
signal load_op2 : std_logic;
signal op_or_1 : std_logic;
signal load_flags : std_logic;
signal b_zero : std_logic;

begin

control_tb: entity work.control_unit
    port map (
        start => start,
        stop => stop,
        clk => clk,
        reset => reset,
        idop => idop,
        sub => sub,
        neg => neg,
        sel_op => sel_op,
        left => left,
        right => right,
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
        load_acc => load_acc,
        load_res_or_op1 => load_res_or_op1,
        load_op2 => load_op2,
        op_or_1 => op_or_1,
        b_zero => b_zero,
        load_flags => load_flags
        );

process
    begin
        loop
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
        wait for clk_period;

        -- Arithmetic: ADD (idop = 0000)
        start <= '1';
        idop  <= "0000";  -- ADD
        wait for clk_period;
        start <= '0';
        wait for 3*clk_period;

        -- Arithmetic: SUB (idop = 0001)
        start <= '1';
        idop  <= "0001";  -- SUB
        wait for clk_period;
        start <= '0';
        wait for 3*clk_period;

        -- Logic: AND (idop = 0101)
        start <= '1';
        idop  <= "0101";  -- AND
        wait for clk_period;
        start <= '0';
        wait for 3*clk_period;

        -- Logic: OR (idop = 0110)
        start <= '1';
        idop  <= "0110";  -- OR
        wait for clk_period;
        start <= '0';
        wait for 3*clk_period;

        -- Multiplication: (idop = 1010)
        start   <= '1';
        idop    <= "1010";
        q0_mul  <= '1'; 
        wait for clk_period;
        start <= '0';

        for i in 0 to 31 loop
            if (i mod 2 = 0) then
                q0_mul <= '1';
            else
                q0_mul <= '0';
            end if;
            wait for clk_period;
        end loop;
        wait for 2*clk_period;

        -- Division: (idop = 1011)
        start  <= '1';
        b_zero <= '0';
        idop   <= "1011";
        a_neg  <= '0';  
        wait for clk_period;
        start <= '0';

        for i in 0 to 32 loop
            if (i mod 2 = 0) then
                a_neg <= '0';
            else
                a_neg <= '1';
            end if;
            wait for clk_period;
        end loop;

        wait for 50 ns;
        
         -- Division: (idop = 1011)
        start  <= '1';
        b_zero <= '1';
        idop   <= "1011";
        a_neg  <= '0';  
        wait for clk_period;
        start <= '0';

        for i in 0 to 32 loop
            if (i mod 2 = 0) then
                a_neg <= '0';
            else
                a_neg <= '1';
            end if;
            wait for clk_period;
        end loop;

        wait for 50 ns;

        wait;
    end process;

end Behavioral;