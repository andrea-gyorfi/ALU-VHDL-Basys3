----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/08/2025 05:44:29 PM
-- Design Name: 
-- Module Name: top - Behavioral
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

entity top is
    Port ( clk : in STD_LOGIC;
           reset : in STD_LOGIC;
           start : in STD_LOGIC;
           stop : out STD_LOGIC;
           en_instr : in STD_LOGIC;
           result : out STD_LOGIC_VECTOR (63 downto 0);
           flags : out STD_LOGIC_VECTOR (6 downto 0));
end top;

architecture Behavioral of top is

signal pc_addr_32 : STD_LOGIC_VECTOR(31 downto 0) := (others => '0'); 
signal imem_addr_8 : unsigned(7 downto 0); 
    
signal instruction : STD_LOGIC_VECTOR(67 downto 0);
signal alu_opc : STD_LOGIC_VECTOR(3 downto 0);
signal alu_a : STD_LOGIC_VECTOR(31 downto 0);
signal alu_b : STD_LOGIC_VECTOR(31 downto 0);
    
signal alu_start : STD_LOGIC;
signal alu_stop : STD_LOGIC;
signal alu_flags : STD_LOGIC_VECTOR(6 downto 0);
signal alu_result : STD_LOGIC_VECTOR(63 downto 0);
    
begin

pc_inst : entity work.program_counter(Behavioral)
    port map (
        clk => clk,
        reset => reset,
        en => en_instr, 
        pc_out => pc_addr_32
        );
      
imem_addr_8 <= unsigned(pc_addr_32(7 downto 0));

instr_inst : entity work.instr_memory(Behavioral)
    port map (
        addr => imem_addr_8, 
        instr => instruction
        );
    
alu_opc <= instruction(67 downto 64);  
alu_a <= instruction(63 downto 32);  
alu_b <= instruction(31 downto 0);   

alu_start <= start;

alu_inst : entity work.alu32(Behavioral)
    port map (
        clk => clk,
        start => alu_start,
        stop => alu_stop,
        a => alu_a,
        b => alu_b,
        reset => reset,
        idop => alu_opc,
        flags => alu_flags,
        result => alu_result
        );

stop <= alu_stop;
result <= alu_result;
flags <= alu_flags;

end Behavioral;
