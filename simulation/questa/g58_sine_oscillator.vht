-- Copyright (C) 2025  Altera Corporation. All rights reserved.
-- Your use of Altera Corporation's design tools, logic functions 
-- and other software and tools, and any partner logic 
-- functions, and any output files from any of the foregoing 
-- (including device programming or simulation files), and any 
-- associated documentation or information are expressly subject 
-- to the terms and conditions of the Altera Program License 
-- Subscription Agreement, the Altera Quartus Prime License Agreement,
-- the Altera IP License Agreement, or other applicable license
-- agreement, including, without limitation, that your use is for
-- the sole purpose of programming logic devices manufactured by
-- Altera and sold by Altera or its authorized distributors.  Please
-- refer to the Altera Software License Subscription Agreements 
-- on the Quartus Prime software download page.

-- ***************************************************************************
-- This file contains a Vhdl test bench template that is freely editable to   
-- suit user's needs .Comments are provided in each section to help the user  
-- fill out necessary details.                                                
-- ***************************************************************************
-- Generated on "02/21/2026 01:26:04"
                                                            
-- Vhdl Test Bench template for design  :  g58_sine_oscillator
-- 
-- Simulation tool : Questa Altera FPGA (VHDL)
-- 

LIBRARY ieee;                                               
USE ieee.std_logic_1164.all;                                

ENTITY g58_sine_oscillator_vhd_tst IS
END g58_sine_oscillator_vhd_tst;
ARCHITECTURE g58_sine_oscillator_arch OF g58_sine_oscillator_vhd_tst IS
-- constants                                                 
-- signals                                                   
SIGNAL CLK : STD_LOGIC;
SIGNAL cosine : STD_LOGIC_VECTOR(23 DOWNTO 0);
SIGNAL f : STD_LOGIC_VECTOR(23 DOWNTO 0);
SIGNAL RESET : STD_LOGIC;
SIGNAL sine : STD_LOGIC_VECTOR(23 DOWNTO 0);
COMPONENT g58_sine_oscillator
	PORT (
	CLK : IN STD_LOGIC;
	cosine : OUT STD_LOGIC_VECTOR(23 DOWNTO 0);
	f : IN STD_LOGIC_VECTOR(23 DOWNTO 0);
	RESET : IN STD_LOGIC;
	sine : OUT STD_LOGIC_VECTOR(23 DOWNTO 0)
	);
END COMPONENT;
BEGIN
	i1 : g58_sine_oscillator
	PORT MAP (
-- list connections between master ports and signals
	CLK => CLK,
	cosine => cosine,
	f => f,
	RESET => RESET,
	sine => sine
	);
init : PROCESS                                               
-- variable declarations                                     
BEGIN                                                        
        -- code that executes only once                      
WAIT;                                                       
END PROCESS init;                                           
always : PROCESS                                              
-- optional sensitivity list                                  
-- (        )                                                 
-- variable declarations                                      
BEGIN                                                         
        -- code executes for every event on sensitivity list  
WAIT;                                                        
END PROCESS always;                                          
END g58_sine_oscillator_arch;
