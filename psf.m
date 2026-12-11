function p = psf(sig,x)
%
    dx = x(2)-x(1);
    a = (-1/4);
    b = 2*pi*sig^2; % sig -> PSF Width (for Gaussian)
    p = (b^a)*exp(a*((x.^2)/(sig^2))); %ASF Function Gaussian
    %p = sin(sig*pi*x)./(sig*pi*x); % for Sinc ASF
    p = p/sqrt(sum(dx*abs(p).^2));
end

