function [x,fun_all,count_all]=DFCn(f,solver,maxcount,x_init,nu,L)
    k=1;
    delta=1;
    n=length(x_init);
    x=x_init;
    x_old=x;
    theta=0.5;
    if  strcmp(solver,'cendif')
        estimator=@(f,x,delta) cendif(f,x,delta);
    elseif strcmp(solver,'fordif')
        estimator=@(f,x,delta) fordif(f,x,delta);
    end
    fprintf('accelerated GDF with %s\n',solver);
    fprintf(' iter         fval         L        delta     count    \n');
    fprintf(' %d         %.4f     %.2e   %.2e \n',k,f(x),L,delta);
    fun_all=[];
    count_all=[];
    count=0;
    fun_all=[fun_all;f(x)];
    count_all=[count_all;0];
    while count<maxcount
        x_ex=x+0.9*(k/(k+3))*(x-x_old);
        x_old=x;
        g=estimator(f,x_ex,delta);
        if strcmp(solver,'fordif')
            count=count+n+1;
        elseif strcmp(solver,'cendif')
            count=count+2*n;
        end
        while nu*norm(g)<=0.5*L*sqrt(n)*delta
            delta=theta*delta;
            g=estimator(f,x_ex,delta);
            if strcmp(solver,'fordif')
                count=count+n+1;
            elseif strcmp(solver,'cendif')
                count=count+2*n;
            end
        end
        x=x_ex-(0.5/L)*g;
        fun_all=[fun_all;f(x)];
        if count>=maxcount
            count=maxcount;
        end
        count_all=[count_all;count];
        fprintf(' %d         %.4f     %.2e   %.2e       %.d      \n',k,f(x),L,delta,count);
        k=k+1;
    end
    fprintf(' %d         %.4f     %.2e   %.2e       %.d      \n',k,f(x),L,delta,count);
end