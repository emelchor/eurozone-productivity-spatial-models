function replicar
% Reproduce Table 2 using the original two-regime estimator.
base=fileparts(fileparts(mfilename('fullpath')));
addpath(fullfile(base,'estimator'));
W=readmatrix(fullfile(base,'MATRICES','Matrices22 comas.xls'),'Sheet','VC2','Range','B2:W23','UseExcel',false);
assert(isequal(size(W),[22 22]) && all(isfinite(W(:))) && all(sum(W,2)>0))
W=normw(W);
sheets={'TOTAL1','TOTAL2','TOTAL2','TOTAL3LN'};
cols={[6 9 10],[14 9 10],[13 9 10],[6 10 18 19 20]};
years=[2009 2009 2009 2005]; models=[2 3 3 2];
for k=1:4
 A=readmatrix(fullfile(base,'DATOS.xlsx'),'Sheet',sheets{k},'Range','A2:T441','UseExcel',false);
 A=A(A(:,2)>=years(k) & A(:,2)<=2018,:);
 T=2019-years(k);
 assert(isequal(A(:,1),repmat((1:22)',T,1)) && isequal(A(:,2),repelem((years(k):2018)',22)));
 y=A(:,4);d=A(:,8);X=A(:,cols{k});
 assert(all(isfinite([y d X]),'all') && all(ismember(d,[0 1])));
 if k==4, X=[X kron(eye(T),W)*X];end
 info=struct('fe',0,'lflag',1,'model',models(k));
 z=sarregime_panel(y,[d X],d,W,T,info);
 fprintf('M%d N=%d ll=%.6f R2=%.6f Rbar=%.6f sigma2=%.6f\n',k,z.nobs,z.lik,z.rsqr,z.rbar,z.sige);
 B=[z.beta(:);z.rho(:)];t=z.tstat(:);disp([B t(1:numel(B))]);
 writematrix([B t(1:numel(B))],fullfile(base,'logs',sprintf('modelo%d.csv',k)));
end
end
