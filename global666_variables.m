function global666_variables()

  % Define global variables
    global m W B g_m % aracın kütlesi-ağırlık-batmazlık kuvveti
    global xg yg zg %Kütle merkezinin x,y,z eks.deki koord
    global xb yb zb %Batmazlık merkezinin x,y,z eks.deki koord
    global Xuu Xwq Xqq Xvr Xrr %X yönündeki hidrodinamik katsayılar.
    global Yvv Yrr Yuv Ywp Yur Ypq %Y yönündeki hidrodinamik katsayılar.
    global Zww Zqq Zuw Zuq Zvp Zrp %Z yönündeki hidrodinamik katsayılar.
    global Kpp %(roll) için hidrodinamik katsayı.
    global Mww Mqq Mrp Muq Muw Mvp %(pitch) için hidrodinamik katsayılar.
    global Nvv Nrr Nuv Npq Nwp Nur %Yaw hareketi (dönüş) için hidrodinamik katsayılar
    global Ixx Iyy Izz %Aracın x, y, z eksenlerindeki atalet momentleri
    global Kp_psi Kd_psi Kp_theta Kd_theta Kp Kd Kp_y Kd_y Kp_u Kd_u
    global Xudot Yvdot Yrdot Zwdot Zqdot Kpdot Mwdot Mqdot Nvdot Nrdot
    global Yuudr Zuuds Muuds Nuudr
    global V_max Xprop Kprop
   
% Initialize parameters

    g_m = 9.81;
    W = 2.99e02;
    B = 3.1e2;
    m = W/g_m;

    Ixx  = 1.77e-1;   
    Iyy  = 3.45;  
    Izz  = 3.45;

    xg = 0.0;
    yg = 0.00;
    zg = 0.04;

    xb = 0;
    yb = 0.00;
    zb = 0.0;

    Xuu   = -1.62;    % Axial Drag
    Xwq   = -3.55e1;  % Added mass cross-term
    Xqq   = -1.93;    % Added mass cross-term
    Xvr   =  3.55e1;  % Added mass cross-term
    Xrr   = -1.93;    % Added mass cross-term

    Yvv   = -1.31e3;  % Cross-flow drag
    Yrr   =  6.32e-1; % Cross-flow drag
    Yuv   = -2.86e1;  % Body lift force and fin lift
    Ywp   =  3.55e1;  % Added mass cross-term
    Yur   =  5.22;    % Added mass cross-term and fin lift
    Ypq   =  1.93;    % Added mass cross-term

    Zww   = -1.31e2;  % Cross-flow drag 
    Zqq   = -6.32e-1; % Cross-flow drag
    Zuw   = -2.86e1;  % Body lift force and fin lift
    Zuq   = -5.22;    % Added mass cross-term and fin lift
    Zvp   = -3.55e1;  % Added mass cross-term
    Zrp   =  1.93;    % Added mass cross-term

    Kpp = -1.3e-1; % Rolling resistance

    Mww   =  3.18; % Cross-flow drag
    Mqq   = -1.88e2; % Cross-flow drag
    Mrp   =  4.86; % Added mass cross-term
    Muq   = -2; % Added mass cross term and fin lift
    Muw   =  2.40e1; % Body and fin lift and munk moment
    Mvp = -1.93;
     
    Nvv   = -3.18; % Cross-flow drag
    Nrr   = -9.40e1; % Cross-flow drag
    Nuv   = -2.40e1; % Body and fin lift and munk moment
    Npq   = -4.86; % Added mass cross-term
    Nwp = -1.93; % Added mass cross-term
    Nur = -2.00; % Added mass cross term and fin lift

    Xudot = -9.30e-1; % Added mass
    Yvdot = -3.55e1;  % Added mass
    Yrdot =  1.93;
    Zwdot = -3.55e1;
    Zqdot = -1.93;
    Kpdot = -7.04e-2;
    Mwdot = -1.93;
    Mqdot = -4.88;
    Nvdot = 1.93;
    Nrdot = -4.88;
    

    Yuudr = +9.64;
    Zuuds = -9.64;
    Muuds = -6.15;
    Nuudr = -6.15;

     Kp_psi =4;
     Kd_psi =5;
     Kp_theta =0;
     Kd_theta =0;

%      Kp_psi =20;
%      Kd_psi =30;
%      Kp_theta =0;
%      Kd_theta =0;


end