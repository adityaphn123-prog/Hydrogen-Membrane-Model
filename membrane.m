clc
clear all
fp=input('enter feed pressure value,(bars):');        %feed pressure,bars
pp=input('enter permeate pressure value,(bars):');   %permeate pressure,bars
ph2=35;    %permeability of H2
pch4=0.5;  %permeability of CH4
fc=0.6;    %feed concentration
se=ph2/pch4;  %selectivity
sc = 0.1:0.1:0.9;  %stage cut[0.1,0.2....0.9]
%puity vs stage cut graph
qf=100;     %feed flow rate,cm^3/sec
qp=sc*qf;   %permeate flow rate,cm^3/sec
qr=qf-qp;   %retenteate flow rate,cm^3/sec
a=sc+(pp/fp)-(pp/fp).*sc-se.*sc-se.*(pp/fp)+se.*(pp/fp).*sc;
b = (1 - fc*(1-se) - a)./(2.*a);
Purity=-sqrt(b.^2 + (se*fc)./a) - b;
xr=((qf*fc)-(qp.*Purity))/qr;
recovery=((qp.*Purity)/(qf*fc))*100;
Ych4=(1-Purity);
l=1;        %thickness,meters
Jh2 = ph2/l .* (fc*fp - Purity*pp);
Jch4 = pch4/l .* ((1-fc)*fp - Ych4*pp);   %flux of methane
fprintf(' Stage Cut     Purity(%%)     recovery(%%)\n');
fprintf('----------------------------------------\n');

for i = 1:length(sc)
    fprintf('   %.1f          %.6f          %.4f\n', ...
        sc(i), Purity(i), recovery(i));
end
% Left Y-axis
yyaxis left
plot(sc, Purity,'-s','LineWidth',2)
ylabel('Hydrogen Purity (%)')
% Right Y-axis
yyaxis right
plot(sc, recovery,'-o','LineWidth',2)
ylabel('Hydrogen Recovery (%)')
xlabel('Stage Cut (\theta)')
title('Hydrogen Purity and Recovery vs Stage Cut')
legend('Purity (%)','Recovery (%)','Location','best')
grid on
