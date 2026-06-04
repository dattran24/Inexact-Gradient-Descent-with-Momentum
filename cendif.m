function g=cendif(f,x,delta)
    n=length(x);
    I=eye(n);
    g=[];
    for i=1:n
        ei=I(:,i);
        g=[g;f(x+delta*ei)-f(x-delta*ei)];
    end
    g=g/delta;
end