%% Progetto che soddisfa: stabilità, Ta, S%
clc
clear all
close all

s = tf('s');

% Elementi meccanici e elettronici:
Ra = 2;
J = 2;
D = 2;
Ke = 2;
Kt = 2;
La = 0;
% Ottengo la funzione di trasferimento a ciclo chiuso del processo del
% motore banalmente con l'algebra a blocchi:
Wyr_m = (Kt/(La*s+Ra)*(1/(J*s+D)))/(1+(2/(La*s+Ra)*(1/(J*s+D)))*Ke);
P = Wyr_m/s;
C = 1/s; %Ho scelto di mettere un altro integratore per maggiore robustezza
% se voglio pure inseguimenti a rampa con errore di inseguimento a regime nullo
L = minreal(P*C);
figure()
rlocus(L)
grid on;

%% Faccio design del controllore
close all
% Decido di eleminare una parte del processo (1+(2/(La*s+Ra)*(1/(J*s+D)))*Ke),
% tanto posso perché i modi relativi a questa parte hanno tutti autovalore
% negativo:

C1 = 9*((s+0.3)^2)*(1+(2/(La*s+Ra)*(1/(J*s+D)))*Ke)/(s*(s/10+1));
L = minreal(P*C1);
figure()
rlocus(L)
grid on;
Wyr=minreal(L/(1+L));
pole(Wyr)
figure()
step(Wyr)

%% Vediamo come si comporta la funzione di sensitività e la funzione di sensitività del controllo
close all
Wer = 1/(1+L);
Wur = C1/(1+L);
figure()
bode(Wer, Wur);
legend('Wer','Wur')
grid on;
%% Sforzo controllore
close all;
% Notiamo che il controllore fa troppo sforzo, ma sappiamo che ad alte
% frequenze la Wur è rassomigliabile alla C(s), quindi possiamo pensare di
% fare questa cosa:
C2 = C1/(s/20+1)^2;
L = P*C2;
Wer = 1/(1+L);
Wur = C2/(1+L);
figure()
bode(Wer, Wur);
legend('Wer','Wur')
grid on;
%% Vediamo la a.s con tutti i modi studiati
close all;
Wyr=minreal(L/(1+L));
pole(Wyr)
figure(1)
step(Wyr)
figure(2)
nyquist(L)
figure(3)
margin(L)

%% Simulazione con lsim
close all
t = 0:0.1:20;
r = t>=0;
lsim(Wyr,r,t)
%% Ritardo max ammissibile
close all;

% Ho visto da margin(L) che ho margine di fase di 53.9 gradi ad una 
% pulsazione critica
% di 3.82 rad/s, dunque ho una
% robustezza abbastanza buona. Vediamo il massimo ritardo ammissibile:
phi_m = 51.9;
omega_c = 3.92;
tau_max = (phi_m/omega_c)*(pi/180)

% Questa formula si ricava facilmente dalla seguente considerazione. 
% Quando ho un ritardo x(t) -> x(t+tau) in Laplace diventa X(S) ->
% X(S)*e^(-tau*s), e nel dominio delle frequenze diventa dunque X(j*omega)*e^(-tau*j*omega)
% Dunque lo sfasamento che produce questo ritardo è Arg(e^(-tau*j*omega)) =
% -tau*omega.
% Dunque definendo phi_m il margine di fase del processo senza ritardo e
% phi_m' il magine di fase del processo con ritardo, vale la seguente
% relazione: phi_m'= phi_m - tau*omega

% Facciamo la prova che il sistema dopo il tempo tau_max risulta instabile
L_r = L * exp(-tau_max*s);
margin(L_r)

