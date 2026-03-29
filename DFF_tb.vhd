library ieee ;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

entity dff_tb is 
end entity ;

architecture sim of dff_tb is

component DFF is 
port(
D : in std_logic ;
Q : out std_logic ;
clk : in std_logic
);
end component ;

signal Qtb,Dtb,clktb :std_logic ;


begin

dut : DFF port map (

D => Dtb,
Q => Qtb,
clk => clktb 


);

clk_proc :process 
begin
while true loop
clktb <= '0' ;
wait for 5 ns ;
clktb <= '1' ;
wait for 5 ns ;

end loop ;
end process;


stim_proc : process
begin 

Dtb <= '1' ;
wait for 7 ns ;

Dtb <= '0' ;
wait for 7 ns ;

Dtb <= '0' ;
wait for 7 ns ;

Dtb <= '1' ;
wait for 7 ns ;

Dtb <= '1' ;
wait for 7 ns ;

wait ;

end process ;

end architecture ;