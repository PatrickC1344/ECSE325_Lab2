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

-- VENDOR "Altera"
-- PROGRAM "Quartus Prime"
-- VERSION "Version 25.1std.0 Build 1129 10/21/2025 SC Lite Edition"

-- DATE "02/21/2026 01:25:43"

-- 
-- Device: Altera 5CSEMA5F31C6 Package FBGA896
-- 

-- 
-- This VHDL file should be used for Questa Altera FPGA (VHDL) only
-- 

LIBRARY ALTERA;
LIBRARY ALTERA_LNSIM;
LIBRARY CYCLONEV;
LIBRARY IEEE;
USE ALTERA.ALTERA_PRIMITIVES_COMPONENTS.ALL;
USE ALTERA_LNSIM.ALTERA_LNSIM_COMPONENTS.ALL;
USE CYCLONEV.CYCLONEV_COMPONENTS.ALL;
USE IEEE.NUMERIC_STD.ALL;
USE IEEE.STD_LOGIC_1164.ALL;

ENTITY 	g58_sine_oscillator IS
    PORT (
	CLK : IN std_logic;
	RESET : IN std_logic;
	f : IN IEEE.NUMERIC_STD.signed(23 DOWNTO 0);
	cosine : OUT IEEE.NUMERIC_STD.signed(23 DOWNTO 0);
	sine : OUT IEEE.NUMERIC_STD.signed(23 DOWNTO 0)
	);
END g58_sine_oscillator;

-- Design Ports Information
-- cosine[0]	=>  Location: PIN_AJ1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[1]	=>  Location: PIN_AF16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[2]	=>  Location: PIN_AG5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[3]	=>  Location: PIN_AB13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[4]	=>  Location: PIN_AH7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[5]	=>  Location: PIN_AH2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[6]	=>  Location: PIN_AB12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[7]	=>  Location: PIN_AG6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[8]	=>  Location: PIN_AA12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[9]	=>  Location: PIN_AD7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[10]	=>  Location: PIN_AB15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[11]	=>  Location: PIN_AF15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[12]	=>  Location: PIN_AF14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[13]	=>  Location: PIN_AF6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[14]	=>  Location: PIN_AJ2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[15]	=>  Location: PIN_AH8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[16]	=>  Location: PIN_AH14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[17]	=>  Location: PIN_AK7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[18]	=>  Location: PIN_AJ7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[19]	=>  Location: PIN_AJ9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[20]	=>  Location: PIN_AK9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[21]	=>  Location: PIN_AC14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[22]	=>  Location: PIN_AH13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- cosine[23]	=>  Location: PIN_AG13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[0]	=>  Location: PIN_AG8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[1]	=>  Location: PIN_AC12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[2]	=>  Location: PIN_AF8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[3]	=>  Location: PIN_AF11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[4]	=>  Location: PIN_AG10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[5]	=>  Location: PIN_AH3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[6]	=>  Location: PIN_AG2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[7]	=>  Location: PIN_AD12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[8]	=>  Location: PIN_AD14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[9]	=>  Location: PIN_AH5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[10]	=>  Location: PIN_AJ4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[11]	=>  Location: PIN_AK3,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[12]	=>  Location: PIN_AG11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[13]	=>  Location: PIN_AE13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[14]	=>  Location: PIN_AE14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[15]	=>  Location: PIN_AH9,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[16]	=>  Location: PIN_AJ6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[17]	=>  Location: PIN_AK2,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[18]	=>  Location: PIN_AJ5,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[19]	=>  Location: PIN_AK4,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[20]	=>  Location: PIN_AG12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[21]	=>  Location: PIN_AA13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[22]	=>  Location: PIN_AK6,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- sine[23]	=>  Location: PIN_AF13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- CLK	=>  Location: PIN_AB27,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- RESET	=>  Location: PIN_AK8,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[0]	=>  Location: PIN_AG17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[1]	=>  Location: PIN_AG1,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[2]	=>  Location: PIN_AJ14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[3]	=>  Location: PIN_AA14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[4]	=>  Location: PIN_AA15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[5]	=>  Location: PIN_V16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[6]	=>  Location: PIN_AF18,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[7]	=>  Location: PIN_AG16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[8]	=>  Location: PIN_AK13,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[9]	=>  Location: PIN_AK12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[10]	=>  Location: PIN_AH10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[11]	=>  Location: PIN_W15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[12]	=>  Location: PIN_AE16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[13]	=>  Location: PIN_AJ10,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[14]	=>  Location: PIN_AH12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[15]	=>  Location: PIN_AK11,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[16]	=>  Location: PIN_AJ12,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[17]	=>  Location: PIN_AE17,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[18]	=>  Location: PIN_AK14,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[19]	=>  Location: PIN_AG15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[20]	=>  Location: PIN_AG7,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[21]	=>  Location: PIN_Y16,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[22]	=>  Location: PIN_AH15,	 I/O Standard: 2.5 V,	 Current Strength: Default
-- f[23]	=>  Location: PIN_AJ11,	 I/O Standard: 2.5 V,	 Current Strength: Default


ARCHITECTURE structure OF g58_sine_oscillator IS
SIGNAL gnd : std_logic := '0';
SIGNAL vcc : std_logic := '1';
SIGNAL unknown : std_logic := 'X';
SIGNAL devoe : std_logic := '1';
SIGNAL devclrn : std_logic := '1';
SIGNAL devpor : std_logic := '1';
SIGNAL ww_devoe : std_logic;
SIGNAL ww_devclrn : std_logic;
SIGNAL ww_devpor : std_logic;
SIGNAL ww_CLK : std_logic;
SIGNAL ww_RESET : std_logic;
SIGNAL ww_f : std_logic_vector(23 DOWNTO 0);
SIGNAL ww_cosine : std_logic_vector(23 DOWNTO 0);
SIGNAL ww_sine : std_logic_vector(23 DOWNTO 0);
SIGNAL \Mult0~8_ACLR_bus\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \Mult0~8_CLK_bus\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \Mult0~8_ENA_bus\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \Mult0~8_AX_bus\ : std_logic_vector(26 DOWNTO 0);
SIGNAL \Mult0~8_AY_bus\ : std_logic_vector(26 DOWNTO 0);
SIGNAL \Mult0~8_RESULTA_bus\ : std_logic_vector(63 DOWNTO 0);
SIGNAL \Mult3~8_ACLR_bus\ : std_logic_vector(1 DOWNTO 0);
SIGNAL \Mult3~8_CLK_bus\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \Mult3~8_ENA_bus\ : std_logic_vector(2 DOWNTO 0);
SIGNAL \Mult3~8_AX_bus\ : std_logic_vector(26 DOWNTO 0);
SIGNAL \Mult3~8_AY_bus\ : std_logic_vector(26 DOWNTO 0);
SIGNAL \Mult3~8_RESULTA_bus\ : std_logic_vector(63 DOWNTO 0);
SIGNAL \Mult0~8_resulta\ : std_logic;
SIGNAL \Mult0~9\ : std_logic;
SIGNAL \Mult0~10\ : std_logic;
SIGNAL \Mult0~11\ : std_logic;
SIGNAL \Mult0~12\ : std_logic;
SIGNAL \Mult0~13\ : std_logic;
SIGNAL \Mult0~14\ : std_logic;
SIGNAL \Mult0~15\ : std_logic;
SIGNAL \Mult0~16\ : std_logic;
SIGNAL \Mult0~17\ : std_logic;
SIGNAL \Mult0~18\ : std_logic;
SIGNAL \Mult0~19\ : std_logic;
SIGNAL \Mult0~20\ : std_logic;
SIGNAL \Mult0~21\ : std_logic;
SIGNAL \Mult0~22\ : std_logic;
SIGNAL \Mult0~23\ : std_logic;
SIGNAL \Mult0~24\ : std_logic;
SIGNAL \Mult0~25\ : std_logic;
SIGNAL \Mult0~26\ : std_logic;
SIGNAL \Mult0~27\ : std_logic;
SIGNAL \Mult0~28\ : std_logic;
SIGNAL \Mult0~29\ : std_logic;
SIGNAL \Mult0~30\ : std_logic;
SIGNAL \Mult0~31\ : std_logic;
SIGNAL \Mult0~56\ : std_logic;
SIGNAL \Mult0~57\ : std_logic;
SIGNAL \Mult0~58\ : std_logic;
SIGNAL \Mult0~59\ : std_logic;
SIGNAL \Mult0~60\ : std_logic;
SIGNAL \Mult0~61\ : std_logic;
SIGNAL \Mult0~62\ : std_logic;
SIGNAL \Mult0~63\ : std_logic;
SIGNAL \Mult0~64\ : std_logic;
SIGNAL \Mult0~65\ : std_logic;
SIGNAL \Mult0~66\ : std_logic;
SIGNAL \Mult0~67\ : std_logic;
SIGNAL \Mult0~68\ : std_logic;
SIGNAL \Mult0~69\ : std_logic;
SIGNAL \Mult0~70\ : std_logic;
SIGNAL \Mult0~71\ : std_logic;
SIGNAL \Mult3~8_resulta\ : std_logic;
SIGNAL \Mult3~9\ : std_logic;
SIGNAL \Mult3~10\ : std_logic;
SIGNAL \Mult3~11\ : std_logic;
SIGNAL \Mult3~12\ : std_logic;
SIGNAL \Mult3~13\ : std_logic;
SIGNAL \Mult3~14\ : std_logic;
SIGNAL \Mult3~15\ : std_logic;
SIGNAL \Mult3~16\ : std_logic;
SIGNAL \Mult3~17\ : std_logic;
SIGNAL \Mult3~18\ : std_logic;
SIGNAL \Mult3~19\ : std_logic;
SIGNAL \Mult3~20\ : std_logic;
SIGNAL \Mult3~21\ : std_logic;
SIGNAL \Mult3~22\ : std_logic;
SIGNAL \Mult3~23\ : std_logic;
SIGNAL \Mult3~24\ : std_logic;
SIGNAL \Mult3~25\ : std_logic;
SIGNAL \Mult3~26\ : std_logic;
SIGNAL \Mult3~27\ : std_logic;
SIGNAL \Mult3~28\ : std_logic;
SIGNAL \Mult3~29\ : std_logic;
SIGNAL \Mult3~30\ : std_logic;
SIGNAL \Mult3~31\ : std_logic;
SIGNAL \Mult3~56\ : std_logic;
SIGNAL \Mult3~57\ : std_logic;
SIGNAL \Mult3~58\ : std_logic;
SIGNAL \Mult3~59\ : std_logic;
SIGNAL \Mult3~60\ : std_logic;
SIGNAL \Mult3~61\ : std_logic;
SIGNAL \Mult3~62\ : std_logic;
SIGNAL \Mult3~63\ : std_logic;
SIGNAL \Mult3~64\ : std_logic;
SIGNAL \Mult3~65\ : std_logic;
SIGNAL \Mult3~66\ : std_logic;
SIGNAL \Mult3~67\ : std_logic;
SIGNAL \Mult3~68\ : std_logic;
SIGNAL \Mult3~69\ : std_logic;
SIGNAL \Mult3~70\ : std_logic;
SIGNAL \Mult3~71\ : std_logic;
SIGNAL \~QUARTUS_CREATED_GND~I_combout\ : std_logic;
SIGNAL \CLK~input_o\ : std_logic;
SIGNAL \CLK~inputCLKENA0_outclk\ : std_logic;
SIGNAL \RESET~input_o\ : std_logic;
SIGNAL \f[0]~input_o\ : std_logic;
SIGNAL \f[1]~input_o\ : std_logic;
SIGNAL \f[2]~input_o\ : std_logic;
SIGNAL \f[3]~input_o\ : std_logic;
SIGNAL \f[4]~input_o\ : std_logic;
SIGNAL \f[5]~input_o\ : std_logic;
SIGNAL \f[6]~input_o\ : std_logic;
SIGNAL \f[7]~input_o\ : std_logic;
SIGNAL \f[8]~input_o\ : std_logic;
SIGNAL \f[9]~input_o\ : std_logic;
SIGNAL \f[10]~input_o\ : std_logic;
SIGNAL \f[11]~input_o\ : std_logic;
SIGNAL \f[12]~input_o\ : std_logic;
SIGNAL \f[13]~input_o\ : std_logic;
SIGNAL \f[14]~input_o\ : std_logic;
SIGNAL \f[15]~input_o\ : std_logic;
SIGNAL \f[16]~input_o\ : std_logic;
SIGNAL \f[17]~input_o\ : std_logic;
SIGNAL \f[18]~input_o\ : std_logic;
SIGNAL \f[19]~input_o\ : std_logic;
SIGNAL \f[20]~input_o\ : std_logic;
SIGNAL \f[21]~input_o\ : std_logic;
SIGNAL \f[22]~input_o\ : std_logic;
SIGNAL \f[23]~input_o\ : std_logic;
SIGNAL \sin_reg[0]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_next[1]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[1]~1_combout\ : std_logic;
SIGNAL \cos_next[2]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[2]~2_combout\ : std_logic;
SIGNAL \sin_reg[2]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \sin_reg[2]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_next[3]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[3]~3_combout\ : std_logic;
SIGNAL \sin_reg[3]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \sin_reg[3]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_next[4]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[4]~4_combout\ : std_logic;
SIGNAL \sin_reg[4]~_Duplicate_1_q\ : std_logic;
SIGNAL \sin_reg[5]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_next[6]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[6]~6_combout\ : std_logic;
SIGNAL \sin_reg[6]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \sin_reg[6]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_next[9]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[9]~9_combout\ : std_logic;
SIGNAL \cos_next[11]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[11]~11_combout\ : std_logic;
SIGNAL \sin_reg[11]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_next[13]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[13]~13_combout\ : std_logic;
SIGNAL \sin_reg[13]~_Duplicate_1_q\ : std_logic;
SIGNAL \sin_reg[14]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_next[15]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[15]~15_combout\ : std_logic;
SIGNAL \cos_next[16]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[16]~16_combout\ : std_logic;
SIGNAL \cos_reg[16]~feeder_combout\ : std_logic;
SIGNAL \sin_reg[16]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \sin_reg[16]~_Duplicate_1_q\ : std_logic;
SIGNAL \sin_reg[17]~_Duplicate_1_q\ : std_logic;
SIGNAL \sin_reg[18]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \sin_reg[18]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_next[19]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[19]~19_combout\ : std_logic;
SIGNAL \cos_next[20]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[20]~20_combout\ : std_logic;
SIGNAL \sin_reg[20]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \sin_reg[20]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_next[21]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[21]~21_combout\ : std_logic;
SIGNAL \sin_reg[21]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \sin_reg[21]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \sin_reg[23]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \sin_reg[23]~_Duplicate_1_q\ : std_logic;
SIGNAL \f_times_cos[23]~feeder_combout\ : std_logic;
SIGNAL \sin_reg[22]~_Duplicate_1_q\ : std_logic;
SIGNAL \sin_reg[19]~_Duplicate_1_q\ : std_logic;
SIGNAL \sin_reg[15]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \sin_reg[15]~_Duplicate_1_q\ : std_logic;
SIGNAL \sin_reg[12]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \sin_reg[12]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \sin_reg[10]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \sin_reg[9]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \sin_reg[9]~_Duplicate_1_q\ : std_logic;
SIGNAL \sin_reg[8]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \sin_reg[8]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \sin_reg[7]~_Duplicate_1_q\ : std_logic;
SIGNAL \sin_reg[1]~_Duplicate_1_q\ : std_logic;
SIGNAL \Add1~2\ : std_logic;
SIGNAL \Add1~3\ : std_logic;
SIGNAL \Add1~6\ : std_logic;
SIGNAL \Add1~7\ : std_logic;
SIGNAL \Add1~10\ : std_logic;
SIGNAL \Add1~11\ : std_logic;
SIGNAL \Add1~14\ : std_logic;
SIGNAL \Add1~15\ : std_logic;
SIGNAL \Add1~18\ : std_logic;
SIGNAL \Add1~19\ : std_logic;
SIGNAL \Add1~22\ : std_logic;
SIGNAL \Add1~23\ : std_logic;
SIGNAL \Add1~26\ : std_logic;
SIGNAL \Add1~27\ : std_logic;
SIGNAL \Add1~30\ : std_logic;
SIGNAL \Add1~31\ : std_logic;
SIGNAL \Add1~34\ : std_logic;
SIGNAL \Add1~35\ : std_logic;
SIGNAL \Add1~38\ : std_logic;
SIGNAL \Add1~39\ : std_logic;
SIGNAL \Add1~42\ : std_logic;
SIGNAL \Add1~43\ : std_logic;
SIGNAL \Add1~46\ : std_logic;
SIGNAL \Add1~47\ : std_logic;
SIGNAL \Add1~50\ : std_logic;
SIGNAL \Add1~51\ : std_logic;
SIGNAL \Add1~54\ : std_logic;
SIGNAL \Add1~55\ : std_logic;
SIGNAL \Add1~58\ : std_logic;
SIGNAL \Add1~59\ : std_logic;
SIGNAL \Add1~62\ : std_logic;
SIGNAL \Add1~63\ : std_logic;
SIGNAL \Add1~66\ : std_logic;
SIGNAL \Add1~67\ : std_logic;
SIGNAL \Add1~70\ : std_logic;
SIGNAL \Add1~71\ : std_logic;
SIGNAL \Add1~74\ : std_logic;
SIGNAL \Add1~75\ : std_logic;
SIGNAL \Add1~78\ : std_logic;
SIGNAL \Add1~79\ : std_logic;
SIGNAL \Add1~82\ : std_logic;
SIGNAL \Add1~83\ : std_logic;
SIGNAL \Add1~86\ : std_logic;
SIGNAL \Add1~87\ : std_logic;
SIGNAL \Add1~90\ : std_logic;
SIGNAL \Add1~91\ : std_logic;
SIGNAL \Add1~93_sumout\ : std_logic;
SIGNAL \f_times_sin[23]~feeder_combout\ : std_logic;
SIGNAL \cos_next[23]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_next[22]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[22]~22_combout\ : std_logic;
SIGNAL \cos_next[18]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[18]~18_combout\ : std_logic;
SIGNAL \cos_next[17]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[17]~17_combout\ : std_logic;
SIGNAL \cos_next[14]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[14]~14_combout\ : std_logic;
SIGNAL \cos_next[12]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[12]~12_combout\ : std_logic;
SIGNAL \cos_next[10]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[10]~10_combout\ : std_logic;
SIGNAL \cos_next[8]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[8]~8_combout\ : std_logic;
SIGNAL \cos_next[7]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[7]~7_combout\ : std_logic;
SIGNAL \cos_next[5]~_Duplicate_1feeder_combout\ : std_logic;
SIGNAL \cos_next[5]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[5]~5_combout\ : std_logic;
SIGNAL \Add0~2\ : std_logic;
SIGNAL \Add0~6\ : std_logic;
SIGNAL \Add0~10\ : std_logic;
SIGNAL \Add0~14\ : std_logic;
SIGNAL \Add0~18\ : std_logic;
SIGNAL \Add0~22\ : std_logic;
SIGNAL \Add0~26\ : std_logic;
SIGNAL \Add0~30\ : std_logic;
SIGNAL \Add0~34\ : std_logic;
SIGNAL \Add0~38\ : std_logic;
SIGNAL \Add0~42\ : std_logic;
SIGNAL \Add0~46\ : std_logic;
SIGNAL \Add0~50\ : std_logic;
SIGNAL \Add0~54\ : std_logic;
SIGNAL \Add0~58\ : std_logic;
SIGNAL \Add0~62\ : std_logic;
SIGNAL \Add0~66\ : std_logic;
SIGNAL \Add0~70\ : std_logic;
SIGNAL \Add0~74\ : std_logic;
SIGNAL \Add0~78\ : std_logic;
SIGNAL \Add0~82\ : std_logic;
SIGNAL \Add0~86\ : std_logic;
SIGNAL \Add0~90\ : std_logic;
SIGNAL \Add0~93_sumout\ : std_logic;
SIGNAL \Add1~89_sumout\ : std_logic;
SIGNAL \f_times_sin[22]~feeder_combout\ : std_logic;
SIGNAL \Add0~89_sumout\ : std_logic;
SIGNAL \Add1~85_sumout\ : std_logic;
SIGNAL \f_times_sin[21]~feeder_combout\ : std_logic;
SIGNAL \Add0~85_sumout\ : std_logic;
SIGNAL \f_times_cos[20]~feeder_combout\ : std_logic;
SIGNAL \Add1~81_sumout\ : std_logic;
SIGNAL \f_times_sin[20]~feeder_combout\ : std_logic;
SIGNAL \Add0~81_sumout\ : std_logic;
SIGNAL \Add1~77_sumout\ : std_logic;
SIGNAL \f_times_sin[19]~feeder_combout\ : std_logic;
SIGNAL \Add0~77_sumout\ : std_logic;
SIGNAL \f_times_cos[18]~feeder_combout\ : std_logic;
SIGNAL \Add1~73_sumout\ : std_logic;
SIGNAL \f_times_sin[18]~feeder_combout\ : std_logic;
SIGNAL \Add0~73_sumout\ : std_logic;
SIGNAL \Add1~69_sumout\ : std_logic;
SIGNAL \f_times_sin[17]~feeder_combout\ : std_logic;
SIGNAL \Add0~69_sumout\ : std_logic;
SIGNAL \f_times_cos[16]~feeder_combout\ : std_logic;
SIGNAL \Add1~65_sumout\ : std_logic;
SIGNAL \Add0~65_sumout\ : std_logic;
SIGNAL \f_times_cos[15]~feeder_combout\ : std_logic;
SIGNAL \Add1~61_sumout\ : std_logic;
SIGNAL \Add0~61_sumout\ : std_logic;
SIGNAL \f_times_cos[14]~feeder_combout\ : std_logic;
SIGNAL \Add1~57_sumout\ : std_logic;
SIGNAL \f_times_sin[14]~feeder_combout\ : std_logic;
SIGNAL \Add0~57_sumout\ : std_logic;
SIGNAL \Add1~53_sumout\ : std_logic;
SIGNAL \f_times_sin[13]~feeder_combout\ : std_logic;
SIGNAL \Add0~53_sumout\ : std_logic;
SIGNAL \f_times_cos[12]~feeder_combout\ : std_logic;
SIGNAL \Add1~49_sumout\ : std_logic;
SIGNAL \Add0~49_sumout\ : std_logic;
SIGNAL \f_times_cos[11]~feeder_combout\ : std_logic;
SIGNAL \Add1~45_sumout\ : std_logic;
SIGNAL \f_times_sin[11]~feeder_combout\ : std_logic;
SIGNAL \Add0~45_sumout\ : std_logic;
SIGNAL \f_times_cos[10]~feeder_combout\ : std_logic;
SIGNAL \Add1~41_sumout\ : std_logic;
SIGNAL \Add0~41_sumout\ : std_logic;
SIGNAL \Add1~37_sumout\ : std_logic;
SIGNAL \f_times_sin[9]~feeder_combout\ : std_logic;
SIGNAL \Add0~37_sumout\ : std_logic;
SIGNAL \Add1~33_sumout\ : std_logic;
SIGNAL \Add0~33_sumout\ : std_logic;
SIGNAL \Add1~29_sumout\ : std_logic;
SIGNAL \Add0~29_sumout\ : std_logic;
SIGNAL \f_times_cos[6]~feeder_combout\ : std_logic;
SIGNAL \Add1~25_sumout\ : std_logic;
SIGNAL \Add0~25_sumout\ : std_logic;
SIGNAL \f_times_cos[5]~feeder_combout\ : std_logic;
SIGNAL \Add1~21_sumout\ : std_logic;
SIGNAL \Add0~21_sumout\ : std_logic;
SIGNAL \Add1~17_sumout\ : std_logic;
SIGNAL \Add0~17_sumout\ : std_logic;
SIGNAL \f_times_cos[3]~feeder_combout\ : std_logic;
SIGNAL \Add1~13_sumout\ : std_logic;
SIGNAL \Add0~13_sumout\ : std_logic;
SIGNAL \Add1~9_sumout\ : std_logic;
SIGNAL \Add0~9_sumout\ : std_logic;
SIGNAL \f_times_cos[1]~feeder_combout\ : std_logic;
SIGNAL \Add1~5_sumout\ : std_logic;
SIGNAL \f_times_sin[1]~feeder_combout\ : std_logic;
SIGNAL \Add0~5_sumout\ : std_logic;
SIGNAL \Add1~1_sumout\ : std_logic;
SIGNAL \Add0~1_sumout\ : std_logic;
SIGNAL \cos_next[0]~_Duplicate_1_q\ : std_logic;
SIGNAL \cos_reg[0]~0_combout\ : std_logic;
SIGNAL \sin_reg[1]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \sin_reg[3]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \sin_reg[5]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \sin_reg[8]~_Duplicate_1_q\ : std_logic;
SIGNAL \sin_reg[10]~_Duplicate_1_q\ : std_logic;
SIGNAL \sin_reg[12]~_Duplicate_1_q\ : std_logic;
SIGNAL \sin_reg[13]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \sin_reg[15]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \sin_reg[20]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \sin_reg[21]~_Duplicate_1_q\ : std_logic;
SIGNAL mult1 : std_logic_vector(47 DOWNTO 0);
SIGNAL mult2 : std_logic_vector(47 DOWNTO 0);
SIGNAL cos_reg : std_logic_vector(23 DOWNTO 0);
SIGNAL sin_next : std_logic_vector(23 DOWNTO 0);
SIGNAL f_times_sin : std_logic_vector(23 DOWNTO 0);
SIGNAL f_times_cos : std_logic_vector(23 DOWNTO 0);
SIGNAL \ALT_INV_Add0~21_sumout\ : std_logic;
SIGNAL ALT_INV_mult1 : std_logic_vector(47 DOWNTO 25);
SIGNAL ALT_INV_mult2 : std_logic_vector(47 DOWNTO 25);
SIGNAL ALT_INV_cos_reg : std_logic_vector(23 DOWNTO 0);
SIGNAL \ALT_INV_sin_reg[5]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[7]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[9]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[2]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[6]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[11]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[1]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[13]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[14]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[15]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[16]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[17]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[0]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[18]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[19]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[3]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[4]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[21]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[22]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[13]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[3]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[5]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[20]~_Duplicate_1_q\ : std_logic;
SIGNAL ALT_INV_sin_next : std_logic_vector(23 DOWNTO 2);
SIGNAL \ALT_INV_cos_next[4]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[6]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[14]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[9]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[17]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[19]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[23]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[22]~_Duplicate_1_q\ : std_logic;
SIGNAL ALT_INV_f_times_sin : std_logic_vector(23 DOWNTO 0);
SIGNAL \ALT_INV_cos_next[18]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[2]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[7]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[8]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[16]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[10]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[20]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[15]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[1]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[11]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[0]~_Duplicate_1_q\ : std_logic;
SIGNAL \ALT_INV_cos_next[12]~_Duplicate_1_q\ : std_logic;
SIGNAL ALT_INV_f_times_cos : std_logic_vector(23 DOWNTO 0);
SIGNAL \ALT_INV_RESET~input_o\ : std_logic;
SIGNAL \ALT_INV_cos_reg[16]~16_combout\ : std_logic;
SIGNAL \ALT_INV_sin_reg[12]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[21]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[8]~_Duplicate_1DUPLICATE_q\ : std_logic;
SIGNAL \ALT_INV_sin_reg[10]~_Duplicate_1DUPLICATE_q\ : std_logic;

