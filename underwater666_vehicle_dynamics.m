function g_dot = underwater666_vehicle_dynamics(t, g)
    global m W B  % aracın kütlesi-ağırlık-batmazlık kuvveti
    global xg yg zg %Kütle merkezinin x,y,z eks.deki koord
    global xb yb zb %Batmazlık merkezinin x,y,z eks.deki koord
    global Xuu Xwq Xqq Xvr Xrr %X yönündeki hidrodinamik katsayılar.
    global Yvv Yrr Yuv Ywp Yur Ypq %Y yönündeki hidrodinamik katsayılar.
    global Zww Zqq Zuw Zuq Zvp Zrp %Z yönündeki hidrodinamik katsayılar.
    global Kpp %(roll) için hidrodinamik katsayı.
    global Mww Mqq Mrp Muq Muw Mvp %pitch) için hidrodinamik katsayılar.
    global Nvv Nrr Nuv Npq Nwp Nur %Yaw hareketi (dönüş) için hidrodinamik katsayılar
    global Ixx Iyy Izz  %Aracın x, y, z eksenlerindeki atalet momentleri
    global Kp_psi Kd_psi Kp_theta Kd_theta Kp Kd Kp_y Kd_y Kp_u Kd_u
    global Xudot Yvdot Yrdot Zwdot Zqdot Kpdot Mwdot Mqdot Nvdot Nrdot
    global Yuudr Zuuds Muuds Nuudr

   
 

    % Extract state variables durum değişkenlerini girdi vektöründen çektik
    x = g(1);
    y = g(2);
    z = g(3);
    phi = g(4); %roll
    theta = g(5); %pitch
    psi = g(6); %yaw
    u = g(7); 
    v = g(8);
    w = g(9);
    p = g(10);
    q = g(11);
    r = g(12);

     
%     theta_d = deg2rad(5);
%       e_theta = theta_d - theta;
% 
% for i = 1:length(t)
%     if t(i) >= 20 && t(i) <= 30
%         f_bozucu = 0.5; % Kuvvetin büyüklüğünü burada belirleyebilirsin
%     else
%         f_bozucu = 0;
%     end
% end
   
    x_dot= u*cos(psi)*cos(theta)+v*(-sin(psi)*cos(phi)+cos(psi)*sin(theta)*sin(phi))+w*(sin(psi)*sin(phi)+cos(psi)*sin(theta)*cos(phi)) ;
    y_dot = u*sin(psi)*cos(theta)+v*(cos(psi)*cos(phi)+sin(psi)*sin(theta)*sin(phi))+w*(-cos(psi)*sin(phi)+sin(psi)*sin(theta)*cos(phi));
    z_dot = -u*sin(theta)+v*cos(theta)*sin(phi)+w*cos(theta)*cos(phi);
 
    phi_dot= p+ q*sin(phi)*tan(theta)+r*cos(phi)*tan(theta) ;
    theta_dot= q*cos(phi)-r*sin(phi);
    psi_dot=(q*sin(phi)/cos(theta))+(r*cos(phi)/cos(theta));

% % 
% xd = 10*t ;
% yd = 10*t ;
% zd = 10*t;

 xd = 10 *sin(0.1*t) ;
 yd = 10 *cos(0.1*t);
 zd = 0;

%  xd = 40 * cos(0.025*t-pi)+40 ;
%  yd = 30 *sin(0.025*t);
%  zd = 0;

% Hata Hesaplama
e_x = xd - x; % X eksenindeki hata
e_y = yd - y; % Y eksenindeki hata
e_z = zd - z;
                
% u_d = sqrt(xd_dot^2 + yd_dot^2 + zd_dot^2);
% u_d_dot = (xd_dot * xd_ddot + yd_dot * yd_ddot + zd_dot * zd_ddot) / sqrt(xd_dot^2 + yd_dot^2 + zd_dot^2);
% u = Kp_u*u_d+ Kd_u*u_d_dot;


% Hedef Açı
psi_d = atan2(e_y, e_x);
% Yaw Hatası
e_psi = atan2(sin(psi_d - psi), cos(psi_d - psi));

yaw_rate = -Kp_psi * e_psi + Kd_psi * psi_dot;



%  theta_d = deg2rad(0);
%      e_theta = theta_d-theta;
% %  e_theta = atan2(sin(theta_d - theta), cos(theta_d - theta));
%  stern_rate = -Kp_theta * e_theta + Kd_theta *theta_dot;

theta_d = atan2(zd, xd);
e_theta = atan2(sin(theta_d - theta), cos(theta_d - theta));
stern_rate = -Kp_theta * e_theta + Kd_theta *theta_dot;



  %   ui = [ delta_r delta_s flt slt fvt svt n ]';
   

