---------------------------------------------------------------------------------- 
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/10/2025 10:03:12 AM 
-- Design Name: 
-- Module Name: multiplication - Behavioral 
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
-- use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
-- library UNISIM;
-- use UNISIM.VComponents.all;

entity multiplication is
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
           flags : out STD_LOGIC_VECTOR (6 downto 0));
end multiplication;

architecture Structural of multiplication is

signal A_reg : std_logic_vector(63 downto 0);
signal B_reg : std_logic_vector(63 downto 0);
signal Q_reg : std_logic_vector(31 downto 0);
signal SUM_out : std_logic_vector(63 downto 0);
signal A_next : std_logic_vector(63 downto 0);
signal B_next : std_logic_vector(63 downto 0);
signal Q_next : std_logic_vector(31 downto 0);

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

component adder_64 is
     Port ( a : in STD_LOGIC_VECTOR(63 downto 0);
            b : in STD_LOGIC_VECTOR(63 downto 0);
            sum : out STD_LOGIC_VECTOR(63 downto 0));
end component;

begin

adder_inst : adder_64
    port map ( a => A_reg,
               b => B_reg,
               sum => SUM_out); 

A_next <= (others => '0') when load_a = '1' else
           SUM_out when add_en = '1' else
           A_reg;

B_next <= x"00000000" & a_in when load_b = '1' else
          B_reg(62 downto 0) & '0' when shift_b = '1' else
          B_reg;

Q_next <= b_in when load_q = '1' else
          '0' & Q_reg(31 downto 1) when shift_q = '1' else
           Q_reg;

A_reg_inst : register_64
    port map ( clk => clk,
              reset => reset,
              load => '1',
              d => A_next,
              q => A_reg);

B_reg_inst : register_64
    port map ( clk => clk,
               reset => reset,
               load => '1',
               d => B_next,
               q => B_reg);

Q_reg_inst : register_32
    port map ( clk => clk,
               reset => reset,
               load => '1',
               d => Q_next,
               q => Q_reg);

 
product <= A_reg;
q0 <= Q_reg(0);


flags(0) <= '1' when A_reg = x"0000000000000000" else '0';  --zero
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
flags(6) <= '0';  --divide by zero

end Structural;
