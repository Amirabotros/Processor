----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/24/2025 11:55:20 PM
-- Design Name: 
-- Module Name: Mux32 - Behavioral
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

entity Mux32 is
    Port ( sel : in STD_LOGIC_VECTOR (4 downto 0);
           in0 : in STD_LOGIC_VECTOR (31 downto 0);
           in1 : in STD_LOGIC_VECTOR (31 downto 0);
           in2 : in STD_LOGIC_VECTOR (31 downto 0);
           in3 : in STD_LOGIC_VECTOR (31 downto 0);
           in4 : in STD_LOGIC_VECTOR (31 downto 0);
           in5 : in STD_LOGIC_VECTOR (31 downto 0);
           in6 : in STD_LOGIC_VECTOR (31 downto 0);
           in7 : in STD_LOGIC_VECTOR (31 downto 0);
           in8 : in STD_LOGIC_VECTOR (31 downto 0);
           in9 : in STD_LOGIC_VECTOR (31 downto 0);
           in10 : in STD_LOGIC_VECTOR (31 downto 0);
           in11 : in STD_LOGIC_VECTOR (31 downto 0);
           in12 : in STD_LOGIC_VECTOR (31 downto 0);
           in13 : in STD_LOGIC_VECTOR (31 downto 0);
           in14 : in STD_LOGIC_VECTOR (31 downto 0);
           in15 : in STD_LOGIC_VECTOR (31 downto 0);
           in16 : in STD_LOGIC_VECTOR (31 downto 0);
           in17 : in STD_LOGIC_VECTOR (31 downto 0);
           in18 : in STD_LOGIC_VECTOR (31 downto 0);
           in19 : in STD_LOGIC_VECTOR (31 downto 0);
           in20 : in STD_LOGIC_VECTOR (31 downto 0);
           in21 : in STD_LOGIC_VECTOR (31 downto 0);
           in22 : in STD_LOGIC_VECTOR (31 downto 0);
           in23 : in STD_LOGIC_VECTOR (31 downto 0);
           in24 : in STD_LOGIC_VECTOR (31 downto 0);
           in25 : in STD_LOGIC_VECTOR (31 downto 0);
           in26 : in STD_LOGIC_VECTOR (31 downto 0);
           in27 : in STD_LOGIC_VECTOR (31 downto 0);
           in28 : in STD_LOGIC_VECTOR (31 downto 0);
           in29 : in STD_LOGIC_VECTOR (31 downto 0);
           in30 : in STD_LOGIC_VECTOR (31 downto 0);
           in31 : in STD_LOGIC_VECTOR (31 downto 0);
           y : out STD_LOGIC_VECTOR (31 downto 0));
end Mux32;

architecture Behavioral of Mux32 is

begin
y <= in0  WHEN sel = "00000" ELSE
         in1  WHEN sel = "00001" ELSE
         in2  WHEN sel = "00010" ELSE
         in3  WHEN sel = "00011" ELSE
         in4  WHEN sel = "00100" ELSE
         in5  WHEN sel = "00101" ELSE
         in6  WHEN sel = "00110" ELSE
         in7  WHEN sel = "00111" ELSE
         in8  WHEN sel = "01000" ELSE
         in9  WHEN sel = "01001" ELSE
         in10 WHEN sel = "01010" ELSE
         in11 WHEN sel = "01011" ELSE
         in12 WHEN sel = "01100" ELSE
         in13 WHEN sel = "01101" ELSE
         in14 WHEN sel = "01110" ELSE
         in15 WHEN sel = "01111" ELSE
         in16 WHEN sel = "10000" ELSE
         in17 WHEN sel = "10001" ELSE
         in18 WHEN sel = "10010" ELSE
         in19 WHEN sel = "10011" ELSE
         in20 WHEN sel = "10100" ELSE
         in21 WHEN sel = "10101" ELSE
         in22 WHEN sel = "10110" ELSE
         in23 WHEN sel = "10111" ELSE
         in24 WHEN sel = "11000" ELSE
         in25 WHEN sel = "11001" ELSE
         in26 WHEN sel = "11010" ELSE
         in27 WHEN sel = "11011" ELSE
         in28 WHEN sel = "11100" ELSE
         in29 WHEN sel = "11101" ELSE
         in30 WHEN sel = "11110" ELSE
         in31 WHEN sel = "11111" ELSE
         (others => '0'); 
end Behavioral;
