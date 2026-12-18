%%
%17-JULY-2021
%Task:
%Choosing cutoff/# of modes
%Split data into90%-10% snapshots
%perform DMD only on the 90% of snapshots.
%Create low rank model and estimate the behaviour of the last 10% snapshots
%

%%
%Loading the data
folder = '..\'; 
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
X=[S;(V_S);(U_S)];

%%
%reshape each snapshot with three parameters into columns
X=reshape(X,[],144);
%%
%split data into 90% and 10%
[n,m]=size(X);
t_cut=round(m*0.9);
X1=X(:,1:t_cut);
X2=X(:,t_cut+1:end);
%%
%method2: Method told by Sathsara for dimension reduction



dt=1;

t_test=t_cut+1:144;
%t_test = 1:100;
%t_test=1:10;

DataMatrix=X1;
Test_DataMatrix = X(:,t_test);


[n1,m1]=size(DataMatrix);
[n2,m2]=size(Test_DataMatrix);

A={};
Error = nan(1,m1-1);

for i=1:m1-1
    
rom_dim=i;
out2 = dmd( DataMatrix, dt, rom_dim,...
        'dmd_type', 'exact',...
        'sortby','initcond',...
        'normalize',true);

%Continuous time DMD eigenvalue(Omega)
Omega2=out2.omega;
Phi2=out2.Phi;
b2=out2.b;




comp_X2=(Phi2.*transpose(b2))*exp(Omega2*t_test);
A{1,i}=comp_X2;
Error(i)=norm(Test_DataMatrix-comp_X2,'fro')/norm(Test_DataMatrix,'fro');
end

%%

s=svd(DataMatrix,"econ");
sigma=s;

min_Error_index=1;
min_Error =Error(min_Error_index);
for i=2:length(Error)
        if sum(sigma(1:i).^2)/sum(sigma.^2) >0.9
                if Error(i)< min_Error
                    min_Error=Error(i);
                    min_Error_index=i;
                end
        end
end


%%

figure;
subplot(2,1,1);
plot(1:t_cut-1,Error,'b',...
    'Marker','.');
hold on;
plot(min_Error_index,min_Error,'r*');
hold off;
xlabel('r',...
    'interpreter','latex',...
    'FontWeight','normal',...
    'FontSize',12);
ylabel('$\frac{|| X_{data}- X_{DMD}||_{F}}{ X_{data}}$',...
     'interpreter','latex',...
    'FontWeight','normal',...
    'FontSize',12)
title('$|| X_{data}- X_{DMD}||_{F}$ at each $r$',...
    'interpreter','latex',...
    'FontWeight','normal',...
    'FontSize',12)


subplot(2,1,2);

plot(cumsum(sigma.^2)/sum(sigma.^2),'*');
hold on;
yline(0.9);
xlabel('index',...
     'interpreter','latex',...
    'FontWeight','normal',...
    'FontSize',12);
ylabel('Cumulative $\frac{\sum_{n=1}^{i}\sigma_{n}^{2}}{\sum_{n=1}^{129}\sigma_{n}^{2}}$',...
     'interpreter','latex',...
    'FontWeight','normal',...
    'FontSize',12);
 hold off;
 %%
clear  s ;
%clear b2 Omega2 Phi2 out2 time_dynamics DMD_DataMatrix ;
%%
%Visualization of output

%Data matrix, DMD_data matrix, data matrix-DMD_data matrix




for i=13:80
      
      filename = sprintf('Output2 of real and DMD data vs reduction dim %d .gif',i);
     
      X_real=X(:,t_test);
      X_real=reshape(X_real(1:190*96,:),190,96,[]);
      
      X_comp=A{1,i};     
      X_comp=reshape(X_comp(1:190*96,:),190,96,[]);
      X_comp=real(X_comp);
      
      X_error=X_real-X_comp;
      
      h = figure;
      axis tight manual % this ensures that getframe() returns a consistent size
      
      for j=1:m2
    
      
          subplot(2,2,1);
          pcolor(lon,lat,X_real(:,:,j));shading interp;
          title(['$X_{real}$ at time: ',num2str(j),'of Reduction dim : ',num2str(i)],...
            'interpreter','latex',...
            'FontWeight','normal',...
            'FontSize',10);
        
          subplot(2,2,2);
          pcolor(lon,lat,X_comp(:,:,j));shading interp;
          title(['$X_{DMD}$ at time: ',num2str(j),'of Reduction dim : ',num2str(i)],...
            'interpreter','latex',...
            'FontWeight','normal',...
            'FontSize',10);
        
          subplot(2,2,3);
          pcolor(lon,lat,X_error(:,:,j));shading interp;
          title(['$X_{real}-X_{DMD}$ at time:',num2str(j),'of Reduction dim : ',num2str(i)],...
            'interpreter','latex',...
            'FontWeight','normal',...
            'FontSize',10)

        
        hold on;
          % Capture the plot as an image 
          frame = getframe(h); 
          im = frame2im(frame); 
          [imind,cm] = rgb2ind(im,256); 
          % Write to the GIF File 
          if j == 1 
              imwrite(imind,cm,filename,'gif', 'Loopcount',inf); 
          else 
              imwrite(imind,cm,filename,'gif','WriteMode','append'); 
          end
      end

      hold off;
end     
