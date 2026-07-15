[baseweek, esec, NS, Eph] = almanac(); 

G =  6.67384e-11;  
M = 5.972e+24;  
domegae =  7.2921151467e-5;  

plotworld();
hold on;

colors = lines(31); 

for i = 1:31
    a = (Eph(i, 7))^2;  
    i0 = Eph(i,5);  
    e = Eph(i, 3);  
    ToA = Eph(i, 4);  
    omega0 = Eph(i, 8) - domegae * ToA;  
    domega0 = Eph(i, 6);  
    argperigee = Eph(i,9);  
    M0 = Eph(i,10);  
    n = sqrt(G*M/a^3);  
    t = esec;  
    
    steps = floor(3600 / 300);  
    latitudes = NaN(steps, 1);
    longitudes = NaN(steps, 1);

    for j = 1:steps
        dt = t - ToA;  
        [lat, lon, alt] = Kepler2ECEF(a, i0, e, omega0, domega0, argperigee, M0, n, dt);
        latitudes(j) = lat;
        longitudes(j) = lon;
        t = t + 300;  
    end

    color = colors(i, :); 

    scatter(longitudes, latitudes, 20, color, 'filled', 'MarkerEdgeColor', 'w'); 
    scatter(longitudes(1), latitudes(1), 100, 'k');  
    text(longitudes(1) + 3, latitudes(1) + 3, sprintf('%d', Eph(i, 1))); 
end

xlabel('Longitude (°)');
ylabel('Latitude (°)');
title('Current GPS satellite groundtracks');
grid on;
hold off;