BEGIN

ww_CLK <= CLK;
ww_RESET <= RESET;
ww_f <= IEEE.STD_LOGIC_1164.STD_LOGIC_VECTOR(f);
cosine <= IEEE.NUMERIC_STD.SIGNED(ww_cosine);
sine <= IEEE.NUMERIC_STD.SIGNED(ww_sine);
ww_devoe <= devoe;
ww_devclrn <= devclrn;
ww_devpor <= devpor;

\Mult0~8_ACLR_bus\ <= (gnd & \RESET~input_o\);

\Mult0~8_CLK_bus\ <= (gnd & \CLK~inputCLKENA0_outclk\ & \CLK~inputCLKENA0_outclk\);

\Mult0~8_ENA_bus\ <= (vcc & vcc & NOT \RESET~input_o\);

\Mult0~8_AX_bus\ <= (\f[23]~input_o\ & \f[23]~input_o\ & \f[23]~input_o\ & \f[23]~input_o\ & \f[22]~input_o\ & \f[21]~input_o\ & \f[20]~input_o\ & \f[19]~input_o\ & \f[18]~input_o\ & \f[17]~input_o\ & \f[16]~input_o\ & \f[15]~input_o\ & \f[14]~input_o\ & 
\f[13]~input_o\ & \f[12]~input_o\ & \f[11]~input_o\ & \f[10]~input_o\ & \f[9]~input_o\ & \f[8]~input_o\ & \f[7]~input_o\ & \f[6]~input_o\ & \f[5]~input_o\ & \f[4]~input_o\ & \f[3]~input_o\ & \f[2]~input_o\ & \f[1]~input_o\ & \f[0]~input_o\);

\Mult0~8_AY_bus\ <= (sin_next(23) & sin_next(23) & sin_next(23) & sin_next(23) & sin_next(22) & sin_next(21) & sin_next(20) & sin_next(19) & sin_next(18) & sin_next(17) & sin_next(16) & sin_next(15) & sin_next(14) & sin_next(13) & 
sin_next(12) & sin_next(11) & sin_next(10) & sin_next(9) & sin_next(8) & sin_next(7) & sin_next(6) & sin_next(5) & sin_next(4) & sin_next(3) & sin_next(2) & sin_next(1) & sin_next(0));

\Mult0~8_resulta\ <= \Mult0~8_RESULTA_bus\(0);
\Mult0~9\ <= \Mult0~8_RESULTA_bus\(1);
\Mult0~10\ <= \Mult0~8_RESULTA_bus\(2);
\Mult0~11\ <= \Mult0~8_RESULTA_bus\(3);
\Mult0~12\ <= \Mult0~8_RESULTA_bus\(4);
\Mult0~13\ <= \Mult0~8_RESULTA_bus\(5);
\Mult0~14\ <= \Mult0~8_RESULTA_bus\(6);
\Mult0~15\ <= \Mult0~8_RESULTA_bus\(7);
\Mult0~16\ <= \Mult0~8_RESULTA_bus\(8);
\Mult0~17\ <= \Mult0~8_RESULTA_bus\(9);
\Mult0~18\ <= \Mult0~8_RESULTA_bus\(10);
\Mult0~19\ <= \Mult0~8_RESULTA_bus\(11);
\Mult0~20\ <= \Mult0~8_RESULTA_bus\(12);
\Mult0~21\ <= \Mult0~8_RESULTA_bus\(13);
\Mult0~22\ <= \Mult0~8_RESULTA_bus\(14);
\Mult0~23\ <= \Mult0~8_RESULTA_bus\(15);
\Mult0~24\ <= \Mult0~8_RESULTA_bus\(16);
\Mult0~25\ <= \Mult0~8_RESULTA_bus\(17);
\Mult0~26\ <= \Mult0~8_RESULTA_bus\(18);
\Mult0~27\ <= \Mult0~8_RESULTA_bus\(19);
\Mult0~28\ <= \Mult0~8_RESULTA_bus\(20);
\Mult0~29\ <= \Mult0~8_RESULTA_bus\(21);
\Mult0~30\ <= \Mult0~8_RESULTA_bus\(22);
\Mult0~31\ <= \Mult0~8_RESULTA_bus\(23);
mult1(24) <= \Mult0~8_RESULTA_bus\(24);
mult1(25) <= \Mult0~8_RESULTA_bus\(25);
mult1(26) <= \Mult0~8_RESULTA_bus\(26);
mult1(27) <= \Mult0~8_RESULTA_bus\(27);
mult1(28) <= \Mult0~8_RESULTA_bus\(28);
mult1(29) <= \Mult0~8_RESULTA_bus\(29);
mult1(30) <= \Mult0~8_RESULTA_bus\(30);
mult1(31) <= \Mult0~8_RESULTA_bus\(31);
mult1(32) <= \Mult0~8_RESULTA_bus\(32);
mult1(33) <= \Mult0~8_RESULTA_bus\(33);
mult1(34) <= \Mult0~8_RESULTA_bus\(34);
mult1(35) <= \Mult0~8_RESULTA_bus\(35);
mult1(36) <= \Mult0~8_RESULTA_bus\(36);
mult1(37) <= \Mult0~8_RESULTA_bus\(37);
mult1(38) <= \Mult0~8_RESULTA_bus\(38);
mult1(39) <= \Mult0~8_RESULTA_bus\(39);
mult1(40) <= \Mult0~8_RESULTA_bus\(40);
mult1(41) <= \Mult0~8_RESULTA_bus\(41);
mult1(42) <= \Mult0~8_RESULTA_bus\(42);
mult1(43) <= \Mult0~8_RESULTA_bus\(43);
mult1(44) <= \Mult0~8_RESULTA_bus\(44);
mult1(45) <= \Mult0~8_RESULTA_bus\(45);
mult1(46) <= \Mult0~8_RESULTA_bus\(46);
mult1(47) <= \Mult0~8_RESULTA_bus\(47);
\Mult0~56\ <= \Mult0~8_RESULTA_bus\(48);
\Mult0~57\ <= \Mult0~8_RESULTA_bus\(49);
\Mult0~58\ <= \Mult0~8_RESULTA_bus\(50);
\Mult0~59\ <= \Mult0~8_RESULTA_bus\(51);
\Mult0~60\ <= \Mult0~8_RESULTA_bus\(52);
\Mult0~61\ <= \Mult0~8_RESULTA_bus\(53);
\Mult0~62\ <= \Mult0~8_RESULTA_bus\(54);
\Mult0~63\ <= \Mult0~8_RESULTA_bus\(55);
\Mult0~64\ <= \Mult0~8_RESULTA_bus\(56);
\Mult0~65\ <= \Mult0~8_RESULTA_bus\(57);
\Mult0~66\ <= \Mult0~8_RESULTA_bus\(58);
\Mult0~67\ <= \Mult0~8_RESULTA_bus\(59);
\Mult0~68\ <= \Mult0~8_RESULTA_bus\(60);
\Mult0~69\ <= \Mult0~8_RESULTA_bus\(61);
\Mult0~70\ <= \Mult0~8_RESULTA_bus\(62);
\Mult0~71\ <= \Mult0~8_RESULTA_bus\(63);

