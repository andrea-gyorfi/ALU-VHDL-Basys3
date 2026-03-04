----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/08/2025 03:19:50 PM
-- Design Name: 
-- Module Name: instr_memory - Behavioral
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

entity instr_memory is
    Port ( addr : in UNSIGNED(7 downto 0); 
           instr : out STD_LOGIC_VECTOR(67 downto 0));
end instr_memory;

architecture Behavioral of instr_memory is

type rom_type is array(0 to 255) of std_logic_vector(67 downto 0);

   signal rom : rom_type := (
    -- ADD instructions
    1 => "0000" & x"000000F3" & x"00000078", -- 243 + 120 = 363 -> 0000016B
    2 => "0000" & x"FFFFFFF6" & x"00000049", -- -10 + 73 = 63 -> 0000003F
    3 => "0000" & x"7FFFFFFF" & x"000000AA", -- 2147483647 + 170 = -2147483479 (overflow) -> 800000A9
    4 => "0000" & x"FFFFFFF6" & x"FFFFFFF4", -- -10 + -12 = -22 -> FFFFFFEA
    -- SUB instructions
    5 => "0001" & x"0000019A" & x"00000193", -- 410 - 403 = 7 -> 00000007
    6 => "0001" & x"FFFFFFEF" & x"FFFFFFFD", -- -17 - (-3) = -14 -> FFFFFFF2
    7 => "0001" & x"80000000" & x"0000000A", -- -2147483648 - 10 = 2147483638 (overflow) -> 7FFFFFF6
    -- INC instructions
    8 => "0010" & x"FFFFFFFA" & x"00000000", -- -6 + 1 = -5 -> FFFFFFFB
    9 => "0010" & x"0000000F" & x"00000000", -- 15 + 1 = 16 -> 00000010
    -- DEC instructions
    10 => "0011" & x"80000005" & x"00000000", -- -2147483643 - 1 = -2147483644 -> 80000004
    11 => "0011" & x"00000010" & x"00000000", -- 16 - 1 = 15 -> 0000000F
    -- NEG instructions
    12 => "0100" & x"00000005" & x"00000000", --  5 -> -5 = FFFFFFFB
    13 => "0100" & x"F000000A" & x"00000000", -- -268435446 -> 268435446 = 0FFFFFF6 
    -- AND instructions
    14 => "0101" & x"0000000F" & x"000000F0", -- 15 & 240 = 0 -> 00000000
    15 => "0101" & x"A13078AA" & x"12C004B1", -- 2704308394 & 314574001 = 160 -> 000000A0
    -- OR instructions
    16 => "0110" & x"0000000A" & x"000000B0", -- 10 | 176 = 186 -> 000000BA
    17 => "0110" & x"3182BF21" & x"1024B019", -- 830652193 | 270839833 = 833011513 -> 31A6BF39
    -- NOT instructions
    18 => "0111" & x"00000006" & x"00000000", -- ~6 = 4294967289 -> FFFFFFF9
    19 => "0111" & x"FFFFFFF2" & x"00000000", -- ~4294967282 = 13 -> 0000000D
    -- LEFT ROT instructions 
    20 => "1000" & x"80000001" & x"00000000", -- 2147483649 -> 3 = 00000003
    21 => "1000" & x"00000005" & x"00000000", -- 5 -> 10 = 0000000A
    -- RIGHT ROT instructions 
    22 => "1001" & x"80000001" & x"00000000", -- 2147483649 -> 3221225472 = C0000000
    23 => "1001" & x"00000007" & x"00000000", -- 7 -> 2147483651 = 80000003
    -- MUL instructions 
    24 => "1010" & x"00000008" & x"00000007", -- 8 * 7 = 56 -> 00000000 00000038
    25 => "1010" & x"FFFFFFF8" & x"00000007", -- -8 * 7 = -56 -> FFFFFFFF FFFFFFC8
    26 => "1010" & x"00000008" & x"FFFFFFF9", -- 8 * -7 = -56 -> FFFFFFFF FFFFFFC8
    27 => "1010" & x"FFFFFFF8" & x"FFFFFFF9", -- -8 * -7 = 56 -> 00000000 00000038
    28 => "1010" & x"6FFFFFFF" & x"000000AB", -- 1879048191 * 171 = 321317240661 -> 0000004A CFFFFF55
    29 => "1010" & x"00000006" & x"00000000", -- 6 * 0 = 0 -> 00000000 00000000
    -- DIV instructions 
    30 => "1011" & x"00000064" & x"0000000A", -- 100 / 10 = 10 -> 0000000A 00000000
    31 => "1011" & x"0000001C" & x"00000003", -- 28 / 3 = 9 r 1 -> 00000009 00000001
    32 => "1011" & x"FFFFFFE4" & x"00000003", -- -28 / 3 = -9 r -1 -> FFFFFFF7 FFFFFFFF
    33 => "1011" & x"0000001C" & x"FFFFFFFD", -- 28 / -3 = -9 r 1 -> FFFFFFF7 00000001
    34 => "1011" & x"0000001C" & x"00000000",  -- 28 / 0 = 0 (div by 0) -> 00000000 00000000
    35 => "1011" & x"FFFFFFE4" & x"FFFFFFFD", -- -28 / -3 = 9 r -1 -> 00000009 FFFFFFFF
    others => (others => '0'));

begin
    
instr <= rom(to_integer(addr));

end Behavioral;