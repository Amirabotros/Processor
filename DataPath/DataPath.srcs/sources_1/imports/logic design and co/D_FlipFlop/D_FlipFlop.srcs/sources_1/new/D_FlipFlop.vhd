----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/25/2025 12:24:26 AM
-- Design Name: 
-- Module Name: D_FlipFlop - Behavioral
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

entity D_FlipFlop is
    Port ( clk : in STD_LOGIC;
           d : in STD_LOGIC_VECTOR (31 downto 0);
           drst : in STD_LOGIC;
           q : out STD_LOGIC_VECTOR (31 downto 0);
           l : in STD_LOGIC);
end D_FlipFlop;

architecture Behavioral of D_FlipFlop is

begin
process(clk, drst)
begin
if (drst = '1') then
q <= (others => '0');
elsif (clk'Event and clk = '1') then
if (l = '1') then
q <= d;
end if;
end if;
end process;
end Behavioral;