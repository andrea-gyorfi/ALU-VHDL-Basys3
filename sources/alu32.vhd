----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/07/2025 12:58:29 PM
-- Design Name: 
-- Module Name: alu32 - Behavioral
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

entity alu32 is
    Port ( clk : in STD_LOGIC;
           start : in STD_LOGIC;
           stop : out STD_LOGIC;
           a : in STD_LOGIC_VECTOR (31 downto 0);
           b : in STD_LOGIC_VECTOR (31 downto 0);
           reset : in STD_LOGIC;
           idop : in STD_LOGIC_VECTOR (3 downto 0);
           flags : out STD_LOGIC_VECTOR (6 downto 0);
           result : out STD_LOGIC_VECTOR (63 downto 0));
end alu32;

architecture Behavioral of alu32 is

-- arith/logic
signal cu_stop : std_logic;
signal cu_sub : std_logic;
signal cu_neg : std_logic;
signal cu_sel_op : std_logic_vector(2 downto 0);
signal cu_left : std_logic;
signal cu_right : std_logic;

-- multiply 
signal reset_mul_s : std_logic;
signal load_a_mul_s : std_logic;
signal load_b_mul_s : std_logic;
signal load_q_mul_s : std_logic;
signal add_en_s : std_logic;
signal shift_b_mul_s : std_logic;
signal shift_q_mul_s : std_logic;
signal q0_mul_s : std_logic;

--divide
signal reset_div_s : std_logic;
signal load_a_div_s : std_logic;
signal load_b_div_s : std_logic;
signal load_q_div_s : std_logic;
signal sub_en_s : std_logic;
signal shift_b_div_s : std_logic;
signal shift_q_div_s : std_logic;
signal q0_div_s : std_logic;
signal a_neg_s : std_logic;
signal b_zero_s : std_logic;

signal load_acc_s : std_logic;
signal load_res_or_op1_s : std_logic;
signal load_op2_s : std_logic;
signal op_or_1_s : std_logic;
signal load_flags_s : std_logic;
signal acc_out : std_logic_vector(63 downto 0) := x"0000000000000000";
signal op2_out : std_logic_vector(31 downto 0);
signal exec_res : std_logic_vector(63 downto 0);
signal exec_flags : std_logic_vector(6 downto 0);
signal flags_in : std_logic_vector(6 downto 0);
signal sel_group : std_logic_vector(1 downto 0);
signal acc_data_in : std_logic_vector(63 downto 0);
signal res_reg : std_logic_vector(63 downto 0) := x"0000000000000000";
signal load_acc : std_logic;
signal op2_for_exec : std_logic_vector(31 downto 0);
signal flags_s : std_logic_vector(6 downto 0);


begin

load_acc <= load_acc_s or load_res_or_op1_s;
b_zero_s <= '1' when op2_out = x"00000000" else '0';

result <= res_reg;

process(idop)
    begin
        case idop is
            when "0000" | "0001" | "0010" | "0011" | "0100" =>
                sel_group <= "00"; -- arithmetic
            when "0101" | "0110" | "0111" | "1000" | "1001" =>
                sel_group <= "01"; -- logic
            when "1010" =>
                sel_group <= "10"; -- mul
            when "1011" =>
                sel_group <= "11"; -- div
            when others =>
                sel_group <= "00";
        end case;
end process;


cu_inst : entity work.control_unit(Behavioral)
     port map (
        start => start,
        stop => cu_stop,
        clk => clk,
        reset => reset,
        idop => idop,
        
        sub => cu_sub,
        neg => cu_neg,
        sel_op => cu_sel_op,
        left => cu_left,
        right => cu_right,
        
        reset_mul => reset_mul_s,
        load_a_mul => load_a_mul_s,
        load_b_mul => load_b_mul_s,
        load_q_mul => load_q_mul_s,
        add_en => add_en_s,
        shift_b_mul => shift_b_mul_s,
        shift_q_mul => shift_q_mul_s,
        q0_mul => q0_mul_s,
        
        reset_div => reset_div_s,
        load_a_div => load_a_div_s,
        load_b_div => load_b_div_s,
        load_q_div => load_q_div_s,
        sub_en => sub_en_s,
        shift_b_div => shift_b_div_s,
        shift_q_div => shift_q_div_s,
        q0_div => q0_div_s,
        a_neg => a_neg_s,
        b_zero => b_zero_s,
        
        load_acc => load_acc_s,
        load_res_or_op1 => load_res_or_op1_s,
        load_op2 => load_op2_s,
        op_or_1 => op_or_1_s,
        load_flags => load_flags_s
        );


op2_inst : entity work.second_operand(Behavioral)
    port map (
        clk => clk,
        reset => reset,
        load => load_op2_s,
        data_in => b,
        data_out => op2_out
        );   
        
        
acc_inst : entity work.accumulator_register(Behavioral)
    port map (
         clk => clk,
         reset => reset,
         load => load_acc_s,
         data_in => acc_data_in,
         data_out => acc_out
        );         

flag_inst : entity work.flag_register(Behavioral)
     port map (
        clk => clk,
        reset => reset,
        load => load_flags_s,
        flags_in => flags_in,
        flags_out => flags
        );
        
process(op2_out, op_or_1_s)
    begin 
    if sel_group = "00" then 
        if op_or_1_s = '1' then 
            op2_for_exec <= (31 downto 1 => '0') & '1'; 
        else 
            op2_for_exec <= op2_out; 
        end if; 
   else op2_for_exec <= op2_out; 
   end if; 
end process;          
        
exec_inst : entity work.execution_unit(Behavioral)
    port map (
        a => acc_out(31 downto 0),
        b => op2_for_exec,
        res => exec_res,
        sub => cu_sub,
        neg => cu_neg,
        sel_op => cu_sel_op,
        left => cu_left,
        right => cu_right,
        clk => clk,

        reset_mul => reset_mul_s,
        load_a_mul => load_a_mul_s,
        load_b_mul => load_b_mul_s,
        load_q_mul => load_q_mul_s,
        add_en => add_en_s,
        shift_b_mul => shift_b_mul_s,
        shift_q_mul => shift_q_mul_s,
        q0_mul => q0_mul_s,

        reset_div => reset_div_s,
        load_a_div => load_a_div_s,
        load_b_div => load_b_div_s,
        load_q_div => load_q_div_s,
        sub_en => sub_en_s,
        shift_b_div => shift_b_div_s,
        shift_q_div => shift_q_div_s,
        q0_div => q0_div_s,
        a_neg => a_neg_s,

        flags => exec_flags,
        sel => sel_group
        );
               
        
process(clk, reset)
begin
    acc_data_in <= exec_res; 

    if load_res_or_op1_s = '1' then
        acc_data_in <= x"00000000" & a;
    elsif b_zero_s = '1' and idop = "1011" and load_acc_s = '1' then 
        acc_data_in <= x"0000000000000000";
    end if;
    
    if load_flags_s = '1' then
        if b_zero_s = '1' and idop = "1011" then
            flags_in <= "1000001";
        else 
            flags_in <= exec_flags;
        end if;    
    end if;
end process;

        
res_reg <= acc_out when cu_stop = '0';  
stop <= '1' when cu_stop = '0' else '0';

end Behavioral;