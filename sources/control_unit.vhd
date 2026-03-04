----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/24/2025 11:37:43 PM
-- Design Name: 
-- Module Name: control_unit - Behavioral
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
use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity control_unit is
    Port (
        start : in STD_LOGIC;
        stop : out STD_LOGIC;
        clk : in STD_LOGIC;
        reset : in STD_LOGIC;
        idop : in STD_LOGIC_VECTOR (3 downto 0);

        sub : out STD_LOGIC;
        neg : out STD_LOGIC;
        sel_op : out STD_LOGIC_VECTOR(2 downto 0);
        left : out STD_LOGIC;
        right : out STD_LOGIC;

        reset_mul : out STD_LOGIC;
        load_a_mul : out STD_LOGIC;
        load_b_mul : out STD_LOGIC;
        load_q_mul : out STD_LOGIC;
        add_en : out STD_LOGIC;
        shift_b_mul : out STD_LOGIC;
        shift_q_mul : out STD_LOGIC;
        q0_mul : in  STD_LOGIC;

        reset_div : out STD_LOGIC;
        load_a_div : out STD_LOGIC;
        load_b_div : out STD_LOGIC;
        load_q_div : out STD_LOGIC;
        sub_en : out STD_LOGIC;
        shift_b_div : out STD_LOGIC;
        shift_q_div : out STD_LOGIC;
        q0_div : out STD_LOGIC;
        a_neg : in  STD_LOGIC;
        b_zero : in STD_LOGIC;

        load_acc : out STD_LOGIC;
        load_res_or_op1 : out STD_LOGIC;
        load_op2 : out STD_LOGIC;
        op_or_1 : out STD_LOGIC;
        load_flags : out STD_LOGIC
    );
end control_unit;

architecture Behavioral of control_unit is

type state_type is (
    S_IDLE,
    S_DECODE,
    S_EXEC_ARITH,
    S_EXEC_LOGIC,
    S_MUL_INIT, S_MUL_LOOP, S_MUL_DONE, S_MUL_ADD, 
    S_DIV_INIT, S_DIV_CHK, S_DIV_LOOP, S_DIV_DONE,
    S_WAIT,
    S_WAIT2, 
    S_WRITEBACK
    );

signal current_state, next_state : state_type;
signal loop_cnt : unsigned(5 downto 0);
signal idop_reg : std_logic_vector(3 downto 0);

signal sub_r : std_logic;
signal neg_r : std_logic; 
signal op_or_1_r : std_logic;
signal sel_op_r : std_logic_vector(2 downto 0);
signal left_r : std_logic;
signal right_r : std_logic;


begin

process(clk, reset)
    begin
        if reset='1' then
            current_state <= S_IDLE;
            loop_cnt <= (others => '0');
            idop_reg <= (others => '0');
            
            sub_r <= '0'; neg_r <= '0'; op_or_1_r <= '0';
            sel_op_r <= (others=>'0'); left_r <= '0'; right_r <= '0';
            
        elsif rising_edge(clk) then
            current_state <= next_state;

            if start='1' and current_state=S_IDLE then
                idop_reg <= idop;
            end if;

            if current_state = S_MUL_INIT or current_state = S_DIV_INIT then
                loop_cnt <= (others=>'0');
            elsif current_state = S_MUL_LOOP or current_state = S_DIV_LOOP then
                loop_cnt <= loop_cnt + 1;
            end if;

            if current_state = S_IDLE then
                sub_r <= '0'; neg_r <= '0'; op_or_1_r <= '0';
                sel_op_r <= (others=>'0'); left_r <= '0'; right_r <= '0';
            end if;

            if current_state = S_EXEC_ARITH then
                case idop_reg is
                    when "0000" => sub_r <= '0'; neg_r <= '0'; op_or_1_r <= '0'; -- ADD
                    when "0001" => sub_r <= '1'; neg_r <= '0'; op_or_1_r <= '0'; -- SUB
                    when "0010" => sub_r <= '0'; neg_r <= '0'; op_or_1_r <= '1'; -- INC
                    when "0011" => sub_r <= '1'; neg_r <= '0'; op_or_1_r <= '1'; -- DEC
                    when "0100" => sub_r <= '0'; neg_r <= '1'; op_or_1_r <= '1'; -- NEG
                    when others => null;
                end case;
            end if;

            if current_state = S_EXEC_LOGIC then
                case idop_reg is
                    when "0101" => sel_op_r <= "000"; left_r <= '0'; right_r <= '0'; -- AND
                    when "0110" => sel_op_r <= "001"; left_r <= '0'; right_r <= '0'; -- OR
                    when "0111" => sel_op_r <= "010"; left_r <= '0'; right_r <= '0'; -- NOT
                    when "1000" => sel_op_r <= "011"; left_r <= '1'; right_r <= '0'; -- L ROT
                    when "1001" => sel_op_r <= "100"; left_r <= '0'; right_r <= '1'; -- R ROT
                    when others => null;
                end case;
            end if;
            
        end if;