\Mult3~8_ACLR_bus\ <= (gnd & gnd);

\Mult3~8_CLK_bus\ <= (gnd & gnd & \CLK~inputCLKENA0_outclk\);

\Mult3~8_ENA_bus\ <= (vcc & vcc & NOT \RESET~input_o\);

\Mult3~8_AX_bus\ <= (\f[23]~input_o\ & \f[23]~input_o\ & \f[23]~input_o\ & \f[23]~input_o\ & \f[22]~input_o\ & \f[21]~input_o\ & \f[20]~input_o\ & \f[19]~input_o\ & \f[18]~input_o\ & \f[17]~input_o\ & \f[16]~input_o\ & \f[15]~input_o\ & \f[14]~input_o\ & 
\f[13]~input_o\ & \f[12]~input_o\ & \f[11]~input_o\ & \f[10]~input_o\ & \f[9]~input_o\ & \f[8]~input_o\ & \f[7]~input_o\ & \f[6]~input_o\ & \f[5]~input_o\ & \f[4]~input_o\ & \f[3]~input_o\ & \f[2]~input_o\ & \f[1]~input_o\ & \f[0]~input_o\);

\Mult3~8_AY_bus\ <= (\Add0~93_sumout\ & \Add0~93_sumout\ & \Add0~93_sumout\ & \Add0~93_sumout\ & \Add0~89_sumout\ & \Add0~85_sumout\ & \Add0~81_sumout\ & \Add0~77_sumout\ & \Add0~73_sumout\ & \Add0~69_sumout\ & \Add0~65_sumout\ & \Add0~61_sumout\ & 
\Add0~57_sumout\ & \Add0~53_sumout\ & \Add0~49_sumout\ & \Add0~45_sumout\ & \Add0~41_sumout\ & \Add0~37_sumout\ & \Add0~33_sumout\ & \Add0~29_sumout\ & \Add0~25_sumout\ & \Add0~21_sumout\ & \Add0~17_sumout\ & \Add0~13_sumout\ & \Add0~9_sumout\ & 
\Add0~5_sumout\ & \Add0~1_sumout\);

\Mult3~8_resulta\ <= \Mult3~8_RESULTA_bus\(0);
\Mult3~9\ <= \Mult3~8_RESULTA_bus\(1);
\Mult3~10\ <= \Mult3~8_RESULTA_bus\(2);
\Mult3~11\ <= \Mult3~8_RESULTA_bus\(3);
\Mult3~12\ <= \Mult3~8_RESULTA_bus\(4);
\Mult3~13\ <= \Mult3~8_RESULTA_bus\(5);
\Mult3~14\ <= \Mult3~8_RESULTA_bus\(6);
\Mult3~15\ <= \Mult3~8_RESULTA_bus\(7);
\Mult3~16\ <= \Mult3~8_RESULTA_bus\(8);
\Mult3~17\ <= \Mult3~8_RESULTA_bus\(9);
\Mult3~18\ <= \Mult3~8_RESULTA_bus\(10);
\Mult3~19\ <= \Mult3~8_RESULTA_bus\(11);
\Mult3~20\ <= \Mult3~8_RESULTA_bus\(12);
\Mult3~21\ <= \Mult3~8_RESULTA_bus\(13);
\Mult3~22\ <= \Mult3~8_RESULTA_bus\(14);
\Mult3~23\ <= \Mult3~8_RESULTA_bus\(15);
\Mult3~24\ <= \Mult3~8_RESULTA_bus\(16);
\Mult3~25\ <= \Mult3~8_RESULTA_bus\(17);
\Mult3~26\ <= \Mult3~8_RESULTA_bus\(18);
\Mult3~27\ <= \Mult3~8_RESULTA_bus\(19);
\Mult3~28\ <= \Mult3~8_RESULTA_bus\(20);
\Mult3~29\ <= \Mult3~8_RESULTA_bus\(21);
\Mult3~30\ <= \Mult3~8_RESULTA_bus\(22);
\Mult3~31\ <= \Mult3~8_RESULTA_bus\(23);
mult2(24) <= \Mult3~8_RESULTA_bus\(24);
mult2(25) <= \Mult3~8_RESULTA_bus\(25);
mult2(26) <= \Mult3~8_RESULTA_bus\(26);
mult2(27) <= \Mult3~8_RESULTA_bus\(27);
mult2(28) <= \Mult3~8_RESULTA_bus\(28);
mult2(29) <= \Mult3~8_RESULTA_bus\(29);
mult2(30) <= \Mult3~8_RESULTA_bus\(30);
mult2(31) <= \Mult3~8_RESULTA_bus\(31);
mult2(32) <= \Mult3~8_RESULTA_bus\(32);
mult2(33) <= \Mult3~8_RESULTA_bus\(33);
mult2(34) <= \Mult3~8_RESULTA_bus\(34);
mult2(35) <= \Mult3~8_RESULTA_bus\(35);
mult2(36) <= \Mult3~8_RESULTA_bus\(36);
mult2(37) <= \Mult3~8_RESULTA_bus\(37);
mult2(38) <= \Mult3~8_RESULTA_bus\(38);
mult2(39) <= \Mult3~8_RESULTA_bus\(39);
mult2(40) <= \Mult3~8_RESULTA_bus\(40);
mult2(41) <= \Mult3~8_RESULTA_bus\(41);
mult2(42) <= \Mult3~8_RESULTA_bus\(42);
mult2(43) <= \Mult3~8_RESULTA_bus\(43);
mult2(44) <= \Mult3~8_RESULTA_bus\(44);
mult2(45) <= \Mult3~8_RESULTA_bus\(45);
mult2(46) <= \Mult3~8_RESULTA_bus\(46);
mult2(47) <= \Mult3~8_RESULTA_bus\(47);
\Mult3~56\ <= \Mult3~8_RESULTA_bus\(48);
\Mult3~57\ <= \Mult3~8_RESULTA_bus\(49);
\Mult3~58\ <= \Mult3~8_RESULTA_bus\(50);
\Mult3~59\ <= \Mult3~8_RESULTA_bus\(51);
\Mult3~60\ <= \Mult3~8_RESULTA_bus\(52);
\Mult3~61\ <= \Mult3~8_RESULTA_bus\(53);
\Mult3~62\ <= \Mult3~8_RESULTA_bus\(54);
\Mult3~63\ <= \Mult3~8_RESULTA_bus\(55);
\Mult3~64\ <= \Mult3~8_RESULTA_bus\(56);
\Mult3~65\ <= \Mult3~8_RESULTA_bus\(57);
\Mult3~66\ <= \Mult3~8_RESULTA_bus\(58);
\Mult3~67\ <= \Mult3~8_RESULTA_bus\(59);
\Mult3~68\ <= \Mult3~8_RESULTA_bus\(60);
\Mult3~69\ <= \Mult3~8_RESULTA_bus\(61);
\Mult3~70\ <= \Mult3~8_RESULTA_bus\(62);
\Mult3~71\ <= \Mult3~8_RESULTA_bus\(63);
\ALT_INV_Add0~21_sumout\ <= NOT \Add0~21_sumout\;
ALT_INV_mult1(25) <= NOT mult1(25);
ALT_INV_mult1(33) <= NOT mult1(33);
ALT_INV_mult1(38) <= NOT mult1(38);
ALT_INV_mult1(35) <= NOT mult1(35);
ALT_INV_mult1(42) <= NOT mult1(42);
ALT_INV_mult1(37) <= NOT mult1(37);
ALT_INV_mult1(41) <= NOT mult1(41);
ALT_INV_mult1(43) <= NOT mult1(43);
ALT_INV_mult1(44) <= NOT mult1(44);
ALT_INV_mult1(45) <= NOT mult1(45);
ALT_INV_mult2(29) <= NOT mult2(29);
ALT_INV_mult2(39) <= NOT mult2(39);
ALT_INV_mult1(46) <= NOT mult1(46);
ALT_INV_mult2(34) <= NOT mult2(34);
ALT_INV_mult2(25) <= NOT mult2(25);
ALT_INV_mult2(30) <= NOT mult2(30);
ALT_INV_mult2(38) <= NOT mult2(38);
ALT_INV_mult2(27) <= NOT mult2(27);
ALT_INV_mult2(35) <= NOT mult2(35);
ALT_INV_mult2(36) <= NOT mult2(36);
ALT_INV_mult2(40) <= NOT mult2(40);
ALT_INV_mult2(42) <= NOT mult2(42);
ALT_INV_mult2(44) <= NOT mult2(44);
ALT_INV_mult1(47) <= NOT mult1(47);
ALT_INV_cos_reg(14) <= NOT cos_reg(14);
ALT_INV_cos_reg(16) <= NOT cos_reg(16);
ALT_INV_cos_reg(13) <= NOT cos_reg(13);
\ALT_INV_sin_reg[5]~_Duplicate_1_q\ <= NOT \sin_reg[5]~_Duplicate_1_q\;
ALT_INV_cos_reg(3) <= NOT cos_reg(3);
ALT_INV_mult2(47) <= NOT mult2(47);
ALT_INV_cos_reg(21) <= NOT cos_reg(21);
ALT_INV_cos_reg(0) <= NOT cos_reg(0);
ALT_INV_cos_reg(15) <= NOT cos_reg(15);
\ALT_INV_sin_reg[7]~_Duplicate_1_q\ <= NOT \sin_reg[7]~_Duplicate_1_q\;
\ALT_INV_sin_reg[9]~_Duplicate_1_q\ <= NOT \sin_reg[9]~_Duplicate_1_q\;
ALT_INV_cos_reg(17) <= NOT cos_reg(17);
ALT_INV_cos_reg(7) <= NOT cos_reg(7);
ALT_INV_cos_reg(11) <= NOT cos_reg(11);
\ALT_INV_sin_reg[2]~_Duplicate_1_q\ <= NOT \sin_reg[2]~_Duplicate_1_q\;
ALT_INV_cos_reg(5) <= NOT cos_reg(5);
\ALT_INV_sin_reg[6]~_Duplicate_1_q\ <= NOT \sin_reg[6]~_Duplicate_1_q\;
\ALT_INV_sin_reg[11]~_Duplicate_1_q\ <= NOT \sin_reg[11]~_Duplicate_1_q\;
ALT_INV_cos_reg(20) <= NOT cos_reg(20);
\ALT_INV_sin_reg[1]~_Duplicate_1_q\ <= NOT \sin_reg[1]~_Duplicate_1_q\;
ALT_INV_cos_reg(4) <= NOT cos_reg(4);
ALT_INV_cos_reg(18) <= NOT cos_reg(18);
\ALT_INV_sin_reg[13]~_Duplicate_1_q\ <= NOT \sin_reg[13]~_Duplicate_1_q\;
\ALT_INV_sin_reg[14]~_Duplicate_1_q\ <= NOT \sin_reg[14]~_Duplicate_1_q\;
\ALT_INV_sin_reg[15]~_Duplicate_1_q\ <= NOT \sin_reg[15]~_Duplicate_1_q\;
\ALT_INV_sin_reg[16]~_Duplicate_1_q\ <= NOT \sin_reg[16]~_Duplicate_1_q\;
\ALT_INV_sin_reg[17]~_Duplicate_1_q\ <= NOT \sin_reg[17]~_Duplicate_1_q\;
ALT_INV_cos_reg(23) <= NOT cos_reg(23);
\ALT_INV_sin_reg[0]~_Duplicate_1_q\ <= NOT \sin_reg[0]~_Duplicate_1_q\;
\ALT_INV_sin_reg[18]~_Duplicate_1_q\ <= NOT \sin_reg[18]~_Duplicate_1_q\;
\ALT_INV_sin_reg[19]~_Duplicate_1_q\ <= NOT \sin_reg[19]~_Duplicate_1_q\;
ALT_INV_cos_reg(1) <= NOT cos_reg(1);
ALT_INV_cos_reg(2) <= NOT cos_reg(2);
ALT_INV_cos_reg(6) <= NOT cos_reg(6);
ALT_INV_cos_reg(9) <= NOT cos_reg(9);
ALT_INV_cos_reg(10) <= NOT cos_reg(10);
ALT_INV_cos_reg(22) <= NOT cos_reg(22);
\ALT_INV_sin_reg[3]~_Duplicate_1_q\ <= NOT \sin_reg[3]~_Duplicate_1_q\;
\ALT_INV_sin_reg[4]~_Duplicate_1_q\ <= NOT \sin_reg[4]~_Duplicate_1_q\;
ALT_INV_cos_reg(19) <= NOT cos_reg(19);
ALT_INV_cos_reg(12) <= NOT cos_reg(12);
ALT_INV_cos_reg(8) <= NOT cos_reg(8);
\ALT_INV_cos_next[21]~_Duplicate_1_q\ <= NOT \cos_next[21]~_Duplicate_1_q\;
\ALT_INV_cos_next[22]~_Duplicate_1_q\ <= NOT \cos_next[22]~_Duplicate_1_q\;
\ALT_INV_cos_next[13]~_Duplicate_1_q\ <= NOT \cos_next[13]~_Duplicate_1_q\;
\ALT_INV_cos_next[3]~_Duplicate_1_q\ <= NOT \cos_next[3]~_Duplicate_1_q\;
\ALT_INV_cos_next[5]~_Duplicate_1_q\ <= NOT \cos_next[5]~_Duplicate_1_q\;
\ALT_INV_sin_reg[20]~_Duplicate_1_q\ <= NOT \sin_reg[20]~_Duplicate_1_q\;
ALT_INV_sin_next(8) <= NOT sin_next(8);
\ALT_INV_cos_next[4]~_Duplicate_1_q\ <= NOT \cos_next[4]~_Duplicate_1_q\;
\ALT_INV_cos_next[6]~_Duplicate_1_q\ <= NOT \cos_next[6]~_Duplicate_1_q\;
\ALT_INV_cos_next[14]~_Duplicate_1_q\ <= NOT \cos_next[14]~_Duplicate_1_q\;
ALT_INV_sin_next(15) <= NOT sin_next(15);
ALT_INV_sin_next(20) <= NOT sin_next(20);
\ALT_INV_cos_next[9]~_Duplicate_1_q\ <= NOT \cos_next[9]~_Duplicate_1_q\;
\ALT_INV_cos_next[17]~_Duplicate_1_q\ <= NOT \cos_next[17]~_Duplicate_1_q\;
\ALT_INV_cos_next[19]~_Duplicate_1_q\ <= NOT \cos_next[19]~_Duplicate_1_q\;
ALT_INV_sin_next(18) <= NOT sin_next(18);
\ALT_INV_sin_reg[23]~_Duplicate_1_q\ <= NOT \sin_reg[23]~_Duplicate_1_q\;
ALT_INV_sin_next(16) <= NOT sin_next(16);
\ALT_INV_sin_reg[22]~_Duplicate_1_q\ <= NOT \sin_reg[22]~_Duplicate_1_q\;
ALT_INV_sin_next(21) <= NOT sin_next(21);
ALT_INV_sin_next(23) <= NOT sin_next(23);
ALT_INV_f_times_sin(0) <= NOT f_times_sin(0);
\ALT_INV_cos_next[18]~_Duplicate_1_q\ <= NOT \cos_next[18]~_Duplicate_1_q\;
ALT_INV_f_times_sin(1) <= NOT f_times_sin(1);
\ALT_INV_cos_next[2]~_Duplicate_1_q\ <= NOT \cos_next[2]~_Duplicate_1_q\;
ALT_INV_f_times_sin(2) <= NOT f_times_sin(2);
ALT_INV_f_times_sin(3) <= NOT f_times_sin(3);
\ALT_INV_cos_next[7]~_Duplicate_1_q\ <= NOT \cos_next[7]~_Duplicate_1_q\;
ALT_INV_f_times_sin(4) <= NOT f_times_sin(4);
ALT_INV_f_times_sin(5) <= NOT f_times_sin(5);
ALT_INV_f_times_sin(6) <= NOT f_times_sin(6);
ALT_INV_f_times_sin(7) <= NOT f_times_sin(7);
ALT_INV_f_times_sin(8) <= NOT f_times_sin(8);
ALT_INV_f_times_sin(9) <= NOT f_times_sin(9);
ALT_INV_sin_next(2) <= NOT sin_next(2);
\ALT_INV_cos_next[8]~_Duplicate_1_q\ <= NOT \cos_next[8]~_Duplicate_1_q\;
ALT_INV_sin_next(6) <= NOT sin_next(6);
\ALT_INV_cos_next[16]~_Duplicate_1_q\ <= NOT \cos_next[16]~_Duplicate_1_q\;
\ALT_INV_cos_next[10]~_Duplicate_1_q\ <= NOT \cos_next[10]~_Duplicate_1_q\;
\ALT_INV_cos_next[20]~_Duplicate_1_q\ <= NOT \cos_next[20]~_Duplicate_1_q\;
\ALT_INV_cos_next[15]~_Duplicate_1_q\ <= NOT \cos_next[15]~_Duplicate_1_q\;
ALT_INV_sin_next(3) <= NOT sin_next(3);
ALT_INV_sin_next(9) <= NOT sin_next(9);
ALT_INV_sin_next(12) <= NOT sin_next(12);
\ALT_INV_cos_next[1]~_Duplicate_1_q\ <= NOT \cos_next[1]~_Duplicate_1_q\;
\ALT_INV_cos_next[11]~_Duplicate_1_q\ <= NOT \cos_next[11]~_Duplicate_1_q\;
\ALT_INV_cos_next[0]~_Duplicate_1_q\ <= NOT \cos_next[0]~_Duplicate_1_q\;
\ALT_INV_cos_next[12]~_Duplicate_1_q\ <= NOT \cos_next[12]~_Duplicate_1_q\;
ALT_INV_f_times_sin(15) <= NOT f_times_sin(15);
ALT_INV_f_times_cos(20) <= NOT f_times_cos(20);
ALT_INV_f_times_cos(4) <= NOT f_times_cos(4);
\ALT_INV_RESET~input_o\ <= NOT \RESET~input_o\;
ALT_INV_f_times_sin(18) <= NOT f_times_sin(18);
ALT_INV_f_times_sin(23) <= NOT f_times_sin(23);
ALT_INV_f_times_sin(19) <= NOT f_times_sin(19);
ALT_INV_f_times_cos(5) <= NOT f_times_cos(5);
ALT_INV_f_times_cos(23) <= NOT f_times_cos(23);
ALT_INV_f_times_cos(19) <= NOT f_times_cos(19);
ALT_INV_f_times_cos(21) <= NOT f_times_cos(21);
ALT_INV_f_times_cos(15) <= NOT f_times_cos(15);
ALT_INV_f_times_cos(9) <= NOT f_times_cos(9);
ALT_INV_f_times_sin(14) <= NOT f_times_sin(14);
ALT_INV_f_times_cos(18) <= NOT f_times_cos(18);
ALT_INV_f_times_cos(17) <= NOT f_times_cos(17);
ALT_INV_f_times_cos(10) <= NOT f_times_cos(10);
ALT_INV_f_times_cos(22) <= NOT f_times_cos(22);
ALT_INV_f_times_cos(16) <= NOT f_times_cos(16);
ALT_INV_f_times_sin(13) <= NOT f_times_sin(13);
ALT_INV_f_times_cos(6) <= NOT f_times_cos(6);
ALT_INV_f_times_sin(20) <= NOT f_times_sin(20);
ALT_INV_f_times_cos(0) <= NOT f_times_cos(0);
ALT_INV_f_times_sin(21) <= NOT f_times_sin(21);
ALT_INV_f_times_cos(1) <= NOT f_times_cos(1);
ALT_INV_f_times_sin(17) <= NOT f_times_sin(17);
ALT_INV_f_times_cos(7) <= NOT f_times_cos(7);
ALT_INV_f_times_cos(14) <= NOT f_times_cos(14);
ALT_INV_f_times_sin(16) <= NOT f_times_sin(16);
ALT_INV_f_times_cos(2) <= NOT f_times_cos(2);
ALT_INV_f_times_sin(11) <= NOT f_times_sin(11);
ALT_INV_f_times_cos(8) <= NOT f_times_cos(8);
ALT_INV_f_times_sin(10) <= NOT f_times_sin(10);
ALT_INV_f_times_cos(12) <= NOT f_times_cos(12);
ALT_INV_f_times_cos(11) <= NOT f_times_cos(11);
ALT_INV_f_times_cos(3) <= NOT f_times_cos(3);
ALT_INV_f_times_cos(13) <= NOT f_times_cos(13);
\ALT_INV_cos_reg[16]~16_combout\ <= NOT \cos_reg[16]~16_combout\;
ALT_INV_f_times_sin(22) <= NOT f_times_sin(22);
ALT_INV_f_times_sin(12) <= NOT f_times_sin(12);
\ALT_INV_sin_reg[12]~_Duplicate_1DUPLICATE_q\ <= NOT \sin_reg[12]~_Duplicate_1DUPLICATE_q\;
\ALT_INV_sin_reg[21]~_Duplicate_1DUPLICATE_q\ <= NOT \sin_reg[21]~_Duplicate_1DUPLICATE_q\;
\ALT_INV_sin_reg[8]~_Duplicate_1DUPLICATE_q\ <= NOT \sin_reg[8]~_Duplicate_1DUPLICATE_q\;
\ALT_INV_sin_reg[10]~_Duplicate_1DUPLICATE_q\ <= NOT \sin_reg[10]~_Duplicate_1DUPLICATE_q\;

