----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/24/2025 03:12:52 PM
-- Design Name: 
-- Module Name: execution_unit - Behavioral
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
use IEEE.STD_LOGIC_UNSIGNED.ALL;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity execution_unit is
    Port ( a : in STD_LOGIC_VECTOR (31 downto 0);
           b : in STD_LOGIC_VECTOR (31 downto 0);
           res : out STD_LOGIC_VECTOR (63 downto 0);
           sub : in STD_LOGIC;
           neg : in STD_LOGIC;
           
           sel_op : in STD_LOGIC_VECTOR(2 downto 0);
           left : in STD_LOGIC;
           right : in STD_LOGIC;
           clk : in STD_LOGIC;
           
           reset_mul : in STD_LOGIC; 
           load_a_mul : in STD_LOGIC;
           load_b_mul : in STD_LOGIC;
           load_q_mul : in STD_LOGIC;
           add_en : in STD_LOGIC;
           shift_b_mul : in STD_LOGIC;
           shift_q_mul : in STD_LOGIC;
           q0_mul : out STD_LOGIC;
           
           reset_div : in STD_LOGIC;
           load_a_div : in STD_LOGIC;
           load_b_div : in STD_LOGIC;
           load_q_div : in STD_LOGIC;
           sub_en : in STD_LOGIC;
           shift_b_div : in STD_LOGIC;
           shift_q_div : in STD_LOGIC;
           q0_div : in STD_LOGIC;
           a_neg : out STD_LOGIC;
           
           flags : out STD_LOGIC_VECTOR(6 downto 0);
           sel : in STD_LOGIC_VECTOR(1 downto 0)); 
end execution_unit;


architecture Behavioral of execution_unit is

component arithmetic_unit is
    Port ( a : in STD_LOGIC_VECTOR (31 downto 0);
           b : in STD_LOGIC_VECTOR (31 downto 0);
           res : out STD_LOGIC_VECTOR (31 downto 0);
           sub : in STD_LOGIC;
           neg : in STD_LOGIC;
           flags : out STD_LOGIC_VECTOR (6 downto 0));
end component;

component logic_unit is
    Port ( a : in STD_LOGIC_VECTOR (31 downto 0);
           b : in STD_LOGIC_VECTOR (31 downto 0);
           res : out STD_LOGIC_VECTOR (31 downto 0);
           sel_op : in STD_LOGIC_VECTOR (2 downto 0);
           left : in STD_LOGIC;
           right : in STD_LOGIC;
           clk : in STD_LOGIC;
           flags : out STD_LOGIC_VECTOR (6 downto 0));
end component;

component multiplication is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           load_a : in STD_LOGIC;
           load_b : in STD_LOGIC;
           load_q : in STD_LOGIC;
           add_en : in STD_LOGIC;
           shift_b : in STD_LOGIC;
           shift_q : in STD_LOGIC;
           q0 : out STD_LOGIC;
           a_in : in STD_LOGIC_VECTOR (31 downto 0);
           b_in : in STD_LOGIC_VECTOR (31 downto 0);
           product : out STD_LOGIC_VECTOR (63 downto 0);
           flags : out STD_LOGIC_VECTOR(6 downto 0));
end component;

component division is
    Port ( a_in : in STD_LOGIC_VECTOR(31 downto 0);
           b_in : in STD_LOGIC_VECTOR(31 downto 0);
           clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           load_a : in STD_LOGIC;
           load_b : in STD_LOGIC;
           load_q : in STD_LOGIC;
           sub_en : in STD_LOGIC;
           shift_b : in STD_LOGIC;
           quotient : out STD_LOGIC_VECTOR(31 downto 0);
           remainder : out STD_LOGIC_VECTOR(31 downto 0);
           shift_q : in STD_LOGIC;              
           q0 : in STD_LOGIC; 
           flags : out STD_LOGIC_VECTOR(6 downto 0);
           a_neg : out STD_LOGIC);
end component;

component sign_extend is
    Port ( a_in : in STD_LOGIC_VECTOR (31 downto 0);
           a_out : out STD_LOGIC_VECTOR (63 downto 0));
end component;

component zero_extend is
    Port ( a_in : in STD_LOGIC_VECTOR (31 downto 0);
           a_out : out STD_LOGIC_VECTOR (63 downto 0));
end component;

component negation_circuit is
    generic (n : integer := 32);
    port ( data_in : in STD_LOGIC_VECTOR(n-1 downto 0);
           data_out : out STD_LOGIC_VECTOR(n-1 downto 0);
           en : in STD_LOGIC);
