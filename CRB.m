function y = CRB(p)
    [~,y1] = FischerPSF(1,4,p(1),p(2));
    y = 1/y1(end);
end
