% Demo of model with spatial and time period fixed effects and two regimes
% written by: J.Paul Elhorst 2/2007
% University of Groningen Department of Economics 9700AV Groningen the Netherlands
% j.p.elhorst@rug.nl
% REFERENCES: 
% Elhorst J.P., Fréret S. (2009) Evidence of political yardstick competition in France 
% using a two-regime spatial Durbin model with fixed effects. 
% Journal of Regional Science. Forthcoming
clc;clear all;
N = 22;       %Número de regiones 
PREGUNTA = 1;  %Pregunta 1 1999-2018, 21 2009-2018, 22 2009-2018, 3 2005 - 2018
REGIMEN=8;%Variable de régimen
DEP=4;
RANGO1 = 'A2:';
info.fe=1;   % Do not print intercept and fixed effects; use info.fe=1 to turn on
info.lflag = 1; % required 0 for exact results, 1 otherwise
if     PREGUNTA == 1;  T = 20;   K=8;  % Número de variables independientes por dos
    INDEP1 = 3; %3 TFP0 - 6 CS - 9 PE - 10 AHWRARAR
    INDEP2 = 6;
    INDEP3 = 9;
    INDEP4 = 10;
elseif PREGUNTA == 21;  T = 10; K=10;  % Número de variables independientes por dos
    INDEP1 = 12; %12 TFP2 - 6 CS - 9 PE - 10 AHW - 13 LC
    INDEP2 = 6;
    INDEP3 = 9;
    INDEP4 = 10;
    INDEP5 = 13;
elseif PREGUNTA == 22;  T = 10; K=10;  % Número de variables independientes por dos
    INDEP1 = 11; %11 TFP1 - 6 CS - 9 PE - 10 AHW - 14 CC
    INDEP2 = 6;
    INDEP3 = 9;
    INDEP4 = 10;
    INDEP5 = 14;
elseif PREGUNTA == 3;  T = 14  ; K=12;  % Número de variables independientes por dos
    INDEP1 = 3; %3 TFP0 - 6 CS - 10 AHW
    INDEP2 = 6;
    INDEP3 = 10;
    INDEP4 = 18;
    INDEP5 = 19;
    INDEP6 = 20;
else  fprintf(1,'Error\n');end
for model=0:3
    info.model = model;
for matriz=2:2 %MÁXIMO 13
   
if     matriz == 1;  sheet = 'VC1';   elseif matriz == 2; sheet = 'VC2';
elseif matriz == 3;  sheet = 'VC3';   elseif matriz == 4; sheet = 'VC4';
elseif matriz == 5;  sheet = 'VC5';   elseif matriz == 6; sheet = 'VC6';
elseif matriz == 7;  sheet = 'VC7';   elseif matriz == 8; sheet = 'VC8';
elseif matriz == 9;  sheet = 'VC9';   elseif matriz == 10;sheet = 'VC10';
elseif matriz == 11; sheet = 'DMIN';  elseif matriz == 12;sheet = 'DMED';
elseif matriz == 13; sheet = 'DMAX';  
else    fprintf(1,'Error\n'); end 

NN = int2str(N);
filenameM = strcat('../MATRICES/Matrices',NN,' comas.xls');
range='b2:W23';
W = normw(xlsread(filenameM,sheet,range));

filenameD = strcat('../DATOS.xlsx');
RANGO2='Z';    
DIM=(N*T)+1;
NDIM = int2str(DIM);
RANGODATOS = strcat(RANGO1,RANGO2,NDIM);
RANGONOMBRES = strcat('A1:',RANGO2,'1');
[txt,NOMBRES]=xlsread(filenameD,'TOTAL1',RANGONOMBRES);

if     PREGUNTA == 1;
NOMBREHOJA = 'TOTAL1';
A = xlsread(filenameD,NOMBREHOJA,RANGODATOS);
y=A(:,DEP); % column number in the data matrix that corresponds to the dependent variable
xh=A(:,[INDEP1,INDEP2,INDEP3,INDEP4]);
   
NOMBREDEP=NOMBRES{DEP}; 
NOMBREINDEP1=NOMBRES{INDEP1};
NOMBREINDEP2=NOMBRES{INDEP2};
NOMBREINDEP3=NOMBRES{INDEP3};
NOMBREINDEP4=NOMBRES{INDEP4};

