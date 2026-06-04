function test_leastsquare(size,noise_level)
%% Test Derivative-free methods for least-square problems

%% DFC = Derivative-Free method with Constant step-size
clc;
rng('default');
n=size;
A=randn(n,n);
b=randn(n,1);
L=2*norm(A'*A);
f=@(x) norm(A*x-b)^2;
x_init=zeros(n,1);

fnoisy=@(x)f(x)+noise_level*randn(1);
maxcount=200*n;
minfval=0;

%% Forward-difference
[x,funallDFC,countallDFC]=DFC(fnoisy,'fordif',maxcount,x_init,0.1,L); % DFC method with automatically and manually controlled error
[x,cenfunallDFC,cencountallDFC]=DFC(fnoisy,'cendif',maxcount,x_init,0.1,L); % DFC method with automatically and manually controlled error
[x,funallDFCn,countallDFCn]=DFCn(fnoisy,'fordif',maxcount,x_init,0.1,L); % DFCn
[x,cenfunallDFCn,cencountallDFCn]=DFCn(fnoisy,'cendif',maxcount,x_init,0.1,L); % DFCn 
[x,funallDFCp,countallDFCp]=DFCp(fnoisy,'fordif',maxcount,x_init,0.1,L); % DFCp
[x,cenfunallDFCp,cencountallDFCp]=DFCp(fnoisy,'cendif',maxcount,x_init,0.1,L); % DFCn 

%% Plotting total funval
startIndex = round(0.4 * numel(funallDFC)) + 1;

plot(countallDFC,funallDFC-minfval,'-g','LineWidth',2);
hold on;
plot(cencountallDFC,cenfunallDFC-minfval,'-r','LineWidth',2);
hold on;
plot(countallDFCn,funallDFCn-minfval,'-c','LineWidth',2);
hold on;
plot(cencountallDFCn,cenfunallDFCn-minfval,'-k','LineWidth',2);
hold on;
plot(countallDFCp,funallDFCp-minfval,'-m','LineWidth',2);
hold on;
plot(cencountallDFCp,cenfunallDFCp-minfval,'-b','LineWidth',2);
hold off;
legend('DFC-fordif','DFC-cendif','DFCn-fordif','DFCn-cendif','DFCp-fordif','DFCp-cendif')
%ylabel('number')
set(gca, 'YScale', 'log')
xlabel('Function evaluations')
str3title=sprintf('leastsquare n=%d,noise=%.0e',n,noise_level);
title(str3title);
ax3 = gca;
str3 = sprintf('Diagram/leastsquare n=%d,noise=%.0e.jpg',n,noise_level);
exportgraphics(ax3,str3);

%% Save file
    tit=sprintf('L%d  noise:%.0e',n,noise_level);
    path=sprintf('Result/Least %.0e  n=%d',noise_level,n);
    strsavefig=sprintf('plt.savefig("Least_%.0e_%d.png")\n',noise_level,n);
    strdown=sprintf('files.download("Least_%.0e_%d.png")\n',noise_level,n); 
    strfile=sprintf('%s.txt',path);
    fileID=fopen(strfile,'w'); 
    fprintf(fileID,'import matplotlib.pyplot as plt\n');
    fprintf(fileID,'from google.colab import files\n');
    fprintf(fileID,'plt.title("%s")\n',tit);
    fprintf(fileID,'fval=%g\n',minfval);

        fprintf(fileID,'#-------------DFC---------------------\n');
    fprintf(fileID,'funallDFC=[');
    fprintf(fileID,'%g,',funallDFC);
    fprintf(fileID,']\n');
    fprintf(fileID,'countallDFC=[');
    fprintf(fileID,'%g,',countallDFC);  
    fprintf(fileID,']\n');
    
    fprintf(fileID,'#-------------cenDFC---------------------\n');
    fprintf(fileID,'cenfunallDFC=[');
    fprintf(fileID,'%g,',cenfunallDFC);
    fprintf(fileID,']\n');
    fprintf(fileID,'cencountallDFC=[');
    fprintf(fileID,'%g,',cencountallDFC);  
    fprintf(fileID,']\n');

    fprintf(fileID,'#-------------DFCn---------------------\n');
    fprintf(fileID,'funallDFCn=[');
    fprintf(fileID,'%g,',funallDFCn);
    fprintf(fileID,']\n');
    fprintf(fileID,'countallDFCn=[');
    fprintf(fileID,'%g,',countallDFCn);  
    fprintf(fileID,']\n');
    
    fprintf(fileID,'#-------------cenDFCn---------------------\n');
    fprintf(fileID,'cenfunallDFCn=[');
    fprintf(fileID,'%g,',cenfunallDFCn);
    fprintf(fileID,']\n');
    fprintf(fileID,'cencountallDFCn=[');
    fprintf(fileID,'%g,',cencountallDFCn);  
    fprintf(fileID,']\n');
    
    fprintf(fileID,'#-------------DFCp---------------------\n');
    fprintf(fileID,'funallDFCp=[');
    fprintf(fileID,'%g,',funallDFCp);
    fprintf(fileID,']\n');
    fprintf(fileID,'countallDFCp=[');
    fprintf(fileID,'%g,',countallDFCp);  
    fprintf(fileID,']\n');

    fprintf(fileID,'#-------------cenDFCp---------------------\n');
    fprintf(fileID,'cenfunallDFCp=[');
    fprintf(fileID,'%g,',cenfunallDFCp);
    fprintf(fileID,']\n');
    fprintf(fileID,'cencountallDFCp=[');
    fprintf(fileID,'%g,',cencountallDFCp);  
    fprintf(fileID,']\n');

    
    fprintf(fileID,'plt.plot(countallDFC,funallDFC, linestyle="solid", marker=".",label="DFC-fordif")\n');
    fprintf(fileID,'plt.plot(cencountallDFC,cenfunallDFC, linestyle="solid", marker=".",label="DFC-cendif")\n');
    fprintf(fileID,'plt.plot(countallDFCn,funallDFCn, linestyle="solid", marker=".",label="DFCn-fordif")\n');
    fprintf(fileID,'plt.plot(cencountallDFCn,cenfunallDFCn, linestyle="solid", marker=".",label="DFCn-cendif")\n');
    fprintf(fileID,'plt.plot(countallDFCp,funallDFCp, linestyle="solid", marker=".",label="DFCp-fordif")\n');
    fprintf(fileID,'plt.plot(cencountallDFCp,cenfunallDFCp, linestyle="solid", marker=".",label="DFCp-cendif")\n');
    fprintf(fileID,'plt.yscale("log")\n');
    fprintf(fileID,'plt.ylabel("Function value")\n');
    fprintf(fileID,'plt.xlabel("Number of function evaluations")\n');
    fprintf(fileID,'plt.legend()\n');
    fprintf(fileID,strsavefig);
    fprintf(fileID,'plt.show()\n');
 end