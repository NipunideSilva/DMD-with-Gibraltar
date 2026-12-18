%12-July-2021

%Task:
%1. Compare both techniques told by Sathsara and written in the book in Chapter8
%2. Confirm chosen modes are static when reduction dimension changing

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

%%
%Finding the reduction dimension

%method1:DMD book_chapter8 optimal threshold technique for size(nxm) data
%matrix. 
%function file from http://purl.stanford.edu/vg705qn9070 was used.


[u,s,v] = svd(X,'econ'); % SVD matrix
beta = size (X,2)/size(X,1); % aspect ratio of matrix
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
title('Data matrix :X');


red_dim=max(find(sigma >tau))-1

%% 
%checking how discrete eigen values differ when reduction dimension change
Eig_values=zeros(red_dim);
 h = figure;
DataMatrix=X;
dt=1;
for i=1:red_dim
rom_dim=i;
out = dmd( DataMatrix, dt, rom_dim,...
        'dmd_type', 'exact',...
        'sortby','initcond',...
        'normalize',true);

%Discrete time DMD eigenvalues(lamda)
Lamda=out.lambda;
Eig_values(1:i,i)=Lamda;

axis tight manual % this ensures that getframe() returns a consistent size
filename = 'Eigen values vs Reduction Dimension.gif';



theta=0:0.0001:2*pi;
plot(cos(theta),sin(theta),'--');
hold on;
scatter(real(Lamda),imag(Lamda),abs(Lamda)*100);

title(['M1:Discrete time eigen values for Reduction dimension: ',num2str(rom_dim)])

  
    
      % Capture the plot as an image 
      frame = getframe(h); 
      im = frame2im(frame); 
      [imind,cm] = rgb2ind(im,256); 
      % Write to the GIF File 
      if i == 1 
          imwrite(imind,cm,filename,'gif', 'Loopcount',inf); 
      else 
          imwrite(imind,cm,filename,'gif','WriteMode','append'); 
      end 
end

%%
%Change of each eigen values in different reduction dimension
[m,n]=size(Eig_values);


for i=1:m
     figure;

       
        theta=0:0.0001:2*pi;
        plot(cos(theta),sin(theta),'--');
        hold on;
        x=real(Eig_values(i,i:end));
        y=imag(Eig_values(i,i:end));
        p=scatter(real(Eig_values(i,i:end)),imag(Eig_values(i,i:end)),abs(Eig_values(i,i:end))*100);
        
        
        k=i:m;
        txtarray = strseq('dim:',k) ; 
        text(x+0.1,y+0.1,txtarray);
        title(['Mode: ',num2str(i),' when reduction dim from ', num2str(i), ' to ',num2str(m)]);
        
hold off;
saveas(p,sprintf('mode_%d_eig_for_diffrent_dim_reduct.jpg',i));
end


%%
% %method2:method told by for dimension reduction
% DataMatrix=X;
% dt=1;
% rom_dim=143;
% out2 = dmd( DataMatrix, dt, rom_dim,...
%         'dmd_type', 'exact',...
%         'sortby','initcond',...
%         'normalize',true);
% 
% %Continuous time DMD eigenvalue(Omega)
% Omega2=out2.omega;
% Phi2=out2.Phi;
% b2=out2.b;
% %%
% %time dynamicst damp by b
% t=(0:dt:143);
% time_dynamics = b2.*exp(Omega2*t);
% 
% %DMD approximation for data matrix
% DMD_DataMatrix=abs(Phi2*time_dynamics);
% 
% %Error=norm(DataMatrix-DMD_DataMatrix,'fro')./norm(DataMatrix,'fro');
% Error=vecnorm(DataMatrix-DMD_DataMatrix);
% 
% 
% 
% [u,s,v]=svd(DataMatrix,"econ");
% DiagS=diag(s);
% 
% 
% 
% % selecting the index of reduction dynamics without using eyeball search.
% 
% min_Error_index=1;
% min_Error =Error(min_Error_index);
% for i=2:length(Error)
%         if sum(DiagS(1:i))/sum(diag(s))> 0.9
%                 if Error(i)< min_Error
%                     min_Error=Error(i);
%                     min_Error_index=i;
%                 end
%         end
% end
% 
% 
% figure;
% subplot(2,1,1);
% plot(t,Error,'b',min_Error_index,min_Error,'r*');
% xlabel('index');
% ylabel('data matrix - time dynamics')
% title('norm 2 error of data and time dynamics');
% 
% subplot(2,1,2);
% plot(cumsum(diag(s))/sum(diag(s)),'*');
% hold on;
% yline(0.9);
% xlabel('index');
% ylabel('normalized cumulative singular values')
%  hold off;
% clear u s v;
% clear b2 Omega2 Phi2 out2 time_dynamics DMD_DataMatrix Error;
% 
% reducted_dim=min_Error_index;

  
%%
%method2: Method told by Sathsara for dimension reduction
DataMatrix=X;
dt=1;


for i=1:143
    
rom_dim=i;
out2 = dmd( DataMatrix, dt, rom_dim,...
        'dmd_type', 'exact',...
        'sortby','initcond',...
        'normalize',true);

%Continuous time DMD eigenvalue(Omega)
Omega2=out2.omega;
Phi2=out2.Phi;
b2=out2.b;

%time dynamicst damp by b
t=(0:dt:143);
time_dynamics = b2.*exp(Omega2*t);

%DMD approximation for data matrix
DMD_DataMatrix=abs(Phi2*time_dynamics);

Error(i)=norm(DataMatrix-DMD_DataMatrix,'fro')./norm(DataMatrix,'fro');


end

[u,s,v]=svd(DataMatrix,"econ");
DiagS=diag(s);

min_Error_index=1;
min_Error =Error(min_Error_index);
for i=2:length(Error)
        if sum(DiagS(1:i))/sum(diag(s))> 0.9
                if Error(i)< min_Error
                    min_Error=Error(i);
                    min_Error_index=i;
                end
        end
end




figure;
subplot(2,1,1);
plot(1:143,Error,'b',min_Error_index,min_Error,'r*');
xlabel('index');
ylabel('data matrix - time dynamics')
title('Norm frobinious error of data matrix and DMD data matrix calcuted at each reduction dimesnsion ');

subplot(2,1,2);
plot(cumsum(diag(s))/sum(diag(s)),'*');
hold on;
yline(0.9);
xlabel('index');
ylabel('normalized cumulative singular values')
 hold off;
clear u s v;
clear b2 Omega2 Phi2 out2 time_dynamics DMD_DataMatrix ;




%%

