library ieee ;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity pattern_det_tb is 
end entity;

architecture dataflow of pattern_det_tb is 
component PATTERN_DET IS   --component declaration
port (

X ,CLK ,R : in std_logic ;
Y : out std_logic 

);

end component ;

signal X_tb ,CLK_tb ,R_tb,Y_tb : std_logic := '0' ;
constant time_period : time := 10 ns ;

begin

-- umit under test

uut : PATTERN_DET port map (

X => X_tb ,
CLK => CLK_tb,
R => R_tb ,
Y => Y_tb

);

clock_process : process  
begin 

--clock generation 

    CLK_tb <= '1' ;
	wait for  time_period/2 ;
	CLK_tb <= '0' ;
	wait for  time_period/2 ;

end process ;	

stimulus_process : process 
begin

-- reset process
 
R_tb  <= '1' ;
wait for  time_period ;

R_tb <= '0' ;
wait for  time_period ;

--input bit stream

X_tb <= '0'; 
wait for  time_period ;

X_tb <= '1' ;
wait for  time_period ;

X_tb <= '1'; 
wait for  time_period ;

X_tb <= '0' ;
wait for  time_period ;

X_tb <= '0' ;
wait for  time_period ;

X_tb <= '1' ;
wait for  time_period ;

wait ;

end process ;


end architecture ;
