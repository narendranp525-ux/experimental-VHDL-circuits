library ieee ;
use ieee.std_logic_1164.all;
use ieee.numeric_std.all;

ENTITY PATTERN_DET is 
port (
X ,CLK ,R : in std_logic ;
Y : out std_logic 

);

end ENTITY ;

architecture behaviour of PATTERN_DET is 

type state_type is (s1,s2,s3,s4,s5);
signal next_stage ,present_stage : state_type ;
begin 

process (R,CLK)
begin 

			if (R = '1')then 
			    present_stage <= s1 ;
			elsif (rising_edge(CLK))then
	            present_stage <= next_stage;
            end if ;
end process;
process (present_stage,X)
begin
case present_stage is 
		
		when   s1 =>   
		       if( X = '1') then
			    next_stage <= s2 ;
				elsif (X = '0') then
				next_stage <= s1 ;
			end if ;
		
		when  s2 => 
				if (X = '1')then
				next_stage <= s3 ;
				elsif (X = '0')then 
				next_stage <= s1;
			end if ;
		
		when  s3 => 
				if (X = '0')then
				next_stage <= s4 ;
				elsif (X = '1')then
				next_stage <= s1 ;
			end if ;
			
		when s4 => 
		        if (X = '0')then
				next_stage <= s5 ;
				elsif (X = '1')then
				next_stage <= s1 ;
		    end if ;
		when s5 => 
		        if (X = '1')then
				next_stage <= s2 ;   
				elsif (X ='0')then
				next_stage <= s1;
			end if ;
			
	end case ;
  end process ;
Y <= '1' when present_stage = s5 and X ='1' else 
     '0';
end architecture ;			    
				    