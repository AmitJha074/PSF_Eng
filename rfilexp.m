function y = rfilexp(f,p1,p2)
%Two bin phase mask - Edit this for more bins
   for i = 1:1:length(f)
       if f(i)>0
           y(i) = exp(1i*p1);
       elseif f(i)<0
           y(i) = exp(1i*p2);
       elseif f(i)==0
           y(i) = exp(1i*0);
       end
   end  
end
    
        
            
        
    