-- Location: IOOBUF_X14_Y0_N2
\cosine[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(0),
	devoe => ww_devoe,
	o => ww_cosine(0));

-- Location: IOOBUF_X52_Y0_N53
\cosine[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(1),
	devoe => ww_devoe,
	o => ww_cosine(1));

-- Location: IOOBUF_X14_Y0_N36
\cosine[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(2),
	devoe => ww_devoe,
	o => ww_cosine(2));

-- Location: IOOBUF_X20_Y0_N19
\cosine[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(3),
	devoe => ww_devoe,
	o => ww_cosine(3));

-- Location: IOOBUF_X32_Y0_N36
\cosine[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(4),
	devoe => ww_devoe,
	o => ww_cosine(4));

-- Location: IOOBUF_X10_Y0_N59
\cosine[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(5),
	devoe => ww_devoe,
	o => ww_cosine(5));

-- Location: IOOBUF_X12_Y0_N19
\cosine[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(6),
	devoe => ww_devoe,
	o => ww_cosine(6));

-- Location: IOOBUF_X12_Y0_N53
\cosine[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(7),
	devoe => ww_devoe,
	o => ww_cosine(7));

-- Location: IOOBUF_X12_Y0_N2
\cosine[8]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(8),
	devoe => ww_devoe,
	o => ww_cosine(8));

-- Location: IOOBUF_X6_Y0_N2
\cosine[9]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(9),
	devoe => ww_devoe,
	o => ww_cosine(9));

-- Location: IOOBUF_X28_Y0_N2
\cosine[10]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(10),
	devoe => ww_devoe,
	o => ww_cosine(10));

-- Location: IOOBUF_X32_Y0_N19
\cosine[11]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(11),
	devoe => ww_devoe,
	o => ww_cosine(11));

-- Location: IOOBUF_X32_Y0_N2
\cosine[12]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(12),
	devoe => ww_devoe,
	o => ww_cosine(12));

-- Location: IOOBUF_X12_Y0_N36
\cosine[13]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(13),
	devoe => ww_devoe,
	o => ww_cosine(13));

-- Location: IOOBUF_X14_Y0_N19
\cosine[14]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(14),
	devoe => ww_devoe,
	o => ww_cosine(14));

-- Location: IOOBUF_X32_Y0_N53
\cosine[15]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(15),
	devoe => ww_devoe,
	o => ww_cosine(15));

-- Location: IOOBUF_X30_Y0_N19
\cosine[16]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(16),
	devoe => ww_devoe,
	o => ww_cosine(16));

-- Location: IOOBUF_X28_Y0_N36
\cosine[17]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(17),
	devoe => ww_devoe,
	o => ww_cosine(17));

-- Location: IOOBUF_X26_Y0_N93
\cosine[18]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(18),
	devoe => ww_devoe,
	o => ww_cosine(18));

-- Location: IOOBUF_X30_Y0_N36
\cosine[19]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(19),
	devoe => ww_devoe,
	o => ww_cosine(19));

-- Location: IOOBUF_X30_Y0_N53
\cosine[20]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(20),
	devoe => ww_devoe,
	o => ww_cosine(20));

-- Location: IOOBUF_X28_Y0_N19
\cosine[21]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(21),
	devoe => ww_devoe,
	o => ww_cosine(21));

-- Location: IOOBUF_X30_Y0_N2
\cosine[22]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => ALT_INV_cos_reg(22),
	devoe => ww_devoe,
	o => ww_cosine(22));

-- Location: IOOBUF_X26_Y0_N59
\cosine[23]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => cos_reg(23),
	devoe => ww_devoe,
	o => ww_cosine(23));

-- Location: IOOBUF_X8_Y0_N53
\sine[0]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[0]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(0));

-- Location: IOOBUF_X16_Y0_N2
\sine[1]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[1]~_Duplicate_1DUPLICATE_q\,
	devoe => ww_devoe,
	o => ww_sine(1));

-- Location: IOOBUF_X10_Y0_N76
\sine[2]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[2]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(2));

-- Location: IOOBUF_X18_Y0_N42
\sine[3]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[3]~_Duplicate_1DUPLICATE_q\,
	devoe => ww_devoe,
	o => ww_sine(3));

-- Location: IOOBUF_X18_Y0_N76
\sine[4]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[4]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(4));

-- Location: IOOBUF_X16_Y0_N53
\sine[5]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[5]~_Duplicate_1DUPLICATE_q\,
	devoe => ww_devoe,
	o => ww_sine(5));

-- Location: IOOBUF_X16_Y0_N36
\sine[6]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[6]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(6));

-- Location: IOOBUF_X16_Y0_N19
\sine[7]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[7]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(7));

-- Location: IOOBUF_X24_Y0_N2
\sine[8]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[8]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(8));

-- Location: IOOBUF_X14_Y0_N53
\sine[9]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[9]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(9));

-- Location: IOOBUF_X22_Y0_N36
\sine[10]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[10]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(10));

-- Location: IOOBUF_X20_Y0_N53
\sine[11]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[11]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(11));

-- Location: IOOBUF_X18_Y0_N59
\sine[12]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[12]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(12));

-- Location: IOOBUF_X22_Y0_N2
\sine[13]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[13]~_Duplicate_1DUPLICATE_q\,
	devoe => ww_devoe,
	o => ww_sine(13));

-- Location: IOOBUF_X24_Y0_N19
\sine[14]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[14]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(14));

-- Location: IOOBUF_X18_Y0_N93
\sine[15]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[15]~_Duplicate_1DUPLICATE_q\,
	devoe => ww_devoe,
	o => ww_sine(15));

-- Location: IOOBUF_X26_Y0_N76
\sine[16]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[16]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(16));

-- Location: IOOBUF_X20_Y0_N36
\sine[17]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[17]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(17));

-- Location: IOOBUF_X24_Y0_N36
\sine[18]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[18]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(18));

-- Location: IOOBUF_X22_Y0_N53
\sine[19]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[19]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(19));

-- Location: IOOBUF_X26_Y0_N42
\sine[20]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[20]~_Duplicate_1DUPLICATE_q\,
	devoe => ww_devoe,
	o => ww_sine(20));

-- Location: IOOBUF_X20_Y0_N2
\sine[21]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[21]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(21));

-- Location: IOOBUF_X24_Y0_N53
\sine[22]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[22]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(22));

-- Location: IOOBUF_X22_Y0_N19
\sine[23]~output\ : cyclonev_io_obuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	open_drain_output => "false",
	shift_series_termination_control => "false")
-- pragma translate_on
PORT MAP (
	i => \sin_reg[23]~_Duplicate_1_q\,
	devoe => ww_devoe,
	o => ww_sine(23));

-- Location: IOIBUF_X89_Y23_N21
\CLK~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_CLK,
	o => \CLK~input_o\);

-- Location: CLKCTRL_G10
\CLK~inputCLKENA0\ : cyclonev_clkena
-- pragma translate_off
GENERIC MAP (
	clock_type => "global clock",
	disable_mode => "low",
	ena_register_mode => "always enabled",
	ena_register_power_up => "high",
	test_syn => "high")
-- pragma translate_on
PORT MAP (
	inclk => \CLK~input_o\,
	outclk => \CLK~inputCLKENA0_outclk\);

-- Location: IOIBUF_X28_Y0_N52
\RESET~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_RESET,
	o => \RESET~input_o\);

-- Location: IOIBUF_X50_Y0_N92
\f[0]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(0),
	o => \f[0]~input_o\);

-- Location: IOIBUF_X10_Y0_N41
\f[1]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(1),
	o => \f[1]~input_o\);

-- Location: IOIBUF_X40_Y0_N35
\f[2]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(2),
	o => \f[2]~input_o\);

-- Location: IOIBUF_X36_Y0_N1
\f[3]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(3),
	o => \f[3]~input_o\);

-- Location: IOIBUF_X36_Y0_N18
\f[4]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(4),
	o => \f[4]~input_o\);

-- Location: IOIBUF_X52_Y0_N1
\f[5]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(5),
	o => \f[5]~input_o\);

-- Location: IOIBUF_X50_Y0_N58
\f[6]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(6),
	o => \f[6]~input_o\);

-- Location: IOIBUF_X50_Y0_N75
\f[7]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(7),
	o => \f[7]~input_o\);

-- Location: IOIBUF_X36_Y0_N52
\f[8]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(8),
	o => \f[8]~input_o\);

-- Location: IOIBUF_X36_Y0_N35
\f[9]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(9),
	o => \f[9]~input_o\);

-- Location: IOIBUF_X34_Y0_N75
\f[10]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(10),
	o => \f[10]~input_o\);

-- Location: IOIBUF_X40_Y0_N1
\f[11]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(11),
	o => \f[11]~input_o\);

-- Location: IOIBUF_X52_Y0_N35
\f[12]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(12),
	o => \f[12]~input_o\);

-- Location: IOIBUF_X34_Y0_N92
\f[13]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(13),
	o => \f[13]~input_o\);

-- Location: IOIBUF_X38_Y0_N35
\f[14]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(14),
	o => \f[14]~input_o\);

-- Location: IOIBUF_X34_Y0_N58
\f[15]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(15),
	o => \f[15]~input_o\);

-- Location: IOIBUF_X38_Y0_N52
\f[16]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(16),
	o => \f[16]~input_o\);

-- Location: IOIBUF_X50_Y0_N41
\f[17]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(17),
	o => \f[17]~input_o\);

-- Location: IOIBUF_X40_Y0_N52
\f[18]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(18),
	o => \f[18]~input_o\);

-- Location: IOIBUF_X38_Y0_N1
\f[19]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(19),
	o => \f[19]~input_o\);

-- Location: IOIBUF_X10_Y0_N92
\f[20]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(20),
	o => \f[20]~input_o\);

-- Location: IOIBUF_X40_Y0_N18
\f[21]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(21),
	o => \f[21]~input_o\);

-- Location: IOIBUF_X38_Y0_N18
\f[22]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(22),
	o => \f[22]~input_o\);

-- Location: IOIBUF_X34_Y0_N41
\f[23]~input\ : cyclonev_io_ibuf
-- pragma translate_off
GENERIC MAP (
	bus_hold => "false",
	simulate_z_as => "z")
-- pragma translate_on
PORT MAP (
	i => ww_f(23),
	o => \f[23]~input_o\);

-- Location: FF_X28_Y2_N50
\sin_reg[0]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(0),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[0]~_Duplicate_1_q\);

-- Location: FF_X30_Y3_N16
\cos_next[1]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \Add0~5_sumout\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[1]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y3_N6
\cos_reg[1]~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[1]~1_combout\ = ( !\cos_next[1]~_Duplicate_1_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_cos_next[1]~_Duplicate_1_q\,
	combout => \cos_reg[1]~1_combout\);

-- Location: FF_X31_Y3_N8
\cos_reg[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[1]~1_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(1));

-- Location: FF_X30_Y3_N50
\cos_next[2]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \Add0~9_sumout\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[2]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y3_N18
\cos_reg[2]~2\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[2]~2_combout\ = ( !\cos_next[2]~_Duplicate_1_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_cos_next[2]~_Duplicate_1_q\,
	combout => \cos_reg[2]~2_combout\);

-- Location: FF_X31_Y3_N20
\cos_reg[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[2]~2_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(2));

-- Location: MLABCELL_X28_Y2_N54
\sin_reg[2]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \sin_reg[2]~_Duplicate_1feeder_combout\ = ( sin_next(2) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_sin_next(2),
	combout => \sin_reg[2]~_Duplicate_1feeder_combout\);

-- Location: FF_X28_Y2_N56
\sin_reg[2]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[2]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[2]~_Duplicate_1_q\);

-- Location: FF_X30_Y3_N58
\cos_next[3]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \Add0~13_sumout\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[3]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y3_N15
\cos_reg[3]~3\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[3]~3_combout\ = !\cos_next[3]~_Duplicate_1_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_cos_next[3]~_Duplicate_1_q\,
	combout => \cos_reg[3]~3_combout\);

-- Location: FF_X31_Y3_N17
\cos_reg[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[3]~3_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(3));

-- Location: MLABCELL_X28_Y2_N30
\sin_reg[3]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \sin_reg[3]~_Duplicate_1feeder_combout\ = ( sin_next(3) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_sin_next(3),
	combout => \sin_reg[3]~_Duplicate_1feeder_combout\);

