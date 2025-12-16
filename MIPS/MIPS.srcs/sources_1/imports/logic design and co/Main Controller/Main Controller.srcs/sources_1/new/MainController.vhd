----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 12/14/2025 12:09:38 AM
-- Design Name: 
-- Module Name: MainController - Behavioral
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
use Work.MainControllerPackage.all;

-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity MainController is
    Port ( opcode : in STD_LOGIC_VECTOR (5 downto 0);
           Funct : in STD_LOGIC_VECTOR (5 downto 0);
           Zero : in STD_LOGIC;
           Memwrite : out STD_LOGIC;
           Regwrite : out STD_LOGIC;
           RegDst : out STD_LOGIC;
           Alusrc : out STD_LOGIC;
           MemtoReg : out STD_LOGIC;
           Pcsrc : out STD_LOGIC;
           jump : out STD_LOGIC;
           AluControl : out STD_LOGIC_VECTOR (3 downto 0));
end MainController;

architecture Behavioral of MainController is
signal AluOps: STD_LOGIC_VECTOR (1 downto 0);
signal branchs: STD_LOGIC;
begin

maindecoder: MainDec Port map 
( 
        opcode => opcode,
        Memtoreg => Memtoreg,
        Memwrite => Memwrite,
        branch => branchs,
        Alusrc => Alusrc,
        RegDst => RegDst,
        Regwrite => Regwrite,
        jump => jump,
        Aluop => AluOps
        );

Aludecoder: AluDec Port map 
(
        Funct => Funct,
        Aluop => AluOps,
        AluControl => AluControl
        );
        
 Pcsrc <= branchs and Zero;  
end Behavioral;
