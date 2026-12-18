%
%
%
%

%%
%Loading the data
folder = 'D:\Research\Gibralta'; 
Mat_File = fullfile(folder,  'Surface_Data.mat');
if ~exist(Mat_File, 'file')
  message = sprintf('%s does not exist', Mat_File);
  uiwait(warndlg(message));
else
 load(Mat_File);
end


%%

%speed from direction veloities
S=sqrt(V_S.^2+U_S.^2); 
X=[S;(V_S)/sqrt(2);(U_S)/sqrt(2)];


%%
%reshape each snapshot with three parameters into columns
X=reshape(X,[570*96,144]);
X1=reshape(S,[190*96,144]);
X2=reshape(U_S,[190*96,144]);
X3=reshape(V_S,[190*96,144]);


%%
%Finding the reduction dimension

%method1:DMD book_chapter8 optimal threshold technique for size(nxm) data
%matrix. 
%function file from http://purl.stanford.edu/vg705qn9070 was used.

A={X,X1,X2,X3};
for i=1:4

[u,s,v] = svd(A{1,i},'econ'); % SVD matrix
beta = size (X1,2)/size(X1,1); % aspect ratio of matrix
sigma = diag(s); % extract singular values
% optimal threshold tau
tau = optimal_SVHT_coef(beta ,0)*median(sigma);
figure;
semilogy(sigma ,'k-o','LineWidth',1.2)
hold on
semilogy(sigma(sigma >tau),'ro','LineWidth',1.2)
xlabel('r:possibilities for reduction dimension');
ylabel('\tau(r) optimal singular value threshold');
hold off;
legend('singular values','singular values \geq \tau');
title(['Data matrix :X',num2str(i-1)]);

red_dim(i)=max(find(sigma >tau))-1;
end
red_dim

%% 
%Sathsara showed me the way to use DMD function
DataMatrix=X;
dt=1;
rom_dim=min(red_dim);
out = dmd( DataMatrix, dt, rom_dim,...
        'dmd_type', 'exact',...
        'sortby','initcond',...
        'normalize',true);
        
       
%%
%Discrete time DMD eigenvalues(lamda)
Lamda=out.lambda;

%Continuous time DMD eigenvalue(Omega)
Omega=out.omega;

%contribution of the mode 
B=out.b;

%DMD mode vector(Phi)
Phi=out.Phi;
%time-average of L2 norm of mode(MeanL2Norm)
MeanL2Norm=out.meanL2norm;
%%

figure;
theta=0:0.0001:2*pi;
plot(cos(theta),sin(theta),'--');
hold on;
scatter(real(Lamda),imag(Lamda),abs(Lamda)*100);

title('Discrete time eigen values')
%%

[Ur,Sr,Vr]=svd(Phi,0);

Vr=[Vr;zeros(88,55)];
%%
setappdata(0,'Variable1',Ur);  % In your script file.
setappdata(0,'Variable2',Vr) ;

out2 = dmd2( DataMatrix, dt, rom_dim,...
        'dmd_type', 'exact',...
        'sortby','initcond',...
        'normalize',true);
%%        
%Discrete time DMD eigenvalues(lamda)
Lamda2=out2.lambda;

scatter(real(Lamda2),imag(Lamda2),abs(Lamda2)*100,'blue');
hold off;
legend('Unit circle','X','svd on \phi');