end component;

signal res_arith : std_logic_vector(31 downto 0);
signal res_logic : std_logic_vector(31 downto 0);
signal res_arith_extended : std_logic_vector(63 downto 0);
signal res_logic_extended : std_logic_vector(63 downto 0);
signal prod_mul : std_logic_vector(63 downto 0);
signal quot_div : std_logic_vector(31 downto 0);
signal rem_div : std_logic_vector(31 downto 0);
signal flags_arith : std_logic_vector(6 downto 0);
signal flags_logic : std_logic_vector(6 downto 0);
signal flags_mul : std_logic_vector(6 downto 0);
signal flags_div : std_logic_vector(6 downto 0);
signal a_en_neg : std_logic:='0';
signal b_en_neg : std_logic:='0';
signal prod_en_neg : std_logic:='0';
signal quot_en_neg : std_logic:='0';
signal rem_en_neg : std_logic:='0';
signal a_neg_val : std_logic_vector(31 downto 0);
signal b_neg_val : std_logic_vector(31 downto 0);
signal res_mul_neg_val : std_logic_vector(63 downto 0);
signal res_quot_neg_val : std_logic_vector(31 downto 0);
signal res_rem_neg_val : std_logic_vector(31 downto 0);

begin

prod_en_neg <= '1' when (sel = "10" and (a(31) xor b(31)) = '1') else '0';
quot_en_neg <= '1' when (sel = "11" and (a(31) xor b(31)) = '1') else '0';
rem_en_neg <= '1' when (sel = "11" and a(31) = '1') else '0';
a_en_neg <= '1' when (sel = "10" or sel = "11") and a(31) = '1' else '0';
b_en_neg <= '1' when (sel = "10" or sel = "11") and b(31) = '1' else '0';

neg_a: negation_circuit generic map (n=>32)
    port map(data_in => a, data_out => a_neg_val, en => a_en_neg);
 
neg_b: negation_circuit generic map (n=>32)
    port map(data_in => b, data_out => b_neg_val, en => b_en_neg);
    
neg_prod: negation_circuit generic map(n=>64)
    port map(data_in => prod_mul, data_out => res_mul_neg_val, en => prod_en_neg);    
    
neg_quot_div: negation_circuit generic map (n=>32)
    port map(data_in => quot_div, data_out => res_quot_neg_val, en => quot_en_neg); 

neg_rem_div: negation_circuit generic map (n=>32)
    port map(data_in => rem_div, data_out => res_rem_neg_val, en => rem_en_neg);            

arith_inst: arithmetic_unit
    port map ( a => a,
               b => b,
               res => res_arith,
               sub => sub,
               neg => neg,
               flags => flags_arith);

logic_inst: logic_unit
    port map ( a => a,
               b => b,
               res => res_logic,
               sel_op => sel_op,
               left => left,
               right => right,
               clk => clk,
               flags => flags_logic);

mul_inst: multiplication
    port map ( clk => clk,
               reset => reset_mul,
               load_a => load_a_mul,
               load_b => load_b_mul,
               load_q => load_q_mul,
               add_en => add_en,
               shift_b => shift_b_mul,
               shift_q => shift_q_mul,
               q0 => q0_mul,
               a_in => a_neg_val,
               b_in => b_neg_val,
               product => prod_mul,
               flags => flags_mul);

div_inst: division
    port map ( a_in => a_neg_val,
               b_in => b_neg_val,
               clk => clk,
               reset => reset_div,
               load_a => load_a_div,
               load_b => load_b_div,
               load_q => load_q_div,
               sub_en => sub_en,
               shift_b => shift_b_div,
               quotient => quot_div,
               remainder => rem_div,
               shift_q  => shift_q_div,
               q0 => q0_div,
               flags => flags_div,
               a_neg => a_neg);
               
sign_ext: sign_extend
    port map ( a_in => res_arith,
               a_out => res_arith_extended);
              

zero_ext: zero_extend
    port map ( a_in => res_logic,
               a_out => res_logic_extended);    
               

with sel select
    res <= res_arith_extended when "00",
           res_logic_extended when "01",
           res_mul_neg_val when "10",
           (res_quot_neg_val & res_rem_neg_val) when "11",
           (others => '0') when others; 
           
with sel select
    flags <= flags_arith when "00",
             flags_logic when "01",
             flags_mul when "10",
             flags_div when "11",
             (others => '0') when others;                                                     

end Behavioral;