-- Location: FF_X28_Y2_N32
\sin_reg[3]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[3]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[3]~_Duplicate_1_q\);

-- Location: FF_X30_Y3_N1
\cos_next[4]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \Add0~17_sumout\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[4]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y3_N27
\cos_reg[4]~4\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[4]~4_combout\ = ( !\cos_next[4]~_Duplicate_1_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_cos_next[4]~_Duplicate_1_q\,
	combout => \cos_reg[4]~4_combout\);

-- Location: FF_X31_Y3_N29
\cos_reg[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[4]~4_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(4));

-- Location: FF_X28_Y2_N53
\sin_reg[4]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(4),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[4]~_Duplicate_1_q\);

-- Location: FF_X28_Y2_N38
\sin_reg[5]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(5),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[5]~_Duplicate_1_q\);

-- Location: FF_X30_Y3_N40
\cos_next[6]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \Add0~25_sumout\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[6]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y3_N12
\cos_reg[6]~6\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[6]~6_combout\ = ( !\cos_next[6]~_Duplicate_1_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_cos_next[6]~_Duplicate_1_q\,
	combout => \cos_reg[6]~6_combout\);

-- Location: FF_X31_Y3_N14
\cos_reg[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[6]~6_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(6));

-- Location: MLABCELL_X28_Y2_N33
\sin_reg[6]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \sin_reg[6]~_Duplicate_1feeder_combout\ = ( sin_next(6) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_sin_next(6),
	combout => \sin_reg[6]~_Duplicate_1feeder_combout\);

-- Location: FF_X28_Y2_N35
\sin_reg[6]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[6]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[6]~_Duplicate_1_q\);

-- Location: FF_X31_Y3_N31
\cos_next[9]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \Add0~37_sumout\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[9]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y3_N24
\cos_reg[9]~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[9]~9_combout\ = ( !\cos_next[9]~_Duplicate_1_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_cos_next[9]~_Duplicate_1_q\,
	combout => \cos_reg[9]~9_combout\);

-- Location: FF_X31_Y3_N26
\cos_reg[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[9]~9_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(9));

-- Location: FF_X31_Y2_N4
\cos_next[11]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~45_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[11]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y2_N51
\cos_reg[11]~11\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[11]~11_combout\ = ( !\cos_next[11]~_Duplicate_1_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_cos_next[11]~_Duplicate_1_q\,
	combout => \cos_reg[11]~11_combout\);

-- Location: FF_X31_Y2_N53
\cos_reg[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[11]~11_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(11));

-- Location: FF_X28_Y1_N49
\sin_reg[11]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(11),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[11]~_Duplicate_1_q\);

-- Location: FF_X31_Y2_N10
\cos_next[13]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~53_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[13]~_Duplicate_1_q\);

-- Location: LABCELL_X30_Y2_N15
\cos_reg[13]~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[13]~13_combout\ = !\cos_next[13]~_Duplicate_1_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_cos_next[13]~_Duplicate_1_q\,
	combout => \cos_reg[13]~13_combout\);

-- Location: FF_X30_Y2_N17
\cos_reg[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[13]~13_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(13));

-- Location: FF_X28_Y1_N53
\sin_reg[13]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(13),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[13]~_Duplicate_1_q\);

-- Location: FF_X28_Y1_N56
\sin_reg[14]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(14),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[14]~_Duplicate_1_q\);

-- Location: FF_X31_Y2_N17
\cos_next[15]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~61_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[15]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y2_N42
\cos_reg[15]~15\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[15]~15_combout\ = !\cos_next[15]~_Duplicate_1_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_cos_next[15]~_Duplicate_1_q\,
	combout => \cos_reg[15]~15_combout\);

-- Location: FF_X31_Y2_N44
\cos_reg[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[15]~15_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(15));

-- Location: FF_X31_Y2_N20
\cos_next[16]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~65_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[16]~_Duplicate_1_q\);

-- Location: LABCELL_X30_Y2_N30
\cos_reg[16]~16\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[16]~16_combout\ = ( !\cos_next[16]~_Duplicate_1_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111000000000000000011111111111111110000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datae => \ALT_INV_cos_next[16]~_Duplicate_1_q\,
	combout => \cos_reg[16]~16_combout\);

-- Location: LABCELL_X30_Y2_N18
\cos_reg[16]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[16]~feeder_combout\ = ( \cos_reg[16]~16_combout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_cos_reg[16]~16_combout\,
	combout => \cos_reg[16]~feeder_combout\);

-- Location: FF_X30_Y2_N20
\cos_reg[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[16]~feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(16));

-- Location: LABCELL_X27_Y1_N27
\sin_reg[16]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \sin_reg[16]~_Duplicate_1feeder_combout\ = ( sin_next(16) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_sin_next(16),
	combout => \sin_reg[16]~_Duplicate_1feeder_combout\);

-- Location: FF_X27_Y1_N28
\sin_reg[16]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[16]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[16]~_Duplicate_1_q\);

-- Location: FF_X27_Y1_N43
\sin_reg[17]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(17),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[17]~_Duplicate_1_q\);

-- Location: LABCELL_X27_Y1_N0
\sin_reg[18]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \sin_reg[18]~_Duplicate_1feeder_combout\ = ( sin_next(18) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_sin_next(18),
	combout => \sin_reg[18]~_Duplicate_1feeder_combout\);

-- Location: FF_X27_Y1_N1
\sin_reg[18]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[18]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[18]~_Duplicate_1_q\);

-- Location: FF_X31_Y2_N29
\cos_next[19]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~77_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[19]~_Duplicate_1_q\);

-- Location: LABCELL_X30_Y2_N45
\cos_reg[19]~19\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[19]~19_combout\ = !\cos_next[19]~_Duplicate_1_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1010101010101010101010101010101010101010101010101010101010101010",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_cos_next[19]~_Duplicate_1_q\,
	combout => \cos_reg[19]~19_combout\);

-- Location: FF_X30_Y2_N47
\cos_reg[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[19]~19_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(19));

-- Location: FF_X31_Y2_N32
\cos_next[20]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~81_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[20]~_Duplicate_1_q\);

-- Location: LABCELL_X30_Y2_N54
\cos_reg[20]~20\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[20]~20_combout\ = !\cos_next[20]~_Duplicate_1_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_cos_next[20]~_Duplicate_1_q\,
	combout => \cos_reg[20]~20_combout\);

-- Location: FF_X30_Y2_N41
\cos_reg[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \cos_reg[20]~20_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(20));

-- Location: LABCELL_X27_Y1_N36
\sin_reg[20]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \sin_reg[20]~_Duplicate_1feeder_combout\ = ( sin_next(20) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_sin_next(20),
	combout => \sin_reg[20]~_Duplicate_1feeder_combout\);

-- Location: FF_X27_Y1_N37
\sin_reg[20]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[20]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[20]~_Duplicate_1_q\);

-- Location: FF_X31_Y2_N35
\cos_next[21]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~85_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[21]~_Duplicate_1_q\);

-- Location: LABCELL_X30_Y2_N36
\cos_reg[21]~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[21]~21_combout\ = ( !\cos_next[21]~_Duplicate_1_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_cos_next[21]~_Duplicate_1_q\,
	combout => \cos_reg[21]~21_combout\);

-- Location: FF_X30_Y2_N38
\cos_reg[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[21]~21_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(21));

-- Location: LABCELL_X27_Y1_N57
\sin_reg[21]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \sin_reg[21]~_Duplicate_1feeder_combout\ = ( sin_next(21) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_sin_next(21),
	combout => \sin_reg[21]~_Duplicate_1feeder_combout\);

-- Location: FF_X27_Y1_N58
\sin_reg[21]~_Duplicate_1DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[21]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[21]~_Duplicate_1DUPLICATE_q\);

-- Location: LABCELL_X27_Y1_N18
\sin_reg[23]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \sin_reg[23]~_Duplicate_1feeder_combout\ = ( sin_next(23) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_sin_next(23),
	combout => \sin_reg[23]~_Duplicate_1feeder_combout\);

-- Location: FF_X27_Y1_N19
\sin_reg[23]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[23]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[23]~_Duplicate_1_q\);

-- Location: DSP_X32_Y2_N0
\Mult3~8\ : cyclonev_mac
-- pragma translate_off
GENERIC MAP (
	accumulate_clock => "none",
	ax_clock => "none",
	ax_width => 27,
	ay_scan_in_clock => "0",
	ay_scan_in_width => 27,
	ay_use_scan_in => "false",
	az_clock => "none",
	bx_clock => "none",
	by_clock => "none",
	by_use_scan_in => "false",
	bz_clock => "none",
	coef_a_0 => 0,
	coef_a_1 => 0,
	coef_a_2 => 0,
	coef_a_3 => 0,
	coef_a_4 => 0,
	coef_a_5 => 0,
	coef_a_6 => 0,
	coef_a_7 => 0,
	coef_b_0 => 0,
	coef_b_1 => 0,
	coef_b_2 => 0,
	coef_b_3 => 0,
	coef_b_4 => 0,
	coef_b_5 => 0,
	coef_b_6 => 0,
	coef_b_7 => 0,
	coef_sel_a_clock => "none",
	coef_sel_b_clock => "none",
	delay_scan_out_ay => "false",
	delay_scan_out_by => "false",
	enable_double_accum => "false",
	load_const_clock => "none",
	load_const_value => 0,
	mode_sub_location => 0,
	negate_clock => "none",
	operand_source_max => "input",
	operand_source_may => "input",
	operand_source_mbx => "input",
	operand_source_mby => "input",
	operation_mode => "m27x27",
	output_clock => "0",
	preadder_subtract_a => "false",
	preadder_subtract_b => "false",
	result_a_width => 64,
	signed_max => "true",
	signed_may => "true",
	signed_mbx => "false",
	signed_mby => "false",
	sub_clock => "none",
	use_chainadder => "false")
-- pragma translate_on
PORT MAP (
	sub => GND,
	negate => GND,
	aclr => \Mult3~8_ACLR_bus\,
	clk => \Mult3~8_CLK_bus\,
	ena => \Mult3~8_ENA_bus\,
	ax => \Mult3~8_AX_bus\,
	ay => \Mult3~8_AY_bus\,
	resulta => \Mult3~8_RESULTA_bus\);

-- Location: LABCELL_X29_Y2_N54
\f_times_cos[23]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[23]~feeder_combout\ = ( mult2(47) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(47),
	combout => \f_times_cos[23]~feeder_combout\);

-- Location: FF_X29_Y2_N56
\f_times_cos[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[23]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(23));

-- Location: FF_X27_Y1_N49
\sin_reg[22]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(22),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[22]~_Duplicate_1_q\);

-- Location: FF_X27_Y1_N34
\sin_reg[19]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(19),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[19]~_Duplicate_1_q\);

-- Location: MLABCELL_X28_Y1_N42
\sin_reg[15]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \sin_reg[15]~_Duplicate_1feeder_combout\ = ( sin_next(15) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_sin_next(15),
	combout => \sin_reg[15]~_Duplicate_1feeder_combout\);

-- Location: FF_X28_Y1_N44
\sin_reg[15]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[15]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[15]~_Duplicate_1_q\);

-- Location: MLABCELL_X28_Y1_N45
\sin_reg[12]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \sin_reg[12]~_Duplicate_1feeder_combout\ = sin_next(12)

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000111100001111000011110000111100001111000011110000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_sin_next(12),
	combout => \sin_reg[12]~_Duplicate_1feeder_combout\);

-- Location: FF_X28_Y1_N47
\sin_reg[12]~_Duplicate_1DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[12]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[12]~_Duplicate_1DUPLICATE_q\);

-- Location: FF_X28_Y1_N59
\sin_reg[10]~_Duplicate_1DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(10),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[10]~_Duplicate_1DUPLICATE_q\);

-- Location: LABCELL_X29_Y2_N48
\sin_reg[9]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \sin_reg[9]~_Duplicate_1feeder_combout\ = ( sin_next(9) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_sin_next(9),
	combout => \sin_reg[9]~_Duplicate_1feeder_combout\);

-- Location: FF_X29_Y2_N50
\sin_reg[9]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[9]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[9]~_Duplicate_1_q\);

-- Location: MLABCELL_X28_Y2_N57
\sin_reg[8]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \sin_reg[8]~_Duplicate_1feeder_combout\ = ( sin_next(8) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_sin_next(8),
	combout => \sin_reg[8]~_Duplicate_1feeder_combout\);

-- Location: FF_X28_Y2_N59
\sin_reg[8]~_Duplicate_1DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[8]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[8]~_Duplicate_1DUPLICATE_q\);

-- Location: FF_X29_Y2_N5
\sin_reg[7]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(7),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[7]~_Duplicate_1_q\);

-- Location: FF_X28_Y2_N40
\sin_reg[1]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(1),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[1]~_Duplicate_1_q\);

-- Location: MLABCELL_X28_Y2_N0
\Add1~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~1_sumout\ = SUM(( !\sin_reg[0]~_Duplicate_1_q\ $ (!f_times_cos(0)) ) + ( !VCC ) + ( !VCC ))
-- \Add1~2\ = CARRY(( !\sin_reg[0]~_Duplicate_1_q\ $ (!f_times_cos(0)) ) + ( !VCC ) + ( !VCC ))
-- \Add1~3\ = SHARE((!f_times_cos(0)) # (\sin_reg[0]~_Duplicate_1_q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000111100000000000000000000111111110000",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_sin_reg[0]~_Duplicate_1_q\,
	datad => ALT_INV_f_times_cos(0),
	cin => GND,
	sharein => GND,
	sumout => \Add1~1_sumout\,
	cout => \Add1~2\,
	shareout => \Add1~3\);

