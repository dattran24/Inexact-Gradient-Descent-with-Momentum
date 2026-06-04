function val=student(A,b,x)
    val=0;
    q=A*x-b;
    for i=1:length(q)
        val=val+log(1+(q(i))^2);
    end
end