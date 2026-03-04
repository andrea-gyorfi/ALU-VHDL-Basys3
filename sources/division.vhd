---------------------------------------------------------------------------------- 
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/10/2025 13:43:17 PM 
-- Design Name: 
-- Module Name: division - Behavioral 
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
-- use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
-- library UNISIM;
-- use UNISIM.VComponents.all;

entity division is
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
end division;

architecture Behavioral of division is

signal A_reg : STD_LOGIC_VECTOR(63 downto 0);
signal A_next : STD_LOGIC_VECTOR(63 downto 0);
signal B_reg : STD_LOGIC_VECTOR(63 downto 0);
signal B_next : STD_LOGIC_VECTOR(63 downto 0);
signal Q_reg : STD_LOGIC_VECTOR(31 downto 0);
signal Q_next : STD_LOGIC_VECTOR(31 downto 0);
signal sub_out : STD_LOGIC_VECTOR(63 downto 0);
signal loadA_eff : STD_LOGIC;
signal loadB_eff : STD_LOGIC;
signal loadQ_eff : STD_LOGIC;


component register_64 is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           load : in STD_LOGIC;
           d : in STD_LOGIC_VECTOR(63 downto 0);
           q : out STD_LOGIC_VECTOR(63 downto 0));
end component;

component register_32 is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           load : in STD_LOGIC;
           d : in STD_LOGIC_VECTOR(31 downto 0);
           q : out STD_LOGIC_VECTOR(31 downto 0));
end component;

component subtractor_64 is
   Port ( a : in STD_LOGIC_VECTOR(63 downto 0);
          b : in STD_LOGIC_VECTOR(63 downto 0);
          diff : out STD_LOGIC_VECTOR(63 downto 0));
end component;

begin

sub_inst: subtractor_64
    port map( a => A_reg,
              b => B_reg,
              diff => sub_out);


a_neg  <= '1' when unsigned(A_reg) < unsigned(B_reg) else '0';

process(a_in, b_in, A_reg, B_reg, Q_reg, load_a, load_b, load_q, sub_en, shift_b, q0, shift_q)
    begin
        
        A_next <= A_reg;
        B_next <= B_reg;
        Q_next <= Q_reg;

        if load_a = '1' then
            A_next(31 downto 0) <= a_in;
            A_next(63 downto 32) <= (others => '0');
        elsif sub_en = '1' then
            if q0='1' then
                A_next <= sub_out;
            else
                A_next <= A_reg;   
            end if;
        end if;

        if load_b = '1' then
            B_next(63 downto 32) <= b_in;
            B_next(31 downto 0) <= (others => '0');
        elsif shift_b='1' then
            B_next <= '0' & B_reg(63 downto 1);
        end if;

        if load_q = '1' then
            Q_next <= (others => '0');
        elsif sub_en = '1' and shift_q = '1' then
            Q_next <= std_logic_vector(shift_left(unsigned(Q_reg),1));
            Q_next(0) <= q0;    
        end if;
    end process;


loadA_eff <= load_a or sub_en;
loadB_eff <= load_b or sub_en;
loadQ_eff <= load_q or sub_en;


regA: register_64 port map( clk => clk, reset => reset, load => loadA_eff, d => A_next, q => A_reg ); 
regB: register_64 port map( clk => clk, reset => reset, load => loadB_eff, d => B_next, q => B_reg ); 
regQ: register_32 port map( clk => clk, reset => reset, load => loadQ_eff, d => Q_next, q => Q_reg );


quotient  <= Q_reg;
remainder <= A_reg(31 downto 0);
    
flags(0) <= '1' when (Q_reg = x"00000000" and A_reg(31 downto 0) = x"00000000") else '0'; --zero
flags(1) <= '0';  --carry 
flags(2) <= A_reg(0) xor A_reg(1) xor A_reg(2) xor A_reg(3) xor
            A_reg(4) xor A_reg(5) xor A_reg(6) xor A_reg(7) xor
            A_reg(8) xor A_reg(9) xor A_reg(10) xor A_reg(11) xor
            A_reg(12) xor A_reg(13) xor A_reg(14) xor A_reg(15) xor
            A_reg(16) xor A_reg(17) xor A_reg(18) xor A_reg(19) xor
            A_reg(20) xor A_reg(21) xor A_reg(22) xor A_reg(23) xor
            A_reg(24) xor A_reg(25) xor A_reg(26) xor A_reg(27) xor
            A_reg(28) xor A_reg(29) xor A_reg(30) xor A_reg(31) xor
            A_reg(32) xor A_reg(33) xor A_reg(34) xor A_reg(35) xor
            A_reg(36) xor A_reg(37) xor A_reg(38) xor A_reg(39) xor
            A_reg(40) xor A_reg(41) xor A_reg(42) xor A_reg(43) xor
            A_reg(44) xor A_reg(45) xor A_reg(46) xor A_reg(47) xor
            A_reg(48) xor A_reg(49) xor A_reg(50) xor A_reg(51) xor
            A_reg(52) xor A_reg(53) xor A_reg(54) xor A_reg(55) xor
            A_reg(56) xor A_reg(57) xor A_reg(58) xor A_reg(59) xor
            A_reg(60) xor A_reg(61) xor A_reg(62) xor A_reg(63);  --parity
flags(3) <= '0';  --overflow 
flags(4) <= '0';  --auxiliary carry
flags(5) <= A_reg(63);  --sign
flags(6) <= '0'; --div by zero

end Behavioral;