-- Location: MLABCELL_X28_Y2_N3
\Add1~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~5_sumout\ = SUM(( !f_times_cos(1) $ (\sin_reg[1]~_Duplicate_1_q\) ) + ( \Add1~3\ ) + ( \Add1~2\ ))
-- \Add1~6\ = CARRY(( !f_times_cos(1) $ (\sin_reg[1]~_Duplicate_1_q\) ) + ( \Add1~3\ ) + ( \Add1~2\ ))
-- \Add1~7\ = SHARE((!f_times_cos(1) & \sin_reg[1]~_Duplicate_1_q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_f_times_cos(1),
	datad => \ALT_INV_sin_reg[1]~_Duplicate_1_q\,
	cin => \Add1~2\,
	sharein => \Add1~3\,
	sumout => \Add1~5_sumout\,
	cout => \Add1~6\,
	shareout => \Add1~7\);

-- Location: MLABCELL_X28_Y2_N6
\Add1~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~9_sumout\ = SUM(( !\sin_reg[2]~_Duplicate_1_q\ $ (f_times_cos(2)) ) + ( \Add1~7\ ) + ( \Add1~6\ ))
-- \Add1~10\ = CARRY(( !\sin_reg[2]~_Duplicate_1_q\ $ (f_times_cos(2)) ) + ( \Add1~7\ ) + ( \Add1~6\ ))
-- \Add1~11\ = SHARE((\sin_reg[2]~_Duplicate_1_q\ & !f_times_cos(2)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_sin_reg[2]~_Duplicate_1_q\,
	datad => ALT_INV_f_times_cos(2),
	cin => \Add1~6\,
	sharein => \Add1~7\,
	sumout => \Add1~9_sumout\,
	cout => \Add1~10\,
	shareout => \Add1~11\);

-- Location: MLABCELL_X28_Y2_N9
\Add1~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~13_sumout\ = SUM(( !\sin_reg[3]~_Duplicate_1_q\ $ (f_times_cos(3)) ) + ( \Add1~11\ ) + ( \Add1~10\ ))
-- \Add1~14\ = CARRY(( !\sin_reg[3]~_Duplicate_1_q\ $ (f_times_cos(3)) ) + ( \Add1~11\ ) + ( \Add1~10\ ))
-- \Add1~15\ = SHARE((\sin_reg[3]~_Duplicate_1_q\ & !f_times_cos(3)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100000011000000000000000000001100001111000011",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_sin_reg[3]~_Duplicate_1_q\,
	datac => ALT_INV_f_times_cos(3),
	cin => \Add1~10\,
	sharein => \Add1~11\,
	sumout => \Add1~13_sumout\,
	cout => \Add1~14\,
	shareout => \Add1~15\);

-- Location: MLABCELL_X28_Y2_N12
\Add1~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~17_sumout\ = SUM(( !\sin_reg[4]~_Duplicate_1_q\ $ (f_times_cos(4)) ) + ( \Add1~15\ ) + ( \Add1~14\ ))
-- \Add1~18\ = CARRY(( !\sin_reg[4]~_Duplicate_1_q\ $ (f_times_cos(4)) ) + ( \Add1~15\ ) + ( \Add1~14\ ))
-- \Add1~19\ = SHARE((\sin_reg[4]~_Duplicate_1_q\ & !f_times_cos(4)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_sin_reg[4]~_Duplicate_1_q\,
	datad => ALT_INV_f_times_cos(4),
	cin => \Add1~14\,
	sharein => \Add1~15\,
	sumout => \Add1~17_sumout\,
	cout => \Add1~18\,
	shareout => \Add1~19\);

-- Location: MLABCELL_X28_Y2_N15
\Add1~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~21_sumout\ = SUM(( !\sin_reg[5]~_Duplicate_1_q\ $ (f_times_cos(5)) ) + ( \Add1~19\ ) + ( \Add1~18\ ))
-- \Add1~22\ = CARRY(( !\sin_reg[5]~_Duplicate_1_q\ $ (f_times_cos(5)) ) + ( \Add1~19\ ) + ( \Add1~18\ ))
-- \Add1~23\ = SHARE((\sin_reg[5]~_Duplicate_1_q\ & !f_times_cos(5)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010000000000000000000000001010101001010101",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_sin_reg[5]~_Duplicate_1_q\,
	datad => ALT_INV_f_times_cos(5),
	cin => \Add1~18\,
	sharein => \Add1~19\,
	sumout => \Add1~21_sumout\,
	cout => \Add1~22\,
	shareout => \Add1~23\);

-- Location: MLABCELL_X28_Y2_N18
\Add1~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~25_sumout\ = SUM(( !\sin_reg[6]~_Duplicate_1_q\ $ (f_times_cos(6)) ) + ( \Add1~23\ ) + ( \Add1~22\ ))
-- \Add1~26\ = CARRY(( !\sin_reg[6]~_Duplicate_1_q\ $ (f_times_cos(6)) ) + ( \Add1~23\ ) + ( \Add1~22\ ))
-- \Add1~27\ = SHARE((\sin_reg[6]~_Duplicate_1_q\ & !f_times_cos(6)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_sin_reg[6]~_Duplicate_1_q\,
	datad => ALT_INV_f_times_cos(6),
	cin => \Add1~22\,
	sharein => \Add1~23\,
	sumout => \Add1~25_sumout\,
	cout => \Add1~26\,
	shareout => \Add1~27\);

-- Location: MLABCELL_X28_Y2_N21
\Add1~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~29_sumout\ = SUM(( !f_times_cos(7) $ (\sin_reg[7]~_Duplicate_1_q\) ) + ( \Add1~27\ ) + ( \Add1~26\ ))
-- \Add1~30\ = CARRY(( !f_times_cos(7) $ (\sin_reg[7]~_Duplicate_1_q\) ) + ( \Add1~27\ ) + ( \Add1~26\ ))
-- \Add1~31\ = SHARE((!f_times_cos(7) & \sin_reg[7]~_Duplicate_1_q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001010101000000000000000001010101001010101",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_f_times_cos(7),
	datad => \ALT_INV_sin_reg[7]~_Duplicate_1_q\,
	cin => \Add1~26\,
	sharein => \Add1~27\,
	sumout => \Add1~29_sumout\,
	cout => \Add1~30\,
	shareout => \Add1~31\);

-- Location: MLABCELL_X28_Y2_N24
\Add1~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~33_sumout\ = SUM(( !f_times_cos(8) $ (\sin_reg[8]~_Duplicate_1DUPLICATE_q\) ) + ( \Add1~31\ ) + ( \Add1~30\ ))
-- \Add1~34\ = CARRY(( !f_times_cos(8) $ (\sin_reg[8]~_Duplicate_1DUPLICATE_q\) ) + ( \Add1~31\ ) + ( \Add1~30\ ))
-- \Add1~35\ = SHARE((!f_times_cos(8) & \sin_reg[8]~_Duplicate_1DUPLICATE_q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_f_times_cos(8),
	datad => \ALT_INV_sin_reg[8]~_Duplicate_1DUPLICATE_q\,
	cin => \Add1~30\,
	sharein => \Add1~31\,
	sumout => \Add1~33_sumout\,
	cout => \Add1~34\,
	shareout => \Add1~35\);

-- Location: MLABCELL_X28_Y2_N27
\Add1~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~37_sumout\ = SUM(( !f_times_cos(9) $ (\sin_reg[9]~_Duplicate_1_q\) ) + ( \Add1~35\ ) + ( \Add1~34\ ))
-- \Add1~38\ = CARRY(( !f_times_cos(9) $ (\sin_reg[9]~_Duplicate_1_q\) ) + ( \Add1~35\ ) + ( \Add1~34\ ))
-- \Add1~39\ = SHARE((!f_times_cos(9) & \sin_reg[9]~_Duplicate_1_q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001010101000000000000000001010101001010101",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_f_times_cos(9),
	datad => \ALT_INV_sin_reg[9]~_Duplicate_1_q\,
	cin => \Add1~34\,
	sharein => \Add1~35\,
	sumout => \Add1~37_sumout\,
	cout => \Add1~38\,
	shareout => \Add1~39\);

-- Location: MLABCELL_X28_Y1_N0
\Add1~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~41_sumout\ = SUM(( !f_times_cos(10) $ (\sin_reg[10]~_Duplicate_1DUPLICATE_q\) ) + ( \Add1~39\ ) + ( \Add1~38\ ))
-- \Add1~42\ = CARRY(( !f_times_cos(10) $ (\sin_reg[10]~_Duplicate_1DUPLICATE_q\) ) + ( \Add1~39\ ) + ( \Add1~38\ ))
-- \Add1~43\ = SHARE((!f_times_cos(10) & \sin_reg[10]~_Duplicate_1DUPLICATE_q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_f_times_cos(10),
	datad => \ALT_INV_sin_reg[10]~_Duplicate_1DUPLICATE_q\,
	cin => \Add1~38\,
	sharein => \Add1~39\,
	sumout => \Add1~41_sumout\,
	cout => \Add1~42\,
	shareout => \Add1~43\);

-- Location: MLABCELL_X28_Y1_N3
\Add1~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~45_sumout\ = SUM(( !\sin_reg[11]~_Duplicate_1_q\ $ (f_times_cos(11)) ) + ( \Add1~43\ ) + ( \Add1~42\ ))
-- \Add1~46\ = CARRY(( !\sin_reg[11]~_Duplicate_1_q\ $ (f_times_cos(11)) ) + ( \Add1~43\ ) + ( \Add1~42\ ))
-- \Add1~47\ = SHARE((\sin_reg[11]~_Duplicate_1_q\ & !f_times_cos(11)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_sin_reg[11]~_Duplicate_1_q\,
	datad => ALT_INV_f_times_cos(11),
	cin => \Add1~42\,
	sharein => \Add1~43\,
	sumout => \Add1~45_sumout\,
	cout => \Add1~46\,
	shareout => \Add1~47\);

-- Location: MLABCELL_X28_Y1_N6
\Add1~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~49_sumout\ = SUM(( !f_times_cos(12) $ (\sin_reg[12]~_Duplicate_1DUPLICATE_q\) ) + ( \Add1~47\ ) + ( \Add1~46\ ))
-- \Add1~50\ = CARRY(( !f_times_cos(12) $ (\sin_reg[12]~_Duplicate_1DUPLICATE_q\) ) + ( \Add1~47\ ) + ( \Add1~46\ ))
-- \Add1~51\ = SHARE((!f_times_cos(12) & \sin_reg[12]~_Duplicate_1DUPLICATE_q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_f_times_cos(12),
	datad => \ALT_INV_sin_reg[12]~_Duplicate_1DUPLICATE_q\,
	cin => \Add1~46\,
	sharein => \Add1~47\,
	sumout => \Add1~49_sumout\,
	cout => \Add1~50\,
	shareout => \Add1~51\);

-- Location: MLABCELL_X28_Y1_N9
\Add1~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~53_sumout\ = SUM(( !\sin_reg[13]~_Duplicate_1_q\ $ (f_times_cos(13)) ) + ( \Add1~51\ ) + ( \Add1~50\ ))
-- \Add1~54\ = CARRY(( !\sin_reg[13]~_Duplicate_1_q\ $ (f_times_cos(13)) ) + ( \Add1~51\ ) + ( \Add1~50\ ))
-- \Add1~55\ = SHARE((\sin_reg[13]~_Duplicate_1_q\ & !f_times_cos(13)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010100000101000000000000000000001010010110100101",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_sin_reg[13]~_Duplicate_1_q\,
	datac => ALT_INV_f_times_cos(13),
	cin => \Add1~50\,
	sharein => \Add1~51\,
	sumout => \Add1~53_sumout\,
	cout => \Add1~54\,
	shareout => \Add1~55\);

-- Location: MLABCELL_X28_Y1_N12
\Add1~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~57_sumout\ = SUM(( !\sin_reg[14]~_Duplicate_1_q\ $ (f_times_cos(14)) ) + ( \Add1~55\ ) + ( \Add1~54\ ))
-- \Add1~58\ = CARRY(( !\sin_reg[14]~_Duplicate_1_q\ $ (f_times_cos(14)) ) + ( \Add1~55\ ) + ( \Add1~54\ ))
-- \Add1~59\ = SHARE((\sin_reg[14]~_Duplicate_1_q\ & !f_times_cos(14)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_sin_reg[14]~_Duplicate_1_q\,
	datad => ALT_INV_f_times_cos(14),
	cin => \Add1~54\,
	sharein => \Add1~55\,
	sumout => \Add1~57_sumout\,
	cout => \Add1~58\,
	shareout => \Add1~59\);

-- Location: MLABCELL_X28_Y1_N15
\Add1~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~61_sumout\ = SUM(( !f_times_cos(15) $ (\sin_reg[15]~_Duplicate_1_q\) ) + ( \Add1~59\ ) + ( \Add1~58\ ))
-- \Add1~62\ = CARRY(( !f_times_cos(15) $ (\sin_reg[15]~_Duplicate_1_q\) ) + ( \Add1~59\ ) + ( \Add1~58\ ))
-- \Add1~63\ = SHARE((!f_times_cos(15) & \sin_reg[15]~_Duplicate_1_q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011000000110000000000000000001100001111000011",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_f_times_cos(15),
	datac => \ALT_INV_sin_reg[15]~_Duplicate_1_q\,
	cin => \Add1~58\,
	sharein => \Add1~59\,
	sumout => \Add1~61_sumout\,
	cout => \Add1~62\,
	shareout => \Add1~63\);

-- Location: MLABCELL_X28_Y1_N18
\Add1~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~65_sumout\ = SUM(( !\sin_reg[16]~_Duplicate_1_q\ $ (f_times_cos(16)) ) + ( \Add1~63\ ) + ( \Add1~62\ ))
-- \Add1~66\ = CARRY(( !\sin_reg[16]~_Duplicate_1_q\ $ (f_times_cos(16)) ) + ( \Add1~63\ ) + ( \Add1~62\ ))
-- \Add1~67\ = SHARE((\sin_reg[16]~_Duplicate_1_q\ & !f_times_cos(16)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_sin_reg[16]~_Duplicate_1_q\,
	datad => ALT_INV_f_times_cos(16),
	cin => \Add1~62\,
	sharein => \Add1~63\,
	sumout => \Add1~65_sumout\,
	cout => \Add1~66\,
	shareout => \Add1~67\);

-- Location: MLABCELL_X28_Y1_N21
\Add1~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~69_sumout\ = SUM(( !\sin_reg[17]~_Duplicate_1_q\ $ (f_times_cos(17)) ) + ( \Add1~67\ ) + ( \Add1~66\ ))
-- \Add1~70\ = CARRY(( !\sin_reg[17]~_Duplicate_1_q\ $ (f_times_cos(17)) ) + ( \Add1~67\ ) + ( \Add1~66\ ))
-- \Add1~71\ = SHARE((\sin_reg[17]~_Duplicate_1_q\ & !f_times_cos(17)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_sin_reg[17]~_Duplicate_1_q\,
	datad => ALT_INV_f_times_cos(17),
	cin => \Add1~66\,
	sharein => \Add1~67\,
	sumout => \Add1~69_sumout\,
	cout => \Add1~70\,
	shareout => \Add1~71\);

-- Location: MLABCELL_X28_Y1_N24
\Add1~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~73_sumout\ = SUM(( !\sin_reg[18]~_Duplicate_1_q\ $ (f_times_cos(18)) ) + ( \Add1~71\ ) + ( \Add1~70\ ))
-- \Add1~74\ = CARRY(( !\sin_reg[18]~_Duplicate_1_q\ $ (f_times_cos(18)) ) + ( \Add1~71\ ) + ( \Add1~70\ ))
-- \Add1~75\ = SHARE((\sin_reg[18]~_Duplicate_1_q\ & !f_times_cos(18)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100000011000000000000000000001100001111000011",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_sin_reg[18]~_Duplicate_1_q\,
	datac => ALT_INV_f_times_cos(18),
	cin => \Add1~70\,
	sharein => \Add1~71\,
	sumout => \Add1~73_sumout\,
	cout => \Add1~74\,
	shareout => \Add1~75\);

-- Location: MLABCELL_X28_Y1_N27
\Add1~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~77_sumout\ = SUM(( !f_times_cos(19) $ (\sin_reg[19]~_Duplicate_1_q\) ) + ( \Add1~75\ ) + ( \Add1~74\ ))
-- \Add1~78\ = CARRY(( !f_times_cos(19) $ (\sin_reg[19]~_Duplicate_1_q\) ) + ( \Add1~75\ ) + ( \Add1~74\ ))
-- \Add1~79\ = SHARE((!f_times_cos(19) & \sin_reg[19]~_Duplicate_1_q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001111000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_f_times_cos(19),
	datad => \ALT_INV_sin_reg[19]~_Duplicate_1_q\,
	cin => \Add1~74\,
	sharein => \Add1~75\,
	sumout => \Add1~77_sumout\,
	cout => \Add1~78\,
	shareout => \Add1~79\);

-- Location: MLABCELL_X28_Y1_N30
\Add1~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~81_sumout\ = SUM(( !\sin_reg[20]~_Duplicate_1_q\ $ (f_times_cos(20)) ) + ( \Add1~79\ ) + ( \Add1~78\ ))
-- \Add1~82\ = CARRY(( !\sin_reg[20]~_Duplicate_1_q\ $ (f_times_cos(20)) ) + ( \Add1~79\ ) + ( \Add1~78\ ))
-- \Add1~83\ = SHARE((\sin_reg[20]~_Duplicate_1_q\ & !f_times_cos(20)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010100000101000000000000000000001010010110100101",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	dataa => \ALT_INV_sin_reg[20]~_Duplicate_1_q\,
	datac => ALT_INV_f_times_cos(20),
	cin => \Add1~78\,
	sharein => \Add1~79\,
	sumout => \Add1~81_sumout\,
	cout => \Add1~82\,
	shareout => \Add1~83\);

-- Location: MLABCELL_X28_Y1_N33
\Add1~85\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~85_sumout\ = SUM(( !\sin_reg[21]~_Duplicate_1DUPLICATE_q\ $ (f_times_cos(21)) ) + ( \Add1~83\ ) + ( \Add1~82\ ))
-- \Add1~86\ = CARRY(( !\sin_reg[21]~_Duplicate_1DUPLICATE_q\ $ (f_times_cos(21)) ) + ( \Add1~83\ ) + ( \Add1~82\ ))
-- \Add1~87\ = SHARE((\sin_reg[21]~_Duplicate_1DUPLICATE_q\ & !f_times_cos(21)))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_sin_reg[21]~_Duplicate_1DUPLICATE_q\,
	datad => ALT_INV_f_times_cos(21),
	cin => \Add1~82\,
	sharein => \Add1~83\,
	sumout => \Add1~85_sumout\,
	cout => \Add1~86\,
	shareout => \Add1~87\);

-- Location: MLABCELL_X28_Y1_N36
\Add1~89\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~89_sumout\ = SUM(( !f_times_cos(22) $ (\sin_reg[22]~_Duplicate_1_q\) ) + ( \Add1~87\ ) + ( \Add1~86\ ))
-- \Add1~90\ = CARRY(( !f_times_cos(22) $ (\sin_reg[22]~_Duplicate_1_q\) ) + ( \Add1~87\ ) + ( \Add1~86\ ))
-- \Add1~91\ = SHARE((!f_times_cos(22) & \sin_reg[22]~_Duplicate_1_q\))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000001100110000000000000000001100110000110011",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_f_times_cos(22),
	datad => \ALT_INV_sin_reg[22]~_Duplicate_1_q\,
	cin => \Add1~86\,
	sharein => \Add1~87\,
	sumout => \Add1~89_sumout\,
	cout => \Add1~90\,
	shareout => \Add1~91\);

-- Location: MLABCELL_X28_Y1_N39
\Add1~93\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add1~93_sumout\ = SUM(( !\sin_reg[23]~_Duplicate_1_q\ $ (f_times_cos(23)) ) + ( \Add1~91\ ) + ( \Add1~90\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000001111000000001111",
	shared_arith => "on")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_sin_reg[23]~_Duplicate_1_q\,
	datad => ALT_INV_f_times_cos(23),
	cin => \Add1~90\,
	sharein => \Add1~91\,
	sumout => \Add1~93_sumout\);

-- Location: FF_X28_Y1_N41
\sin_next[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~93_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(23));

-- Location: DSP_X32_Y4_N0
\Mult0~8\ : cyclonev_mac
-- pragma translate_off
GENERIC MAP (
	accumulate_clock => "none",
	ax_clock => "none",
	ax_width => 27,
	ay_scan_in_clock => "1",
	ay_scan_in_width => 27,
	ay_use_scan_in => "false",
	az_clock => "none",
	bx_clock => "none",
	by_clock => "none",
	by_use_scan_in => "false",
	bz_clock => "none",
	coef_a_0 => 0,
	coef_a_1 => 0,
	coef_a_2 => 0,
	coef_a_3 => 0,
	coef_a_4 => 0,
	coef_a_5 => 0,
	coef_a_6 => 0,
	coef_a_7 => 0,
	coef_b_0 => 0,
	coef_b_1 => 0,
	coef_b_2 => 0,
	coef_b_3 => 0,
	coef_b_4 => 0,
	coef_b_5 => 0,
	coef_b_6 => 0,
	coef_b_7 => 0,
	coef_sel_a_clock => "none",
	coef_sel_b_clock => "none",
	delay_scan_out_ay => "false",
	delay_scan_out_by => "false",
	enable_double_accum => "false",
	load_const_clock => "none",
	load_const_value => 0,
	mode_sub_location => 0,
	negate_clock => "none",
	operand_source_max => "input",
	operand_source_may => "input",
	operand_source_mbx => "input",
	operand_source_mby => "input",
	operation_mode => "m27x27",
	output_clock => "0",
	preadder_subtract_a => "false",
	preadder_subtract_b => "false",
	result_a_width => 64,
	signed_max => "true",
	signed_may => "true",
	signed_mbx => "false",
	signed_mby => "false",
	sub_clock => "none",
	use_chainadder => "false")
-- pragma translate_on
PORT MAP (
	sub => GND,
	negate => GND,
	aclr => \Mult0~8_ACLR_bus\,
	clk => \Mult0~8_CLK_bus\,
	ena => \Mult0~8_ENA_bus\,
	ax => \Mult0~8_AX_bus\,
	ay => \Mult0~8_AY_bus\,
	resulta => \Mult0~8_RESULTA_bus\);

-- Location: LABCELL_X30_Y2_N9
\f_times_sin[23]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_sin[23]~feeder_combout\ = ( mult1(47) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult1(47),
	combout => \f_times_sin[23]~feeder_combout\);

-- Location: FF_X30_Y2_N10
\f_times_sin[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_sin[23]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(23));

-- Location: FF_X31_Y2_N41
\cos_next[23]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~93_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[23]~_Duplicate_1_q\);

-- Location: FF_X30_Y2_N14
\cos_reg[23]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \cos_next[23]~_Duplicate_1_q\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(23));

-- Location: FF_X31_Y2_N37
\cos_next[22]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~89_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[22]~_Duplicate_1_q\);

-- Location: LABCELL_X30_Y2_N3
\cos_reg[22]~22\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[22]~22_combout\ = !\cos_next[22]~_Duplicate_1_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_cos_next[22]~_Duplicate_1_q\,
	combout => \cos_reg[22]~22_combout\);

-- Location: FF_X30_Y2_N5
\cos_reg[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[22]~22_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(22));

-- Location: FF_X31_Y2_N25
\cos_next[18]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~73_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[18]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y2_N48
\cos_reg[18]~18\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[18]~18_combout\ = ( !\cos_next[18]~_Duplicate_1_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_cos_next[18]~_Duplicate_1_q\,
	combout => \cos_reg[18]~18_combout\);

-- Location: FF_X31_Y2_N50
\cos_reg[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[18]~18_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(18));

-- Location: FF_X31_Y2_N22
\cos_next[17]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~69_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[17]~_Duplicate_1_q\);

-- Location: LABCELL_X30_Y2_N0
\cos_reg[17]~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[17]~17_combout\ = ( !\cos_next[17]~_Duplicate_1_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_cos_next[17]~_Duplicate_1_q\,
	combout => \cos_reg[17]~17_combout\);

-- Location: FF_X30_Y2_N2
\cos_reg[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[17]~17_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(17));

-- Location: FF_X31_Y2_N14
\cos_next[14]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~57_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[14]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y2_N54
\cos_reg[14]~14\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[14]~14_combout\ = !\cos_next[14]~_Duplicate_1_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1100110011001100110011001100110011001100110011001100110011001100",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => \ALT_INV_cos_next[14]~_Duplicate_1_q\,
	combout => \cos_reg[14]~14_combout\);

-- Location: FF_X31_Y2_N56
\cos_reg[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[14]~14_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(14));

-- Location: FF_X31_Y2_N8
\cos_next[12]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~49_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[12]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y2_N57
\cos_reg[12]~12\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[12]~12_combout\ = !\cos_next[12]~_Duplicate_1_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_cos_next[12]~_Duplicate_1_q\,
	combout => \cos_reg[12]~12_combout\);

-- Location: FF_X31_Y2_N59
\cos_reg[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[12]~12_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(12));

-- Location: FF_X31_Y2_N1
\cos_next[10]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add0~41_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[10]~_Duplicate_1_q\);

-- Location: LABCELL_X30_Y2_N42
\cos_reg[10]~10\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[10]~10_combout\ = ( !\cos_next[10]~_Duplicate_1_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_cos_next[10]~_Duplicate_1_q\,
	combout => \cos_reg[10]~10_combout\);

-- Location: FF_X31_Y2_N47
\cos_reg[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \cos_reg[10]~10_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(10));

-- Location: FF_X30_Y3_N28
\cos_next[8]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \Add0~33_sumout\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[8]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y3_N3
\cos_reg[8]~8\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[8]~8_combout\ = !\cos_next[8]~_Duplicate_1_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_cos_next[8]~_Duplicate_1_q\,
	combout => \cos_reg[8]~8_combout\);

-- Location: FF_X31_Y3_N5
\cos_reg[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[8]~8_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(8));

-- Location: FF_X31_Y3_N41
\cos_next[7]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \Add0~29_sumout\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[7]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y3_N9
\cos_reg[7]~7\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[7]~7_combout\ = !\cos_next[7]~_Duplicate_1_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111000011110000111100001111000011110000111100001111000011110000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => \ALT_INV_cos_next[7]~_Duplicate_1_q\,
	combout => \cos_reg[7]~7_combout\);

-- Location: FF_X31_Y3_N11
\cos_reg[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[7]~7_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(7));

-- Location: LABCELL_X30_Y3_N9
\cos_next[5]~_Duplicate_1feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_next[5]~_Duplicate_1feeder_combout\ = ( \Add0~21_sumout\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_Add0~21_sumout\,
	combout => \cos_next[5]~_Duplicate_1feeder_combout\);

-- Location: FF_X30_Y3_N11
\cos_next[5]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_next[5]~_Duplicate_1feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[5]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y3_N0
\cos_reg[5]~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[5]~5_combout\ = ( !\cos_next[5]~_Duplicate_1_q\ )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111111111111111111111111111100000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => \ALT_INV_cos_next[5]~_Duplicate_1_q\,
	combout => \cos_reg[5]~5_combout\);

-- Location: FF_X31_Y3_N2
\cos_reg[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[5]~5_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(5));

-- Location: LABCELL_X31_Y3_N30
\Add0~1\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~1_sumout\ = SUM(( f_times_sin(0) ) + ( !cos_reg(0) ) + ( !VCC ))
-- \Add0~2\ = CARRY(( f_times_sin(0) ) + ( !cos_reg(0) ) + ( !VCC ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_cos_reg(0),
	datad => ALT_INV_f_times_sin(0),
	cin => GND,
	sumout => \Add0~1_sumout\,
	cout => \Add0~2\);

-- Location: LABCELL_X31_Y3_N33
\Add0~5\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~5_sumout\ = SUM(( f_times_sin(1) ) + ( !cos_reg(1) ) + ( \Add0~2\ ))
-- \Add0~6\ = CARRY(( f_times_sin(1) ) + ( !cos_reg(1) ) + ( \Add0~2\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_cos_reg(1),
	datad => ALT_INV_f_times_sin(1),
	cin => \Add0~2\,
	sumout => \Add0~5_sumout\,
	cout => \Add0~6\);

-- Location: LABCELL_X31_Y3_N36
\Add0~9\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~9_sumout\ = SUM(( f_times_sin(2) ) + ( !cos_reg(2) ) + ( \Add0~6\ ))
-- \Add0~10\ = CARRY(( f_times_sin(2) ) + ( !cos_reg(2) ) + ( \Add0~6\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_cos_reg(2),
	datad => ALT_INV_f_times_sin(2),
	cin => \Add0~6\,
	sumout => \Add0~9_sumout\,
	cout => \Add0~10\);

-- Location: LABCELL_X31_Y3_N39
\Add0~13\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~13_sumout\ = SUM(( f_times_sin(3) ) + ( !cos_reg(3) ) + ( \Add0~10\ ))
-- \Add0~14\ = CARRY(( f_times_sin(3) ) + ( !cos_reg(3) ) + ( \Add0~10\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_cos_reg(3),
	datad => ALT_INV_f_times_sin(3),
	cin => \Add0~10\,
	sumout => \Add0~13_sumout\,
	cout => \Add0~14\);

-- Location: LABCELL_X31_Y3_N42
\Add0~17\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~17_sumout\ = SUM(( f_times_sin(4) ) + ( !cos_reg(4) ) + ( \Add0~14\ ))
-- \Add0~18\ = CARRY(( f_times_sin(4) ) + ( !cos_reg(4) ) + ( \Add0~14\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_cos_reg(4),
	datad => ALT_INV_f_times_sin(4),
	cin => \Add0~14\,
	sumout => \Add0~17_sumout\,
	cout => \Add0~18\);

-- Location: LABCELL_X31_Y3_N45
\Add0~21\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~21_sumout\ = SUM(( !cos_reg(5) ) + ( f_times_sin(5) ) + ( \Add0~18\ ))
-- \Add0~22\ = CARRY(( !cos_reg(5) ) + ( f_times_sin(5) ) + ( \Add0~18\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_f_times_sin(5),
	datad => ALT_INV_cos_reg(5),
	cin => \Add0~18\,
	sumout => \Add0~21_sumout\,
	cout => \Add0~22\);

-- Location: LABCELL_X31_Y3_N48
\Add0~25\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~25_sumout\ = SUM(( f_times_sin(6) ) + ( !cos_reg(6) ) + ( \Add0~22\ ))
-- \Add0~26\ = CARRY(( f_times_sin(6) ) + ( !cos_reg(6) ) + ( \Add0~22\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000001100110011001100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_cos_reg(6),
	datad => ALT_INV_f_times_sin(6),
	cin => \Add0~22\,
	sumout => \Add0~25_sumout\,
	cout => \Add0~26\);

-- Location: LABCELL_X31_Y3_N51
\Add0~29\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~29_sumout\ = SUM(( f_times_sin(7) ) + ( !cos_reg(7) ) + ( \Add0~26\ ))
-- \Add0~30\ = CARRY(( f_times_sin(7) ) + ( !cos_reg(7) ) + ( \Add0~26\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_f_times_sin(7),
	datac => ALT_INV_cos_reg(7),
	cin => \Add0~26\,
	sumout => \Add0~29_sumout\,
	cout => \Add0~30\);

-- Location: LABCELL_X31_Y3_N54
\Add0~33\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~33_sumout\ = SUM(( !cos_reg(8) ) + ( f_times_sin(8) ) + ( \Add0~30\ ))
-- \Add0~34\ = CARRY(( !cos_reg(8) ) + ( f_times_sin(8) ) + ( \Add0~30\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_f_times_sin(8),
	datad => ALT_INV_cos_reg(8),
	cin => \Add0~30\,
	sumout => \Add0~33_sumout\,
	cout => \Add0~34\);

-- Location: LABCELL_X31_Y3_N57
\Add0~37\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~37_sumout\ = SUM(( f_times_sin(9) ) + ( !cos_reg(9) ) + ( \Add0~34\ ))
-- \Add0~38\ = CARRY(( f_times_sin(9) ) + ( !cos_reg(9) ) + ( \Add0~34\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_cos_reg(9),
	datac => ALT_INV_f_times_sin(9),
	cin => \Add0~34\,
	sumout => \Add0~37_sumout\,
	cout => \Add0~38\);

-- Location: LABCELL_X31_Y2_N0
\Add0~41\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~41_sumout\ = SUM(( !cos_reg(10) ) + ( f_times_sin(10) ) + ( \Add0~38\ ))
-- \Add0~42\ = CARRY(( !cos_reg(10) ) + ( f_times_sin(10) ) + ( \Add0~38\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_f_times_sin(10),
	datad => ALT_INV_cos_reg(10),
	cin => \Add0~38\,
	sumout => \Add0~41_sumout\,
	cout => \Add0~42\);

-- Location: LABCELL_X31_Y2_N3
\Add0~45\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~45_sumout\ = SUM(( f_times_sin(11) ) + ( !cos_reg(11) ) + ( \Add0~42\ ))
-- \Add0~46\ = CARRY(( f_times_sin(11) ) + ( !cos_reg(11) ) + ( \Add0~42\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_cos_reg(11),
	datab => ALT_INV_f_times_sin(11),
	cin => \Add0~42\,
	sumout => \Add0~45_sumout\,
	cout => \Add0~46\);

-- Location: LABCELL_X31_Y2_N6
\Add0~49\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~49_sumout\ = SUM(( !cos_reg(12) ) + ( f_times_sin(12) ) + ( \Add0~46\ ))
-- \Add0~50\ = CARRY(( !cos_reg(12) ) + ( f_times_sin(12) ) + ( \Add0~46\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000110011001100110000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_f_times_sin(12),
	datad => ALT_INV_cos_reg(12),
	cin => \Add0~46\,
	sumout => \Add0~49_sumout\,
	cout => \Add0~50\);

-- Location: LABCELL_X31_Y2_N9
\Add0~53\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~53_sumout\ = SUM(( f_times_sin(13) ) + ( !cos_reg(13) ) + ( \Add0~50\ ))
-- \Add0~54\ = CARRY(( f_times_sin(13) ) + ( !cos_reg(13) ) + ( \Add0~50\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_cos_reg(13),
	datad => ALT_INV_f_times_sin(13),
	cin => \Add0~50\,
	sumout => \Add0~53_sumout\,
	cout => \Add0~54\);

-- Location: LABCELL_X31_Y2_N12
\Add0~57\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~57_sumout\ = SUM(( !cos_reg(14) ) + ( f_times_sin(14) ) + ( \Add0~54\ ))
-- \Add0~58\ = CARRY(( !cos_reg(14) ) + ( f_times_sin(14) ) + ( \Add0~54\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111100001111000000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_f_times_sin(14),
	datad => ALT_INV_cos_reg(14),
	cin => \Add0~54\,
	sumout => \Add0~57_sumout\,
	cout => \Add0~58\);

-- Location: LABCELL_X31_Y2_N15
\Add0~61\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~61_sumout\ = SUM(( f_times_sin(15) ) + ( !cos_reg(15) ) + ( \Add0~58\ ))
-- \Add0~62\ = CARRY(( f_times_sin(15) ) + ( !cos_reg(15) ) + ( \Add0~58\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_cos_reg(15),
	datad => ALT_INV_f_times_sin(15),
	cin => \Add0~58\,
	sumout => \Add0~61_sumout\,
	cout => \Add0~62\);

-- Location: LABCELL_X31_Y2_N18
\Add0~65\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~65_sumout\ = SUM(( f_times_sin(16) ) + ( !cos_reg(16) ) + ( \Add0~62\ ))
-- \Add0~66\ = CARRY(( f_times_sin(16) ) + ( !cos_reg(16) ) + ( \Add0~62\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_cos_reg(16),
	datad => ALT_INV_f_times_sin(16),
	cin => \Add0~62\,
	sumout => \Add0~65_sumout\,
	cout => \Add0~66\);

-- Location: LABCELL_X31_Y2_N21
\Add0~69\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~69_sumout\ = SUM(( !cos_reg(17) ) + ( f_times_sin(17) ) + ( \Add0~66\ ))
-- \Add0~70\ = CARRY(( !cos_reg(17) ) + ( f_times_sin(17) ) + ( \Add0~66\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000101010101010101000000000000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_f_times_sin(17),
	datad => ALT_INV_cos_reg(17),
	cin => \Add0~66\,
	sumout => \Add0~69_sumout\,
	cout => \Add0~70\);

-- Location: LABCELL_X31_Y2_N24
\Add0~73\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~73_sumout\ = SUM(( f_times_sin(18) ) + ( !cos_reg(18) ) + ( \Add0~70\ ))
-- \Add0~74\ = CARRY(( f_times_sin(18) ) + ( !cos_reg(18) ) + ( \Add0~70\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000101010101010101",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_f_times_sin(18),
	datac => ALT_INV_cos_reg(18),
	cin => \Add0~70\,
	sumout => \Add0~73_sumout\,
	cout => \Add0~74\);

-- Location: LABCELL_X31_Y2_N27
\Add0~77\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~77_sumout\ = SUM(( f_times_sin(19) ) + ( !cos_reg(19) ) + ( \Add0~74\ ))
-- \Add0~78\ = CARRY(( f_times_sin(19) ) + ( !cos_reg(19) ) + ( \Add0~74\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_cos_reg(19),
	datad => ALT_INV_f_times_sin(19),
	cin => \Add0~74\,
	sumout => \Add0~77_sumout\,
	cout => \Add0~78\);

-- Location: LABCELL_X31_Y2_N30
\Add0~81\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~81_sumout\ = SUM(( f_times_sin(20) ) + ( !cos_reg(20) ) + ( \Add0~78\ ))
-- \Add0~82\ = CARRY(( f_times_sin(20) ) + ( !cos_reg(20) ) + ( \Add0~78\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_cos_reg(20),
	datad => ALT_INV_f_times_sin(20),
	cin => \Add0~78\,
	sumout => \Add0~81_sumout\,
	cout => \Add0~82\);

-- Location: LABCELL_X31_Y2_N33
\Add0~85\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~85_sumout\ = SUM(( f_times_sin(21) ) + ( !cos_reg(21) ) + ( \Add0~82\ ))
-- \Add0~86\ = CARRY(( f_times_sin(21) ) + ( !cos_reg(21) ) + ( \Add0~82\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000010101010101010100000000000000000000000011111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataa => ALT_INV_cos_reg(21),
	datad => ALT_INV_f_times_sin(21),
	cin => \Add0~82\,
	sumout => \Add0~85_sumout\,
	cout => \Add0~86\);

-- Location: LABCELL_X31_Y2_N36
\Add0~89\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~89_sumout\ = SUM(( f_times_sin(22) ) + ( !cos_reg(22) ) + ( \Add0~86\ ))
-- \Add0~90\ = CARRY(( f_times_sin(22) ) + ( !cos_reg(22) ) + ( \Add0~86\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000011110000111100000000000000000011001100110011",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datab => ALT_INV_f_times_sin(22),
	datac => ALT_INV_cos_reg(22),
	cin => \Add0~86\,
	sumout => \Add0~89_sumout\,
	cout => \Add0~90\);

-- Location: LABCELL_X31_Y2_N39
\Add0~93\ : cyclonev_lcell_comb
-- Equation(s):
-- \Add0~93_sumout\ = SUM(( f_times_sin(23) ) + ( cos_reg(23) ) + ( \Add0~90\ ))

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000111111110000000000000000000000000000111100001111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datac => ALT_INV_f_times_sin(23),
	dataf => ALT_INV_cos_reg(23),
	cin => \Add0~90\,
	sumout => \Add0~93_sumout\);

-- Location: FF_X28_Y1_N17
\f_times_cos[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult2(46),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(22));

-- Location: FF_X28_Y1_N37
\sin_next[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~89_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(22));

-- Location: LABCELL_X31_Y4_N0
\f_times_sin[22]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_sin[22]~feeder_combout\ = ( mult1(46) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult1(46),
	combout => \f_times_sin[22]~feeder_combout\);

-- Location: FF_X31_Y4_N2
\f_times_sin[22]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_sin[22]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(22));

-- Location: FF_X28_Y1_N38
\f_times_cos[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult2(45),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(21));

-- Location: FF_X28_Y1_N35
\sin_next[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~85_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(21));

-- Location: LABCELL_X31_Y4_N21
\f_times_sin[21]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_sin[21]~feeder_combout\ = ( mult1(45) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult1(45),
	combout => \f_times_sin[21]~feeder_combout\);

-- Location: FF_X31_Y4_N23
\f_times_sin[21]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_sin[21]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(21));

-- Location: LABCELL_X29_Y1_N33
\f_times_cos[20]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[20]~feeder_combout\ = ( mult2(44) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(44),
	combout => \f_times_cos[20]~feeder_combout\);

-- Location: FF_X29_Y1_N35
\f_times_cos[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[20]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(20));

-- Location: FF_X28_Y1_N32
\sin_next[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~81_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(20));

-- Location: LABCELL_X31_Y4_N24
\f_times_sin[20]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_sin[20]~feeder_combout\ = ( mult1(44) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult1(44),
	combout => \f_times_sin[20]~feeder_combout\);

-- Location: FF_X31_Y4_N25
\f_times_sin[20]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_sin[20]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(20));

-- Location: FF_X29_Y1_N26
\f_times_cos[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult2(43),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(19));

-- Location: FF_X28_Y1_N29
\sin_next[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~77_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(19));

-- Location: LABCELL_X31_Y4_N42
\f_times_sin[19]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_sin[19]~feeder_combout\ = ( mult1(43) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult1(43),
	combout => \f_times_sin[19]~feeder_combout\);

-- Location: FF_X31_Y4_N44
\f_times_sin[19]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_sin[19]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(19));

-- Location: LABCELL_X29_Y1_N9
\f_times_cos[18]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[18]~feeder_combout\ = ( mult2(42) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(42),
	combout => \f_times_cos[18]~feeder_combout\);

-- Location: FF_X29_Y1_N11
\f_times_cos[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[18]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(18));

-- Location: FF_X28_Y1_N26
\sin_next[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~73_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(18));

-- Location: LABCELL_X31_Y4_N39
\f_times_sin[18]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_sin[18]~feeder_combout\ = ( mult1(42) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult1(42),
	combout => \f_times_sin[18]~feeder_combout\);

-- Location: FF_X31_Y4_N41
\f_times_sin[18]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_sin[18]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(18));

-- Location: FF_X29_Y1_N5
\f_times_cos[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult2(41),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(17));

-- Location: FF_X28_Y1_N23
\sin_next[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~69_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(17));

-- Location: LABCELL_X30_Y2_N27
\f_times_sin[17]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_sin[17]~feeder_combout\ = ( mult1(41) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult1(41),
	combout => \f_times_sin[17]~feeder_combout\);

-- Location: FF_X30_Y2_N28
\f_times_sin[17]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_sin[17]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(17));

-- Location: LABCELL_X29_Y1_N57
\f_times_cos[16]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[16]~feeder_combout\ = ( mult2(40) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(40),
	combout => \f_times_cos[16]~feeder_combout\);

-- Location: FF_X29_Y1_N59
\f_times_cos[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[16]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(16));

-- Location: FF_X28_Y1_N20
\sin_next[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~65_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(16));

-- Location: FF_X31_Y4_N10
\f_times_sin[16]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult1(40),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(16));

-- Location: LABCELL_X27_Y1_N15
\f_times_cos[15]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[15]~feeder_combout\ = ( mult2(39) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(39),
	combout => \f_times_cos[15]~feeder_combout\);

-- Location: FF_X27_Y1_N16
\f_times_cos[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[15]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(15));

-- Location: FF_X28_Y1_N16
\sin_next[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~61_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(15));

-- Location: FF_X30_Y2_N34
\f_times_sin[15]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult1(39),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(15));

-- Location: LABCELL_X29_Y1_N36
\f_times_cos[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[14]~feeder_combout\ = ( mult2(38) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(38),
	combout => \f_times_cos[14]~feeder_combout\);

-- Location: FF_X29_Y1_N38
\f_times_cos[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[14]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(14));

-- Location: FF_X28_Y1_N14
\sin_next[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~57_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(14));

-- Location: LABCELL_X31_Y4_N12
\f_times_sin[14]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_sin[14]~feeder_combout\ = ( mult1(38) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult1(38),
	combout => \f_times_sin[14]~feeder_combout\);

-- Location: FF_X31_Y4_N14
\f_times_sin[14]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_sin[14]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(14));

-- Location: FF_X29_Y1_N20
\f_times_cos[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult2(37),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(13));

-- Location: FF_X28_Y1_N11
\sin_next[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~53_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(13));

-- Location: LABCELL_X30_Y2_N48
\f_times_sin[13]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_sin[13]~feeder_combout\ = ( mult1(37) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult1(37),
	combout => \f_times_sin[13]~feeder_combout\);

-- Location: FF_X30_Y2_N49
\f_times_sin[13]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_sin[13]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(13));

-- Location: LABCELL_X29_Y1_N15
\f_times_cos[12]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[12]~feeder_combout\ = ( mult2(36) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(36),
	combout => \f_times_cos[12]~feeder_combout\);

-- Location: FF_X29_Y1_N17
\f_times_cos[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[12]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(12));

-- Location: FF_X28_Y1_N8
\sin_next[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~49_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(12));

-- Location: FF_X30_Y2_N58
\f_times_sin[12]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult1(36),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(12));

-- Location: LABCELL_X29_Y1_N42
\f_times_cos[11]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[11]~feeder_combout\ = ( mult2(35) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(35),
	combout => \f_times_cos[11]~feeder_combout\);

-- Location: FF_X29_Y1_N44
\f_times_cos[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[11]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(11));

-- Location: FF_X28_Y1_N5
\sin_next[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~45_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(11));

-- Location: LABCELL_X30_Y2_N24
\f_times_sin[11]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_sin[11]~feeder_combout\ = ( mult1(35) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult1(35),
	combout => \f_times_sin[11]~feeder_combout\);

-- Location: FF_X30_Y2_N25
\f_times_sin[11]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_sin[11]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(11));

-- Location: LABCELL_X29_Y1_N51
\f_times_cos[10]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[10]~feeder_combout\ = ( mult2(34) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(34),
	combout => \f_times_cos[10]~feeder_combout\);

-- Location: FF_X29_Y1_N53
\f_times_cos[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[10]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(10));

-- Location: FF_X28_Y1_N2
\sin_next[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~41_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(10));

-- Location: FF_X30_Y2_N7
\f_times_sin[10]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult1(34),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(10));

-- Location: FF_X28_Y2_N26
\f_times_cos[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult2(33),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(9));

-- Location: FF_X28_Y2_N29
\sin_next[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~37_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(9));

-- Location: LABCELL_X30_Y3_N18
\f_times_sin[9]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_sin[9]~feeder_combout\ = ( mult1(33) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult1(33),
	combout => \f_times_sin[9]~feeder_combout\);

-- Location: FF_X30_Y3_N19
\f_times_sin[9]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_sin[9]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(9));

-- Location: FF_X28_Y2_N20
\f_times_cos[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult2(32),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(8));

-- Location: FF_X28_Y2_N25
\sin_next[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~33_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(8));

-- Location: FF_X31_Y3_N35
\f_times_sin[8]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult1(32),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(8));

-- Location: FF_X28_Y2_N43
\f_times_cos[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult2(31),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(7));

-- Location: FF_X28_Y2_N23
\sin_next[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~29_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(7));

-- Location: FF_X31_Y3_N50
\f_times_sin[7]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult1(31),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(7));

-- Location: MLABCELL_X28_Y2_N45
\f_times_cos[6]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[6]~feeder_combout\ = ( mult2(30) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(30),
	combout => \f_times_cos[6]~feeder_combout\);

-- Location: FF_X28_Y2_N46
\f_times_cos[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[6]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(6));

-- Location: FF_X28_Y2_N19
\sin_next[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~25_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(6));

-- Location: FF_X31_Y3_N43
\f_times_sin[6]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult1(30),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(6));

-- Location: LABCELL_X29_Y2_N21
\f_times_cos[5]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[5]~feeder_combout\ = ( mult2(29) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(29),
	combout => \f_times_cos[5]~feeder_combout\);

-- Location: FF_X29_Y2_N23
\f_times_cos[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[5]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(5));

-- Location: FF_X28_Y2_N17
\sin_next[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~21_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(5));

-- Location: FF_X31_Y3_N59
\f_times_sin[5]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult1(29),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(5));

-- Location: FF_X29_Y2_N29
\f_times_cos[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult2(28),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(4));

-- Location: FF_X28_Y2_N14
\sin_next[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~17_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(4));

-- Location: FF_X31_Y3_N47
\f_times_sin[4]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult1(28),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(4));

-- Location: LABCELL_X29_Y2_N12
\f_times_cos[3]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[3]~feeder_combout\ = ( mult2(27) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(27),
	combout => \f_times_cos[3]~feeder_combout\);

-- Location: FF_X29_Y2_N14
\f_times_cos[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[3]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(3));

-- Location: FF_X28_Y2_N11
\sin_next[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~13_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(3));

-- Location: FF_X31_Y3_N52
\f_times_sin[3]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult1(27),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(3));

-- Location: FF_X28_Y2_N47
\f_times_cos[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult2(26),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(2));

-- Location: FF_X28_Y2_N8
\sin_next[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~9_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(2));

-- Location: FF_X31_Y3_N56
\f_times_sin[2]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult1(26),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(2));

-- Location: MLABCELL_X28_Y2_N42
\f_times_cos[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_cos[1]~feeder_combout\ = ( mult2(25) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult2(25),
	combout => \f_times_cos[1]~feeder_combout\);

-- Location: FF_X28_Y2_N44
\f_times_cos[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_cos[1]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(1));

-- Location: FF_X28_Y2_N5
\sin_next[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~5_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(1));

-- Location: LABCELL_X30_Y3_N42
\f_times_sin[1]~feeder\ : cyclonev_lcell_comb
-- Equation(s):
-- \f_times_sin[1]~feeder_combout\ = ( mult1(25) )

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000011111111111111111111111111111111",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	dataf => ALT_INV_mult1(25),
	combout => \f_times_sin[1]~feeder_combout\);

-- Location: FF_X30_Y3_N43
\f_times_sin[1]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \f_times_sin[1]~feeder_combout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(1));

-- Location: FF_X29_Y2_N8
\f_times_cos[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult2(24),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_cos(0));

-- Location: FF_X28_Y2_N2
\sin_next[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \Add1~1_sumout\,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => sin_next(0));

-- Location: FF_X31_Y3_N38
\f_times_sin[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => mult1(24),
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => f_times_sin(0));

-- Location: FF_X30_Y3_N34
\cos_next[0]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => \Add0~1_sumout\,
	sload => VCC,
	ena => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \cos_next[0]~_Duplicate_1_q\);

-- Location: LABCELL_X31_Y3_N21
\cos_reg[0]~0\ : cyclonev_lcell_comb
-- Equation(s):
-- \cos_reg[0]~0_combout\ = !\cos_next[0]~_Duplicate_1_q\

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "1111111100000000111111110000000011111111000000001111111100000000",
	shared_arith => "off")
-- pragma translate_on
PORT MAP (
	datad => \ALT_INV_cos_next[0]~_Duplicate_1_q\,
	combout => \cos_reg[0]~0_combout\);

-- Location: FF_X31_Y3_N23
\cos_reg[0]\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \cos_reg[0]~0_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => cos_reg(0));

-- Location: FF_X28_Y2_N41
\sin_reg[1]~_Duplicate_1DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(1),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[1]~_Duplicate_1DUPLICATE_q\);

-- Location: FF_X28_Y2_N31
\sin_reg[3]~_Duplicate_1DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[3]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[3]~_Duplicate_1DUPLICATE_q\);

-- Location: FF_X28_Y2_N37
\sin_reg[5]~_Duplicate_1DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(5),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[5]~_Duplicate_1DUPLICATE_q\);

-- Location: FF_X28_Y2_N58
\sin_reg[8]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[8]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[8]~_Duplicate_1_q\);

-- Location: FF_X28_Y1_N58
\sin_reg[10]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(10),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[10]~_Duplicate_1_q\);

