library ieee;
use ieee.std_logic_1164.all;

entity MIPS is port(
          clk : in std_logic;
          rst : in std_logic);
end MIPS;

architecture model of MIPS is
    component PC port(
            inPC : in std_logic_vector(31 downto 0);
           outPC : out std_logic_vector(31 downto 0);
             clk : in std_logic;
             rst : in std_logic);
  end component;
  
  component Adder32 port(
          A : in STD_LOGIC_VECTOR (31 downto 0);
          B : in STD_LOGIC_VECTOR (31 downto 0);
          C : out STD_LOGIC_VECTOR (31 downto 0));
  end component;
  
  component Imem port(
                Addr : in STD_LOGIC_VECTOR(31 downto 0);
                C : out STD_LOGIC_VECTOR(31 downto 0));
  end component;   
  
  component ALUcontrol port(
                  OP_5to0 : in STD_LOGIC_VECTOR (5 downto 0);
                   ALU_op : in STD_LOGIC_VECTOR (1 downto 0);
                operation : out STD_LOGIC_VECTOR (3 downto 0));
  end component;

  component Control port(
           OP_5to0 : in STD_LOGIC_VECTOR (5 downto 0);
            RegDst : out STD_LOGIC;
          RegWrite : out STD_LOGIC;
            ALUSrc : out STD_LOGIC;
            Branch : out STD_LOGIC;
           MemRead : out STD_LOGIC;
          MemWrite : out STD_LOGIC;
          MemtoReg : out STD_LOGIC;
            ALU_op : out STD_LOGIC_VECTOR (1 downto 0));
  end component;
  
  component Registerfile port(
           Datain : in STD_LOGIC_VECTOR (31 downto 0);
           rAddr1 : in STD_LOGIC_VECTOR (4 downto 0);
           rAddr2 : in STD_LOGIC_VECTOR (4 downto 0);
           wAddr  : in STD_LOGIC_VECTOR (4 downto 0);
           we     : in STD_LOGIC;
           clk    : in STD_LOGIC;
           reset  : in STD_LOGIC;
         Dataout1 : out STD_LOGIC_VECTOR (31 downto 0);
         Dataout2 : out STD_LOGIC_VECTOR (31 downto 0));
  end component; 
  
  component Mux32_2to1 port(
              MUXin1 : in std_logic_vector(31 downto 0);
              MUXin2 : in std_logic_vector(31 downto 0);
              MUXout : out std_logic_vector(31 downto 0);
              sel    : in std_logic);
  end component;
  
  component Mux5_2to1 port(
              MUXin1 : in std_logic_vector(4 downto 0);
              MUXin2 : in std_logic_vector(4 downto 0);
              MUXout : out std_logic_vector(4 downto 0);
              sel    : in std_logic);
  end component;
     
  component Signextension port(
          Instr_15to0 : in STD_LOGIC_VECTOR (15 downto 0);
        Sign_extended : out STD_LOGIC_VECTOR (31 downto 0));
  end component;
         
  component ALU port(
            in1    : in std_logic_vector(31 downto 0);
            in2    : in std_logic_vector(31 downto 0);
            op     : in std_logic_vector(3 downto 0);
            outALU : out std_logic_vector(31 downto 0);
            Zero   : out std_logic); 
  end component;
  
  component Datamem port(
                Addr : in STD_LOGIC_VECTOR(31 downto 0);
                WriteData : in STD_LOGIC_VECTOR(31 downto 0);
                MemWrite : in STD_LOGIC;
                MemRead : in STD_LOGIC;
                reset : in STD_LOGIC;
                clk : in STD_LOGIC;
                OutData : out STD_LOGIC_VECTOR(31 downto 0));
  end component;
  
  signal s_inPC, s_outPC : std_logic_vector(31 downto 0);
  signal s_ImemOut : std_logic_vector (31 downto 0);
  signal s_rsrt : std_logic_vector (4 downto 0);
  signal s_Sign_extended : std_logic_vector(31 downto 0);
  signal s_Ioffset : std_logic_vector(31 downto 0);
  signal s_nextI : std_logic_vector(31 downto 0);
  signal s_RFout1, s_RFout2 : std_logic_vector(31 downto 0);
  signal s_ALUin2 : std_logic_vector(31 downto 0);
  signal s_ALUop : std_logic_vector(3 downto 0);
  signal s_Zero, s_ZAB : std_logic;
  signal s_ALUout : std_logic_vector(31 downto 0);
  signal s_RegDst, s_RegWrite ,s_ALUSrc, s_Branch : std_logic;
  signal s_MemRead, s_MemWrite, s_MemtoReg : std_logic;
  signal s_CALU_op : std_logic_vector(1 downto 0);
  signal s_MemOut, s_RFWriteData : std_logic_vector(31 downto 0);
  begin
    PC1: PC port map(
        inPC=>s_inPC,
       outPC=>s_outPC, 
         clk=>clk, 
         rst=>rst);
      
    IMEM1: Imem port map(
          Addr=>s_outPC, 
             C=>s_ImemOut);
      
    CONTROL1: Control port map(
     OP_5to0=>s_ImemOut(31 downto 26),
      RegDst=>s_RegDst,
    RegWrite=>s_RegWrite, 
      ALUSrc=>s_ALUSrc,
      Branch=>s_Branch,
     MemRead=>s_MemRead,
    MemWrite=>s_MemWrite,
    MemtoReg=>s_MemtoReg,
      ALU_op=>s_CALU_op);
    
    ALUCONTROL1: ALUcontrol port map(
      OP_5to0=>s_ImemOut(5 downto 0), 
       ALU_op=>s_CALU_op, 
    operation=>s_ALUop);
      
    MUX1: Mux5_2to1 port map(
      MUXin1=>s_ImemOut(20 downto 16), 
      MUXin2=>s_ImemOut(15 downto 11),
      MUXout=>s_rsrt,
         sel=>s_RegDst);
      
    REGFILE1: Registerfile port map(
      Datain=>s_RFWriteData, 
      rAddr1=>s_ImemOut(25 downto 21), 
      rAddr2=>s_rsrt,
       wAddr=>s_rsrt, 
          we=>s_RegWrite,
         clk=>clk,
       reset=>rst,
    Dataout1=>s_RFout1, 
    Dataout2=>s_RFout2);
      
    MUX2: Mux32_2to1 port map(
      MUXin1=>s_RFout2, 
      MUXin2=>s_Sign_extended,
      MUXout=>s_ALUin2,
         sel=>s_ALUSrc);
      
    ALU1: ALU port map(
       in1=>s_RFout1, 
       in2=>s_ALUin2,
        op=>s_ALUop,
    outALU=>s_ALUout, 
      Zero=>s_Zero);
      
    DATAMEM1: Datamem port map(
         Addr=>s_ALUout,
    WriteData=>s_RFout2,
     MemWrite=>s_MemWrite,
      MemRead=>s_MemRead,
        reset=>rst,
          clk=>clk,
      OutData=>s_MemOut);
      
    MUX3: Mux32_2to1 port map(
      MUXin1=>s_ALUout, 
      MUXin2=>s_MemOut,
      MUXout=>s_RFWriteData,
         sel=>s_MemtoReg);
    
    SIGNEXT1: Signextension port map(
      Instr_15to0=>s_ImemOut(15 downto 0),
    Sign_extended=>s_Sign_extended);
      
    ADDER1: Adder32 port map(
        A=>s_outPC, 
        B=>x"00000001", 
        C=>s_nextI);
      
    ADDER2: Adder32 port map(
        A=>s_nextI, 
        B=>s_Sign_extended, 
        C=>s_Ioffset);
    
    MUX4:Mux32_2to1 port map(
      MUXin1=>s_nextI, 
      MUXin2=>s_Ioffset,
      MUXout=>s_inPC, 
         sel=>s_ZAB);
    
    s_ZAB<= s_Zero and s_Branch;
end model;
