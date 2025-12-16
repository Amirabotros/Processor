----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/14/2025 12:53:16 AM
-- Design Name: 
-- Module Name: Shiftleft - Behavioral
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

entity Shiftleft is
generic (n: INTEGER := 32);
    Port ( x : in STD_LOGIC_VECTOR (n-1 downto 0);
           y : out STD_LOGIC_VECTOR (n-1 downto 0));
end Shiftleft;

architecture Behavioral of Shiftleft is

begin
y <= x(n-3 downto 0) & "00";

end Behavioral;