-- Location: FF_X28_Y1_N46
\sin_reg[12]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[12]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[12]~_Duplicate_1_q\);

-- Location: FF_X28_Y1_N52
\sin_reg[13]~_Duplicate_1DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	asdata => sin_next(13),
	clrn => \ALT_INV_RESET~input_o\,
	sload => VCC,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[13]~_Duplicate_1DUPLICATE_q\);

-- Location: FF_X28_Y1_N43
\sin_reg[15]~_Duplicate_1DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[15]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[15]~_Duplicate_1DUPLICATE_q\);

-- Location: FF_X27_Y1_N38
\sin_reg[20]~_Duplicate_1DUPLICATE\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[20]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[20]~_Duplicate_1DUPLICATE_q\);

-- Location: FF_X27_Y1_N59
\sin_reg[21]~_Duplicate_1\ : dffeas
-- pragma translate_off
GENERIC MAP (
	is_wysiwyg => "true",
	power_up => "low")
-- pragma translate_on
PORT MAP (
	clk => \CLK~inputCLKENA0_outclk\,
	d => \sin_reg[21]~_Duplicate_1feeder_combout\,
	clrn => \ALT_INV_RESET~input_o\,
	devclrn => ww_devclrn,
	devpor => ww_devpor,
	q => \sin_reg[21]~_Duplicate_1_q\);

-- Location: LABCELL_X22_Y24_N0
\~QUARTUS_CREATED_GND~I\ : cyclonev_lcell_comb
-- Equation(s):

-- pragma translate_off
GENERIC MAP (
	extended_lut => "off",
	lut_mask => "0000000000000000000000000000000000000000000000000000000000000000",
	shared_arith => "off")
-- pragma translate_on
;
END structure;


