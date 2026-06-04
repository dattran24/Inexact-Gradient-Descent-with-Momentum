function g=fordif(f,x,delta)
    n=length(x);
    I=eye(n);
    g=[];
    fx=f(x);
    for i=1:n
        ei=I(:,i);
        g=[g;f(x+delta*ei)-fx];
    end
    g=g/delta;
end