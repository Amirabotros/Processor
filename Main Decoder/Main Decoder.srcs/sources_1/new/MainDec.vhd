----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/13/2025 11:13:32 PM
-- Design Name: 
-- Module Name: MainDec - Behavioral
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

entity MainDec is
    Port ( opcode : in STD_LOGIC_VECTOR (5 downto 0);
           MemtoReg : out STD_LOGIC;
           Memwrite : out STD_LOGIC;
           branch : out STD_LOGIC;
           Alusrc : out STD_LOGIC;
           RegDst : out STD_LOGIC;
           Regwrite : out STD_LOGIC;
           jump : out STD_LOGIC;
           Aluop : out STD_LOGIC_VECTOR (1 downto 0));
end MainDec;

architecture Behavioral of MainDec is
signal controls: STD_LOGIC_VECTOR (8 downto 0);
begin

process(opcode)
begin
case opcode is
when "000000" => controls <= "110000010";
when "100011" => controls <= "101001000";
when "101011" => controls <= "001010000";
when "000100" => controls <= "000100001";
when "001000" => controls <= "101000000";
when "000010" => controls <= "000000100";
when others => controls <= "---------";
end case;
end process;

(Regwrite, RegDst, Alusrc, branch, Memwrite, MemtoReg, jump, Aluop(1), Aluop(0)) <= controls;

end Behavioral;
