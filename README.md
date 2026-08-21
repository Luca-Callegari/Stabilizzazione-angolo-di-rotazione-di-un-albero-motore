# Stabilizzazione Angolo di Rotazione di un Albero Motore CC
## Progetto di Controlli Automatici

**Autore:** Luca Callegari

---

## Descrizione del Progetto
Questo progetto ha come obiettivo la progettazione, la sintesi e la simulazione di un sistema di controllo in retroazione per **stabilizzare l'angolo di rotazione di un albero motore a corrente continua (CC)** sottoposto a un carico frenante. 
Il sistema garantisce il raggiungimento e il mantenimento di un angolo di riferimento desiderato ($\theta_{des}$), respingendo efficacemente i disturbi di carico.

## Specifiche di Controllo
Il sistema di controllo in retroazione è stato sintetizzato per soddisfare le seguenti specifiche rigorose:
*   **Stabilità asintotica** del sistema a ciclo chiuso.
*   **Errore a regime nullo** per riferimenti a gradino (costanti).
*   **Tempo di assestamento ($T_a$)** $\le 10$ secondi.
*   **Sovraelongazione (Overshoot)** $\le 20\%$.

## Modellistica del Sistema
Il motore CC è stato modellato considerando sia la dinamica elettrica che quella meccanica. 
I parametri fisici utilizzati nel modello sono:
*   **Resistenza interna ($R_a$)**: $2\ \Omega$
*   **Induttanza interna ($L_a$)**: $0\ H$ (trascurata in quanto i modi elettrici sono molto più veloci di quelli meccanici).
*   **Costante di coppia magnetica ($K_t$)**: $2$
*   **Costante di forza controelettromotrice ($K_e$)**: $2$
*   **Momento di inerzia ($J_m$)**: $2\ kg \cdot m^2$
*   **Coefficiente di attrito viscoso ($D$)**: $2\ N \cdot m \cdot s$

Le equazioni differenziali del sistema (leggi di Newton per i momenti e di Kirchhoff per le maglie elettriche) sono state convertite nel dominio di Laplace per ricavare la funzione di trasferimento del processo $P(s)$, integrando un polo nell'origine poiché la variabile controllata è la posizione angolare (integrale della velocità angolare).

## Sintesi del Controllore
La sintesi del controllore $C(s)$ è stata effettuata per passi successivi analizzando il luogo delle radici e le funzioni di sensitività:
1.  **Azione Integrale:** È stato inserito un polo nell'origine ($1/s$) aggiuntivo all'interno del controllore. Sebbene il processo contenesse già un'azione integrale per via della cinematica, questa aggiunta assicura una maggiore robustezza nella reiezione dei disturbi costanti (come il carico frenante).
2.  **Cancellazione Poli-Zeri:** I poli stabili del processo sono stati cancellati per imporre la dinamica desiderata tramite un controllore proporzionale-integrale avanzato.
3.  **Filtraggio Alte Frequenze (Sforzo di Controllo):** Dall'analisi del diagramma di Bode della funzione di sensitività del controllo ($W_{ur}$), è emerso uno sforzo di controllo eccessivo alle alte frequenze. Sono stati pertanto aggiunti dei poli ad alta frequenza (filtro) nella forma $1 / (s/20 + 1)^2$ per limitare l'amplificazione del rumore e lo sforzo dell'attuatore senza compromettere la stabilità e la banda passante.

## Analisi di Stabilità e Robustezza
Le specifiche e la stabilità sono state validate rigorosamente in **MATLAB e Simulink**:
*   **Risposta al gradino:** Overshoot e tempo di assestamento rientrano ampiamente nelle specifiche richieste.
*   **Analisi in frequenza:** Sono stati tracciati i diagrammi di Bode e di Nyquist per confermare le proprietà di stabilità e calcolare i margini.
*   **Margine di Fase ($\Phi_m$):** $51.9^\circ$ alla pulsazione critica $\omega_c = 3.92\ rad/s$.
*   **Ritardo Massimo Ammissibile ($\tau_{max}$):** La robustezza del sistema in presenza di ritardi di trasporto (es. ritardo computazionale o di comunicazione) è stata calcolata teoricamente in $\tau_{max} = \frac{\Phi_m}{\omega_c} \cdot \frac{\pi}{180} \approx 0.23\ s$.

