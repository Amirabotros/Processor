----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/13/2025 11:32:05 PM
-- Design Name: 
-- Module Name: AluDec - Behavioral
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

entity AluDec is
    Port ( Aluop : in STD_LOGIC_VECTOR (1 downto 0);
           Funct : in STD_LOGIC_VECTOR (5 downto 0);
           AluControl : out STD_LOGIC_VECTOR (3 downto 0));
end AluDec;

architecture Behavioral of AluDec is
begin
process(Aluop, Funct)
begin
case Aluop is
when "00" => AluControl <= "0010";
when "01" => AluControl <= "0110";
when others =>
  case Funct is
     when "100000" => AluControl <= "0010";
     when "100010" => AluControl <= "0110";
     when "100100" => AluControl <= "0000";
     when "100101" => AluControl <= "0001";
     when "101010" => AluControl <= "0111";
     when "100111" => AluControl <= "1100";
     when others => AluControl <= "----";
  end case;
end case;
end process;

end Behavioral;
