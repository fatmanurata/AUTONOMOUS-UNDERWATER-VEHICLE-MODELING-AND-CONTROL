function underwater666_vehicle_simulation()

     global666_variables()
     
    % Initial conditions
     f_0 = [0 0 0 0 0 0 0 0 0 0 0 0];

    dt= 0.01;
    t_span = 0:dt:200; 



    % Solve the differential equations
    [t, g] = ode45(@(t, g) underwater666_vehicle_dynamics(t, g), t_span, f_0);


   
    plot666_results(t, g);

    