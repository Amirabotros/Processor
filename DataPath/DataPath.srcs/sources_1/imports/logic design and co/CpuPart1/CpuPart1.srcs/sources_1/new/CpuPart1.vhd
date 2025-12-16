----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/25/2025 11:52:24 PM
-- Design Name: 
-- Module Name: CpuPart1 - Behavioral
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
use work.Datapath_Package.all;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity CpuPart1 is
    Port ( clk : in STD_LOGIC;
           rst : in STD_LOGIC;
           instr : in STD_LOGIC_VECTOR (31 downto 0);
           aluoperation : in STD_LOGIC_VECTOR (3 downto 0);
           zero : out STD_LOGIC;
           regwrite : in STD_LOGIC;
           aluout : buffer STD_LOGIC_VECTOR (31 downto 0));
end CpuPart1;

architecture Behavioral of CpuPart1 is
signal Rdata1 : STD_LOGIC_VECTOR (31 downto 0);
signal Rdata2 : STD_LOGIC_VECTOR (31 downto 0);
signal aluoutput : STD_LOGIC_VECTOR (31 downto 0);

begin

aluout <= aluoutput;

Regfile : RegisterFile 
port map( read_sel1 => instr(25 downto 21), 
           read_sel2 => instr(20 downto 16),
           write_sel => instr(15 downto 11),
           write_ena => regwrite,
           clk => clk,
           write_data => aluoutput,
           data1 => Rdata1,
           data2 => Rdata2
           );
           
Alufile : Alu32
port map( data1 => Rdata1,
           data2 => Rdata2,
           aluop => aluoperation,
           dataout => aluoutput,
           zflag => Zero
           );

end Behavioral;