end process;

sub <= sub_r;
neg <= neg_r;
op_or_1 <= op_or_1_r;
sel_op  <= sel_op_r;
left <= left_r;
right <= right_r;


process(current_state, start, idop_reg, q0_mul, loop_cnt, a_neg, b_zero)
    begin
        next_state <= current_state;

        stop <= '1';
        load_acc <= '0';
        load_res_or_op1 <= '0';
        load_op2 <= '0';
        load_flags <= '0';

        reset_mul <= '0'; load_a_mul <= '0'; load_b_mul <= '0'; load_q_mul <= '0';
        add_en <= '0'; shift_b_mul <= '0'; shift_q_mul <= '0';

        reset_div <= '0'; load_a_div <= '0'; load_b_div <= '0'; load_q_div <= '0';
        sub_en <= '0'; shift_b_div <= '0'; shift_q_div <= '0'; q0_div <= '0';

        case current_state is
            when S_IDLE =>
                if start='1' then
                    next_state <= S_DECODE;
                    load_acc <= '1';
                    load_res_or_op1 <= '1';
                    load_op2 <= '1';
                end if;

            when S_DECODE =>
                case idop_reg is
                    when "0000" | "0001" | "0010" | "0011" | "0100" => next_state <= S_EXEC_ARITH;
                    when "0101" | "0110" | "0111" | "1000" | "1001" => next_state <= S_EXEC_LOGIC;
                    when "1010" => next_state <= S_MUL_INIT;
                    when "1011" => next_state <= S_DIV_CHK;
                    when others => next_state <= S_IDLE;
                end case;

            when S_EXEC_ARITH =>
                next_state <= S_WAIT;

            when S_EXEC_LOGIC =>
                next_state <= S_WAIT;

            when S_MUL_INIT =>
                load_a_mul <= '1';
                load_b_mul <= '1';
                load_q_mul <= '1';
                next_state <= S_MUL_ADD;
                
            when S_MUL_ADD =>
                if q0_mul = '1' then
                    add_en <= '1'; 
                end if;
                next_state <= S_MUL_LOOP;    

            when S_MUL_LOOP =>
                shift_b_mul <= '1';
                shift_q_mul <= '1';
                if loop_cnt = 31 then
                    next_state <= S_MUL_DONE;
                else
                    next_state <= S_MUL_ADD;
                end if;

            when S_MUL_DONE =>
                next_state <= S_WAIT;

            when S_DIV_INIT =>
                load_a_div <= '1';
                load_b_div <= '1';
                load_q_div <= '1';
                next_state <= S_DIV_LOOP;

            when S_DIV_CHK =>
                if b_zero='1' then
                    next_state <= S_DIV_DONE;
                else
                    next_state <= S_DIV_INIT;
                end if;

            when S_DIV_LOOP =>
                
                shift_q_div <= '1';
                sub_en <= '1';

                if a_neg='0' then
                    q0_div <= '1';
                else
                    q0_div <= '0';
                end if;
                shift_b_div <= '1';

                if loop_cnt = 32 then
                    next_state <= S_DIV_DONE;
                else
                    next_state <= S_DIV_LOOP;
                end if;

            when S_DIV_DONE =>
                next_state <= S_WAIT;

            when S_WAIT =>
                next_state <= S_WRITEBACK;

            when S_WRITEBACK =>
                load_flags <= '1';
                load_res_or_op1 <= '0';
                load_acc <= '1';
                next_state <= S_WAIT2;

            when S_WAIT2 =>
                stop <= '0';
                next_state <= S_IDLE;

        end case;
    end process;

end Behavioral;