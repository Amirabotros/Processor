----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/25/2025 11:53:36 PM
-- Design Name: 
-- Module Name: Datapath_Package - Behavioral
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


package Datapath_Package is
component RegisterFile is
    Port ( read_sel1 : in STD_LOGIC_VECTOR (4 downto 0);
           read_sel2 : in STD_LOGIC_VECTOR (4 downto 0);
           write_sel : in STD_LOGIC_VECTOR (4 downto 0);
           write_ena : in STD_LOGIC;
           clk : in STD_LOGIC;
           write_data : in STD_LOGIC_VECTOR (31 downto 0);
           data1 : out STD_LOGIC_VECTOR (31 downto 0);
           data2 : out STD_LOGIC_VECTOR (31 downto 0)
   );
end component;

component Alu32 is
    Port ( data1   : in  STD_LOGIC_VECTOR (31 downto 0);
            data2   : in  STD_LOGIC_VECTOR (31 downto 0);
            aluop   : in  STD_LOGIC_VECTOR (3 downto 0);
            dataout : out STD_LOGIC_VECTOR (31 downto 0);
            zflag   : out STD_LOGIC
    );
end component;

component D_FlipFlop
    Port ( 
        clk, drst : in  STD_LOGIC;
        d          : in  STD_LOGIC_VECTOR (31 downto 0);
        q          : out STD_LOGIC_VECTOR (31 downto 0);
        l : in STD_LOGIC
    );
end component;

component Mux2 
    Generic ( n : integer := 32 );
    Port ( 
        Muxin1, Muxin2 : in  STD_LOGIC_VECTOR (n-1 downto 0);
        MuxSel      : in  STD_LOGIC;
        Muxout      : out STD_LOGIC_VECTOR (n-1 downto 0)
    );
end component;


component Shiftleft 
    Generic ( n : integer := 32 );
    Port ( 
        x : in  STD_LOGIC_VECTOR (n-1 downto 0);
        y : out STD_LOGIC_VECTOR (n-1 downto 0)
    );
end component;


component SignExt 
    Port ( 
        a : in  STD_LOGIC_VECTOR (15 downto 0);
        b : out STD_LOGIC_VECTOR (31 downto 0)
    );
end component;


end Datapath_Package;