----------------------------------------------------------------------------------
-- Company: 
-- Engineer: 
-- 
-- Create Date: 11/25/2025 01:10:02 AM
-- Design Name: 
-- Module Name: RegisterFile - Behavioral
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
use work.Components.All;
-- Uncomment the following library declaration if using
-- arithmetic functions with Signed or Unsigned values
--use IEEE.NUMERIC_STD.ALL;

-- Uncomment the following library declaration if instantiating
-- any Xilinx leaf cells in this code.
--library UNISIM;
--use UNISIM.VComponents.all;

entity RegisterFile is
    Port ( read_sel1 : in STD_LOGIC_VECTOR (4 downto 0);
           read_sel2 : in STD_LOGIC_VECTOR (4 downto 0);
           write_sel : in STD_LOGIC_VECTOR (4 downto 0);
           write_ena : in STD_LOGIC;
           clk : in STD_LOGIC;
           write_data : in STD_LOGIC_VECTOR (31 downto 0);
           data1 : out STD_LOGIC_VECTOR (31 downto 0);
           data2 : out STD_LOGIC_VECTOR (31 downto 0));
end RegisterFile;

architecture Behavioral of RegisterFile is
signal Rrst : STD_LOGIC := '0';
signal dec_out : std_logic_vector(31 downto 0);
signal load_en : std_logic_vector(31 downto 0);
signal r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31 : std_logic_vector(31 downto 0);
begin

    Dec: Decoder port map( 
        writeadrs => write_sel,
        dcdr => dec_out
    );

    load_en(0)  <= '0'; 
    load_en(1)  <= write_ena AND dec_out(1);
    load_en(2)  <= write_ena AND dec_out(2);
    load_en(3)  <= write_ena AND dec_out(3);
    load_en(4)  <= write_ena AND dec_out(4);
    load_en(5)  <= write_ena AND dec_out(5);
    load_en(6)  <= write_ena AND dec_out(6);
    load_en(7)  <= write_ena AND dec_out(7);
    load_en(8)  <= write_ena AND dec_out(8);
    load_en(9)  <= write_ena AND dec_out(9);
    load_en(10) <= write_ena AND dec_out(10);
    load_en(11) <= write_ena AND dec_out(11);
    load_en(12) <= write_ena AND dec_out(12);
    load_en(13) <= write_ena AND dec_out(13);
    load_en(14) <= write_ena AND dec_out(14);
    load_en(15) <= write_ena AND dec_out(15);
    load_en(16) <= write_ena AND dec_out(16);
    load_en(17) <= write_ena AND dec_out(17);
    load_en(18) <= write_ena AND dec_out(18);
    load_en(19) <= write_ena AND dec_out(19);
    load_en(20) <= write_ena AND dec_out(20);
    load_en(21) <= write_ena AND dec_out(21);
    load_en(22) <= write_ena AND dec_out(22);
    load_en(23) <= write_ena AND dec_out(23);
    load_en(24) <= write_ena AND dec_out(24);
    load_en(25) <= write_ena AND dec_out(25);
    load_en(26) <= write_ena AND dec_out(26);
    load_en(27) <= write_ena AND dec_out(27);
    load_en(28) <= write_ena AND dec_out(28);
    load_en(29) <= write_ena AND dec_out(29);
    load_en(30) <= write_ena AND dec_out(30);
    load_en(31) <= write_ena AND dec_out(31);

Reg_0:  D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(0), d => write_data, q => r0);
    Reg_1:  D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(1), d => write_data, q => r1);
    Reg_2:  D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(2), d => write_data, q => r2);
    Reg_3:  D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(3), d => write_data, q => r3);
    Reg_4:  D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(4), d => write_data, q => r4);
    Reg_5:  D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(5), d => write_data, q => r5);
    Reg_6:  D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(6), d => write_data, q => r6);
    Reg_7:  D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(7), d => write_data, q => r7);
    Reg_8:  D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(8), d => write_data, q => r8);
    Reg_9:  D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(9), d => write_data, q => r9);
    Reg_10: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(10), d => write_data, q => r10);
    Reg_11: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(11), d => write_data, q => r11);
    Reg_12: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(12), d => write_data, q => r12);
    Reg_13: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(13), d => write_data, q => r13);
    Reg_14: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(14), d => write_data, q => r14);
    Reg_15: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(15), d => write_data, q => r15);
    Reg_16: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(16), d => write_data, q => r16);
    Reg_17: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(17), d => write_data, q => r17);
    Reg_18: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(18), d => write_data, q => r18);
    Reg_19: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(19), d => write_data, q => r19);
    Reg_20: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(20), d => write_data, q => r20);
    Reg_21: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(21), d => write_data, q => r21);
    Reg_22: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(22), d => write_data, q => r22);
    Reg_23: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(23), d => write_data, q => r23);
    Reg_24: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(24), d => write_data, q => r24);
    Reg_25: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(25), d => write_data, q => r25);
    Reg_26: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(26), d => write_data, q => r26);
    Reg_27: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(27), d => write_data, q => r27);
    Reg_28: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(28), d => write_data, q => r28);
    Reg_29: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(29), d => write_data, q => r29);
    Reg_30: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(30), d => write_data, q => r30);
    Reg_31: D_FlipFlop port map (clk => clk, drst => Rrst, l => load_en(31), d => write_data, q => r31);
    
    
Mux1: Mux32 port map (
        sel => read_sel1,
        in0=>r0, in1=>r1, in2=>r2, in3=>r3, in4=>r4, in5=>r5, in6=>r6, in7=>r7,
        in8=>r8, in9=>r9, in10=>r10, in11=>r11, in12=>r12, in13=>r13, in14=>r14, in15=>r15,
        in16=>r16, in17=>r17, in18=>r18, in19=>r19, in20=>r20, in21=>r21, in22=>r22, in23=>r23,
        in24=>r24, in25=>r25, in26=>r26, in27=>r27, in28=>r28, in29=>r29, in30=>r30, in31=>r31,
        y => data1
    );
    
Mux2: Mux32 port map (
        sel => read_sel2,
        in0=>r0, in1=>r1, in2=>r2, in3=>r3, in4=>r4, in5=>r5, in6=>r6, in7=>r7,
        in8=>r8, in9=>r9, in10=>r10, in11=>r11, in12=>r12, in13=>r13, in14=>r14, in15=>r15,
        in16=>r16, in17=>r17, in18=>r18, in19=>r19, in20=>r20, in21=>r21, in22=>r22, in23=>r23,
        in24=>r24, in25=>r25, in26=>r26, in27=>r27, in28=>r28, in29=>r29, in30=>r30, in31=>r31,
        y => data2
    );
  
end Behavioral;
