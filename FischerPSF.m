function [fl,y] = FischerPSF(sig,d1,p1,p2)
%
%sig = 1; %Width of the PSF (1 for simulation purpose)
N = 1;% Number of Photons (1 for simulation purpose)
x = ((-d1*sig):0.02:(d1*sig));% Spatial dimension
%
L = length(x);
dx = x(2)-x(1);
Fs = 1/dx;
f = (-L/2:L/2-1)*Fs*1/L;
dt = 0.02;
t = 0:dt:1;%Theta - Parameter of separation
fl = rfilexp(f,p1,p2); % phasemask 2 bin - Edit this function if you need more bins
%----------------------------------------------------%
for i = 1:1:length(t)
      f1(i,:) = psf(sig,x-(t(i)/2));
      f2(i,:) = psf(sig,x+(t(i)/2));
      f1(i,:) = f1(i,:)/sum(f1(i,:).*f1(i,:)*dx);
      f2(i,:) = f2(i,:)/sum(f2(i,:).*f2(i,:)*dx);
      %%Filter Defined Below - 
      [xx,f3] = iftran(f,fl);
      %
      f4(i,:) = conv(f1(i,:),(f3)); %Convolution step
      f44(i,:) = conv(f2(i,:),(f3)); %Convolution step
      f5(i,:) = (1/2)*((abs(f4(i,:)).^2)+(abs(f44(i,:)).^2));
      f6(i,:) = f5(i,:)/sum(f5(i,:)*((max(x)-min(x))/length(x)));
end
%
for i = 1:1:length(t)-1
    fsch = 0;
    for j = 1:1:length(f6(i,:))
        fsch = fsch + (((max(x)-min(x))/length(x)))*(1/f6(i,j))*((f6(i+1,j)-f6(i,j))*(1/dt))^2;
    end
    y(i) = (N/sig)*fsch;
end
%
end

      
      
      


