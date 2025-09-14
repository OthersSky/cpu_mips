@echo off
set xv_path=D:\\.Xilinx\\Vivado\\2014.4\\bin
call %xv_path%/xelab  -wto b3062d27469b48179216ff1c24fcc318 -m64 --debug typical --relax -L xil_defaultlib -L unisims_ver -L unimacro_ver -L secureip --snapshot mips_tb_behav xil_defaultlib.mips_tb xil_defaultlib.glbl -log elaborate.log
if "%errorlevel%"=="0" goto SUCCESS
if "%errorlevel%"=="1" goto END
:END
exit 1
:SUCCESS
exit 0