fprintf(1,'----------------------------------------------------------------------- \n')
fprintf('Variable dependiente:%s \n', NOMBREDEP)
fprintf('Variable independiente 1:%s\n',NOMBREINDEP1)
fprintf('Variable independiente 2:%s\n',NOMBREINDEP2)
fprintf('Variable independiente 3:%s\n',NOMBREINDEP3)
fprintf('Variable independiente 4:%s\n',NOMBREINDEP4)
fprintf('Matriz de ponderaciones:%s\n',sheet)
fprintf(1,'----------------------------------------------------------------------- \n')
nobs=N*T;
dum=A(:,REGIMEN); % column number in the data matrix that corresponds to the regime indicator
% Create wx variables
for t=1:T
    t1=1+(t-1)*N;t2=t*N;
    wx(t1:t2,:)= W*xh(t1:t2,:);
end
% PARA SDM METER wx EN EL CORCHETE SIGUIENTE
x=[dum xh];
results = sarregime_panel(y,x,dum,W,T,info);
vnames=strvcat(NOMBREDEP,'dum',NOMBREINDEP1,NOMBREINDEP2,NOMBREINDEP3,NOMBREINDEP4); 
prt_spreg(results,vnames,1);

elseif PREGUNTA == 21; 
NOMBREHOJA = 'TOTAL2';
A = xlsread(filenameD,NOMBREHOJA,RANGODATOS);
y=A(:,DEP); % column number in the data matrix that corresponds to the dependent variable
xh=A(:,[INDEP1,INDEP2,INDEP3,INDEP4,INDEP5]);
   
NOMBREDEP=NOMBRES{DEP}; 
NOMBREINDEP1=NOMBRES{INDEP1};
NOMBREINDEP2=NOMBRES{INDEP2};
NOMBREINDEP3=NOMBRES{INDEP3};
NOMBREINDEP4=NOMBRES{INDEP4};
NOMBREINDEP5=NOMBRES{INDEP5};

fprintf(1,'----------------------------------------------------------------------- \n')
fprintf('Variable dependiente:%s \n', NOMBREDEP)
fprintf('Variable independiente 1:%s\n',NOMBREINDEP1)
fprintf('Variable independiente 2:%s\n',NOMBREINDEP2)
fprintf('Variable independiente 3:%s\n',NOMBREINDEP3)
fprintf('Variable independiente 4:%s\n',NOMBREINDEP4)
fprintf('Variable independiente 5:%s\n',NOMBREINDEP5)
fprintf('Matriz de ponderaciones:%s\n',sheet)
fprintf(1,'----------------------------------------------------------------------- \n')
nobs=N*T;
dum=A(:,REGIMEN); % column number in the data matrix that corresponds to the regime indicator
% Create wx variables
for t=1:T
    t1=1+(t-1)*N;t2=t*N;
    wx(t1:t2,:)= W*xh(t1:t2,:);
end
% PARA SDM METER wx EN EL CORCHETE SIGUIENTE
x=[dum xh];
results = sarregime_panel(y,x,dum,W,T,info);
vnames=strvcat(NOMBREDEP,'dum',NOMBREINDEP1,NOMBREINDEP2,NOMBREINDEP3,NOMBREINDEP4,NOMBREINDEP5); 
prt_spreg(results,vnames,1);

elseif PREGUNTA == 22; 
NOMBREHOJA = 'TOTAL2';
A = xlsread(filenameD,NOMBREHOJA,RANGODATOS);
y=A(:,DEP); % column number in the data matrix that corresponds to the dependent variable
xh=A(:,[INDEP1,INDEP2,INDEP3,INDEP4,INDEP5]);
   
NOMBREDEP=NOMBRES{DEP}; 
NOMBREINDEP1=NOMBRES{INDEP1};
NOMBREINDEP2=NOMBRES{INDEP2};
NOMBREINDEP3=NOMBRES{INDEP3};
NOMBREINDEP4=NOMBRES{INDEP4};
NOMBREINDEP5=NOMBRES{INDEP5};

fprintf(1,'----------------------------------------------------------------------- \n')
fprintf('Variable dependiente:%s \n', NOMBREDEP)
fprintf('Variable independiente 1:%s\n',NOMBREINDEP1)
fprintf('Variable independiente 2:%s\n',NOMBREINDEP2)
fprintf('Variable independiente 3:%s\n',NOMBREINDEP3)
fprintf('Variable independiente 4:%s\n',NOMBREINDEP4)
fprintf('Variable independiente 5:%s\n',NOMBREINDEP5)
fprintf('Matriz de ponderaciones:%s\n',sheet)
fprintf(1,'----------------------------------------------------------------------- \n')
nobs=N*T;
dum=A(:,REGIMEN); % column number in the data matrix that corresponds to the regime indicator
% Create wx variables
for t=1:T
    t1=1+(t-1)*N;t2=t*N;
    wx(t1:t2,:)= W*xh(t1:t2,:);