% Girişleri hesaplama
ui(1) = yaw_rate; % Rudder angle
ui(2) = stern_rate; % Stern plane kontrolü yok
ui(3) = 2000; % Forward lateral thruster
ui(4) = -2000; % Stern lateral thruster 
ui(5) = 0; % Forward vertical thruster 
ui(6) = 0; % Stern vertical thruster 
ui(7) = +6.25e+000; % Main propeller shaft speed (percent max thrust)

    delta_r = ui(1); % Angle (rad)
    delta_s = ui(2);

    
    n = ui(7); 
    n_t = -5.43e-001; % Torque (N-m) 



     X_prop = n;
     K_prop = n_t;
     
     F_bozucu = 0.5 ;

    A = [(m - Xudot), 0, 0, 0, m*zg, -m*yg;
         0, (m - Yvdot), 0, -m*zg, 0, (m*xg - Yrdot);
         0, 0, (m - Zwdot), m*yg, (-m*xg - Zqdot), 0;
         0, -m*zg, m*yg, (Ixx - Kpdot), 0, 0;
         m*zg, 0, (-m*xg - Mwdot), 0, (Iyy - Mqdot), 0;
         -m*yg, (m*xg - Nvdot), 0, 0, 0, Izz - Nrdot];
    
 
    % Compute forces and moments
    X = -(W-B)*sin(theta)+ Xuu*u*abs(u) + (Xwq-m)*w*q + (Xqq + m*xg)*q^2 + (Xvr+m)*v*r + (Xrr + m*xg)*r^2 -m*yg*p*q - m*zg*p*r + X_prop  ;  % Xprop

    Y = (W-B)*cos(theta)*sin(phi) + Yvv*v*abs(v) + Yrr*r*abs(r) + Yuv*u*v + (Ywp+m)*w*p + (Yur-m)*u*r - (m*zg)*q*r + (Ypq - m*xg)*p*q + Yuudr*u^2*delta_r +F_bozucu ;

    Z = (W-B)*cos(theta)*cos(phi) + Zww*w*abs(w) + Zqq*q*abs(q)+ Zuw*u*w + (Zuq+m)*u*q + (Zvp-m)*v*p + (m*zg)*p^2 + (m*zg)*q^2 + (Zrp - m*xg)*r*p + Zuuds*u^2*delta_s ;

    K = -(yg*W-yb*B)*cos(theta)*cos(phi) - (zg*W-zb*B)*cos(theta)*sin(phi) + Kpp*p*abs(p) - (Izz- Iyy)*q*r - (m*zg)*w*p + (m*zg)*u*r + K_prop ;  % Kprop

    M = -(zg*W-zb*B)*sin(theta) - (xg*W-xb*B)*cos(theta)*cos(phi) + Mww*w*abs(w) + Mqq*q*abs(q) + (Mrp - (Ixx-Izz))*r*p + (m*zg)*v*r - (m*zg)*w*q + (Muq - m*xg)*u*q + Muw*u*w + (Mvp + m*xg)*v*p  + Muuds*u^2*delta_s ;

    N = -(xg*W-xb*B)*cos(theta)*sin(phi) - (yg*W-yb*B)*sin(theta) + Nvv*v*abs(v) + Nrr*r*abs(r) + Nuv*u*v + (Npq - (Iyy- Ixx))*p*q + (Nwp - m*xg)*w*p + (Nur + m*xg)*u*r + Nuudr*u^2*delta_r ;

  
 

   
    Minv = inv(A);

   
    
    u_dot =Minv(1,1)*X + Minv(1,2)*Y + Minv(1,3)*Z + Minv(1,4)*K + Minv(1,5)*M + Minv(1,6)*N;
    v_dot =Minv(2,1)*X + Minv(2,2)*Y + Minv(2,3)*Z + Minv(2,4)*K + Minv(2,5)*M + Minv(2,6)*N;
    w_dot =Minv(3,1)*X + Minv(3,2)*Y + Minv(3,3)*Z + Minv(3,4)*K + Minv(3,5)*M + Minv(3,6)*N;
    p_dot =Minv(4,1)*X + Minv(4,2)*Y + Minv(4,3)*Z + Minv(4,4)*K + Minv(4,5)*M + Minv(4,6)*N;
    q_dot =Minv(5,1)*X + Minv(5,2)*Y + Minv(5,3)*Z + Minv(5,4)*K + Minv(5,5)*M + Minv(5,6)*N;
    r_dot =Minv(6,1)*X + Minv(6,2)*Y + Minv(6,3)*Z + Minv(6,4)*K + Minv(6,5)*M + Minv(6,6)*N;

   
    g_dot = [x_dot; y_dot; z_dot; phi_dot; theta_dot; psi_dot; u_dot; v_dot; w_dot; p_dot; q_dot; r_dot ];


end





% xd = 0.1 * t .* sin(0.1 * t);
% yd = 0.1 * t .* cos(0.1 * t);
% xd = 10 * sin(0.1 * t);
% yd = 10 * sin(0.2 * t);

% xd_dot= cos(0.1 * t);
% yd_dot=-sin(0.1 * t);
% zd_dot=0;
% 
% xd_ddot = -0.1 * sin(0.1 * t);
% yd_ddot = -0.1 * cos(0.1 * t);
% zd_ddot = 0;






% q_d = -(1 / sqrt(1 - (zd_dot / sqrt(xd_dot^2 + yd_dot^2 + zd_dot^2))^2)) * ...
%     ((zd_ddot * sqrt(xd_dot^2 + yd_dot^2 + zd_dot^2) - zd_dot * ...
%     (xd_dot * xd_ddot + yd_dot * yd_ddot + zd_dot * zd_ddot) / sqrt(xd_dot^2 + yd_dot^2 + zd_dot^2)) / ...
%     (xd_dot^2 + yd_dot^2 + zd_dot^2));
% 
% psi_d_dot = (xd_dot * yd_ddot - yd_dot * xd_ddot) / (xd_dot^2 + yd_dot^2);
% 
% r_d = psi_d_dot*cos(theta_d)
% 