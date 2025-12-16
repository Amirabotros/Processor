----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/15/2025 03:08:33 PM
-- Design Name: 
-- Module Name: Mux2 - Behavioral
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
use IEEE.STD_LOGIC_ARITH.ALL;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity Mux2 is
generic (n : INTEGER := 32);
    Port ( Muxin1 : in STD_LOGIC_VECTOR (n - 1 downto 0);
           Muxin2 : in STD_LOGIC_VECTOR (n - 1 downto 0);
           Muxout : out STD_LOGIC_VECTOR (n - 1 downto 0);
           MuxSel : in STD_LOGIC);
end Mux2;

architecture Behavioral of Mux2 is

begin
Muxout <= Muxin1 WHEN MuxSel = '0' ELSE Muxin2;

end Behavioral;