end
% PARA SDM METER wx EN EL CORCHETE SIGUIENTE
x=[dum xh];
results = sarregime_panel(y,x,dum,W,T,info);
vnames=strvcat(NOMBREDEP,'dum',NOMBREINDEP1,NOMBREINDEP2,NOMBREINDEP3,NOMBREINDEP4,NOMBREINDEP5); 
prt_spreg(results,vnames,1);

elseif PREGUNTA == 3; 
NOMBREHOJA = 'TOTAL3';
A = xlsread(filenameD,NOMBREHOJA,RANGODATOS);
y=A(:,DEP); % column number in the data matrix that corresponds to the dependent variable
xh=A(:,[INDEP1,INDEP2,INDEP3,INDEP4,INDEP5,INDEP6]);
   
NOMBREDEP=NOMBRES{DEP}; 
NOMBREINDEP1=NOMBRES{INDEP1};
NOMBREINDEP2=NOMBRES{INDEP2};
NOMBREINDEP3=NOMBRES{INDEP3};
NOMBREINDEP4=NOMBRES{INDEP4};
NOMBREINDEP5=NOMBRES{INDEP5};
NOMBREINDEP6=NOMBRES{INDEP6};
fprintf(1,'----------------------------------------------------------------------- \n')
fprintf('Variable dependiente:%s \n', NOMBREDEP)
fprintf('Variable independiente 1:%s\n',NOMBREINDEP1)
fprintf('Variable independiente 2:%s\n',NOMBREINDEP2)
fprintf('Variable independiente 3:%s\n',NOMBREINDEP3)
fprintf('Variable independiente 4:%s\n',NOMBREINDEP4)
fprintf('Variable independiente 5:%s\n',NOMBREINDEP5)
fprintf('Variable independiente 6:%s\n',NOMBREINDEP6)
fprintf('Matriz de ponderaciones:%s\n',sheet)
fprintf(1,'----------------------------------------------------------------------- \n')
nobs=N*T;
dum=A(:,REGIMEN); % column number in the data matrix that corresponds to the regime indicator
% Create wx variables
for t=1:T
    t1=1+(t-1)*N;t2=t*N;
    wx(t1:t2,:)= W*xh(t1:t2,:);
end
% PARA SDM METER wx EN EL CORCHETE SIGUIENTE
x=[dum xh];
results = sarregime_panel(y,x,dum,W,T,info);
vnames=strvcat(NOMBREDEP,'dum',NOMBREINDEP1,NOMBREINDEP2,NOMBREINDEP3,NOMBREINDEP4,NOMBREINDEP5,NOMBREINDEP6); 
prt_spreg(results,vnames,1);

else  fprintf(1,'Error\n');end

loglikelihood = -nobs/2*log(2*pi*results.sige)-1/(2*results.sige)*results.resid'*results.resid

if info.model == 1; logliksfe = loglikelihood; elseif info.model == 2; logliktfe = loglikelihood;
else loglikstfe = loglikelihood; end
end
end
% ----------------------------------------------------------------------------------------
% Tests for the joint significance of spatial and/or time-period fixed effects
LREFT=-2*(logliktfe-loglikstfe);
dof=N;
probabilityEFT=1-chis_prb(LREFT,dof);
% Note: probability < 0.01 implies the (null) hypothesis that the spatial fixed effects are jointly insignificant must be rejected
fprintf(1,'LR-test joint significance spatial fixed effects, degrees of freedom and probability = %9.4f,%6d,%9.4f \n',LREFT,dof,probabilityEFT);
fprintf(1,'Note: probability < 0.01 implies the (null) hypothesis that the spatial fixed effects are jointly insignificant must be rejected \n');

LREFS=-2*(logliktfe-loglikstfe);
dof=T;
probabilityEFS=1-chis_prb(LREFS,dof);
% Note: probability < 0.01 implies the (null) hypothesis that the time-period fixed effects are jointly insignificant must be rejected
fprintf(1,'LR-test joint significance time-periode fixed effects, degrees of freedom and probability = %9.4f,%6d,%9.4f \n',LREFS,dof,probabilityEFS);
fprintf(1,'Note: probability < 0.01 implies the (null) hypothesis that the time-period fixed effects are jointly insignificant must be rejected \n');
