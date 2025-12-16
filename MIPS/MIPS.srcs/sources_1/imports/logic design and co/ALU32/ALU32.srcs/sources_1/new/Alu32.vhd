----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/25/2025 10:33:01 PM
-- Design Name: 
-- Module Name: Alu32 - Behavioral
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

entity Alu32 is
    Port ( data1 : in STD_LOGIC_VECTOR (31 downto 0);
           data2 : in STD_LOGIC_VECTOR (31 downto 0);
           aluop : in STD_LOGIC_VECTOR (3 downto 0);
           dataout : out STD_LOGIC_VECTOR (31 downto 0);
           zflag : out STD_LOGIC);
end Alu32;

architecture Behavioral of Alu32 is
signal result : STD_LOGIC_VECTOR (31 downto 0);
signal Bbar : STD_LOGIC_VECTOR (31 downto 0);
signal cin : STD_LOGIC;
signal sum : STD_LOGIC_VECTOR (31 downto 0);
signal overflow : std_logic;

begin
Bbar <= not data2 when (aluop = "0110" or aluop = "0111") else data2;
cin <= '1' when (aluop = "0110" or aluop = "0111") else '0';
sum <= data1 + Bbar + cin;
overflow <= '1' when (data1(31) = data2(31)) and (sum(31)  /= data1(31)) else '0';

process (data1, data2, aluop, sum)
begin
        case aluop is
            when "0000" => result <= data1 and data2;
            when "0001" => result <= data1 or data2;
            when "0010" => result <= sum;
            when "0110" => result <= sum;
            when "1100" => result <= data1 nor data2;
            when "0111" => result <= "0000000000000000000000000000000" & (sum(31) xor overflow);
            when others => result <= (others => '0');
        end case;
    end process;
    zflag   <= '1' when result = x"00000000" else '0';
    dataout <= result;
end Behavioral;
