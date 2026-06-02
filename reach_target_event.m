% Event fonksiyonu: Hedefe ulaşıldığında durdur
function [value, isterminal, direction] = reach_target_event(~, g, x_desired, y_desired)
    % x ve y koordinatlarını kontrol et
    x = g(1); % x pozisyonu
    y = g(2); % y pozisyonu

    % Hedefe ulaşma koşulu
    value = sqrt((x - x_desired)^2 + (y - y_desired)^2) - 0.1; % Hata toleransı (0.1 m)
    isterminal = 1; % Olay gerçekleştiğinde simülasyonu durdur
    direction = 0;  % Her iki yönde de olay tetiklenebilir
end