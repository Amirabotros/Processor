----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/25/2025 12:47:13 AM
-- Design Name: 
-- Module Name: Decoder - Behavioral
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

entity Decoder is
    Port ( writeadrs : in STD_LOGIC_VECTOR (4 downto 0);
           dcdr : out STD_LOGIC_VECTOR (31 downto 0));
end Decoder;

architecture Behavioral of Decoder is

begin
 process(writeadrs)
    begin
        dcdr <= (others => '0'); 
        case writeadrs is
            when "00000" => dcdr(0) <= '1';
            when "00001" => dcdr(1) <= '1';
            when "00010" => dcdr(2) <= '1';
            when "00011" => dcdr(3) <= '1';
            when "00100" => dcdr(4) <= '1';
            when "00101" => dcdr(5) <= '1';
            when "00110" => dcdr(6) <= '1';
            when "00111" => dcdr(7) <= '1';
            when "01000" => dcdr(8) <= '1';
            when "01001" => dcdr(9) <= '1';
            when "01010" => dcdr(10) <= '1';
            when "01011" => dcdr(11) <= '1';
            when "01100" => dcdr(12) <= '1';
            when "01101" => dcdr(13) <= '1';
            when "01110" => dcdr(14) <= '1';
            when "01111" => dcdr(15) <= '1';
            when "10000" => dcdr(16) <= '1';
            when "10001" => dcdr(17) <= '1';
            when "10010" => dcdr(18) <= '1';
            when "10011" => dcdr(19) <= '1';
            when "10100" => dcdr(20) <= '1';
            when "10101" => dcdr(21) <= '1';
            when "10110" => dcdr(22) <= '1';
            when "10111" => dcdr(23) <= '1';
            when "11000" => dcdr(24) <= '1';
            when "11001" => dcdr(25) <= '1';
            when "11010" => dcdr(26) <= '1';
            when "11011" => dcdr(27) <= '1';
            when "11100" => dcdr(28) <= '1';
            when "11101" => dcdr(29) <= '1';
            when "11110" => dcdr(30) <= '1';
            when "11111" => dcdr(31) <= '1';
            when others  => dcdr <= (others => '0');
        end case;
end process;

end Behavioral;
