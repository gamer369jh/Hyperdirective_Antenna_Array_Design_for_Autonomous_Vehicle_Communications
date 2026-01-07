% Paramètres
n = 130;  % Degré du polynôme de Chebyshev
teta_deg_range = linspace(-90, 90, 2000);  % Plage d'angles teta en degrés

% Calcul de x en fonction de teta
x_values = cosh(acosh(30) / n) * cos(pi / 2 * sind(teta_deg_range));

% Calcul des polynômes de Chebyshev pour x_values
Tn_values = zeros(size(x_values));
for i = 1:length(x_values)
    if abs(x_values(i)) <= 1
        Tn_values(i) = cos(n * acos(x_values(i)));
    else
        Tn_values(i) = cosh(n * acosh(x_values(i)));
    end
end

% Tracer le résultat
figure;
plot(teta_deg_range, Tn_values);
xlabel('Angle (degrés)');
ylabel('Directivité (dB)');
title(['Diagramme de Rayonnement (Dolph-Chebyshev) ']);
grid on;
