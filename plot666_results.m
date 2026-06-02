function plot666_results(t, g)
     % g matrisi durum değişkenlerini içerir:
    % [x, y, z, phi, theta, psi, u, v, w, p, q, r]
    
  figure;

% Pozisyon Değişimleri (x, y, z)
subplot(4, 1, 1);
plot(t, g(:, 1), 'r', 'LineWidth', 1.5); hold on;
plot(t, g(:, 2), 'g', 'LineWidth', 1.5);
plot(t, g(:, 3), 'b', 'LineWidth', 1.5);
legend('x', 'y', 'z');
title('Pozisyon Değişimleri (x, y, z)');
xlabel('Zaman (s)');
ylabel('Pozisyon (m)');
grid on;

% Açı Değişimleri (phi, theta, psi) (radyandan dereceye çevrildi)
subplot(4, 1, 2);
plot(t, rad2deg(g(:, 4)), 'r', 'LineWidth', 1.5); hold on;
plot(t, rad2deg(g(:, 5)), 'g', 'LineWidth', 1.5);
plot(t, rad2deg(g(:, 6)), 'b', 'LineWidth', 1.5);
legend('phi (Roll)', 'theta (Pitch)', 'psi (Yaw)');
title('Açı Değişimleri (phi, theta, psi)');
xlabel('Zaman (s)');
ylabel('Açı (derece)');
grid on;

% Lineer Hız Değişimleri (u, v, w)
subplot(4, 1, 3);
plot(t, g(:, 7), 'r', 'LineWidth', 1.5); hold on;
plot(t, g(:, 8), 'g', 'LineWidth', 1.5);
plot(t, g(:, 9), 'b', 'LineWidth', 1.5);
legend('u (Surge)', 'v (Sway)', 'w (Heave)');
title('Lineer Hız Değişimleri (u, v, w)');
xlabel('Zaman (s)');
ylabel('Hız (m/s)');
grid on;

% Açısal Hız Değişimleri (p, q, r)
subplot(4, 1, 4);
plot(t, g(:, 10), 'r', 'LineWidth', 1.5); hold on;
plot(t, g(:, 11), 'g', 'LineWidth', 1.5);
plot(t, g(:, 12), 'b', 'LineWidth', 1.5);
legend('p (Roll Rate)', 'q (Pitch Rate)', 'r (Yaw Rate)');
title('Açısal Hız Değişimleri (p, q, r)');
xlabel('Zaman (s)');
ylabel('Hız (rad/s)');
grid on;


    % 2. Grafik: x, y, z pozisyonu 3D görselleştirme
      % Pozisyon verilerini ayrıştır
    x = g(:, 1); % x pozisyonu
    y = g(:, 2); % y pozisyonu
    z = g(:, 3); % z pozisyonu
 % 3D Araç Pozisyonu
    figure;
    plot3(x, y, z, 'LineWidth', 1.5, 'Color', 'b'); % 3D pozisyon çizimi
    hold on;
    plot3(x(1), y(1), z(1), 'go', 'MarkerSize', 8, 'MarkerFaceColor', 'g'); % Başlangıç noktası
    plot3(x(end), y(end), z(end), 'ro', 'MarkerSize', 8, 'MarkerFaceColor', 'r'); % Bitiş noktası
    hold off;

    % Eksen etiketleri ve başlık
    xlabel('X Position (m)');
    ylabel('Y Position (m)');
    zlabel('Z Position (m)');
    title('3D Vehicle Trajectory');
    grid on;
    axis equal; % Eksen ölçeklerini eşitle
    legend('Trajectory', 'Start', 'End', 'Location', 'Best');
    view(3); % 3D görünüm
 x_d = 10 * sin(0.1 * t);
 y_d = 10 * cos(0.1 * t);
 z_d = 0;


    figure
plot(x_d, y_d, 'r--', 'LineWidth', 2); hold on;
plot(g(:,1), g(:,2), 'b', 'LineWidth', 2);
legend('Hedef Yörünge', 'Gerçek Yörünge');
xlabel('x'); ylabel('y'); grid on;
title('Dairesel Yörünge Takibi');

% Hedef yörünge (dairesel)
    x_d = 10 * sin(0.1 * t);
    y_d = 10 * cos(0.1 * t);

    % Gerçek yörünge
    x_real = g(:, 1);
    y_real = g(:, 2);

    % Yeni bir figür penceresi oluştur
    figure;
    hold on;

    % Hedef yörüngeyi çiz
    plot(x_d, y_d, 'r--', 'LineWidth', 1.5);

    % Ok şekli için başlatma
    arrow_size = 1.0; % Ok boyutu (büyütüldü)
    h_arrow = fill(0, 0, 'b', 'EdgeColor', 'none'); % Başlangıçta boş bir üçgen çizimi

    % Grafik ayarları
    legend('Hedef Yörünge');
    xlabel('x (m)');
    ylabel('y (m)');
    grid on;
    axis equal;
    xlim([min(x_d) - 1, max(x_d) + 1]);
    ylim([min(y_d) - 1, max(y_d) + 1]);
    title('Yörünge Takibi');

    % Animasyon Döngüsü
    for i = 1:2:length(t) % Döngü adımını artırarak animasyonu hızlandırdık
        if i > 1
            % İki nokta arasındaki yönü hesapla
            dx = x_real(i) - x_real(i - 1);
            dy = y_real(i) - y_real(i - 1);
            angle = atan2(dy, dx); % Hareket yönü

            % Okun koordinatlarını hesapla
            arrow_x = [0, -arrow_size, -arrow_size] * cos(angle) - [0, -arrow_size / 2, arrow_size / 2] * sin(angle);
            arrow_y = [0, -arrow_size, -arrow_size] * sin(angle) + [0, -arrow_size / 2, arrow_size / 2] * cos(angle);

            % Okun pozisyonunu merkeze taşı
            arrow_x = arrow_x + x_real(i);
            arrow_y = arrow_y + y_real(i);

            % Oku güncelle
            set(h_arrow, 'XData', arrow_x, 'YData', arrow_y);
        end

        % Çizimi güncelle
        drawnow;
        pause(0.00001); % Animasyon hızını artırmak için bekleme süresi azaltıldı
    end

    hold off;




   
end