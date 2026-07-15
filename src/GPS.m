[baseweek, esec, NS, Eph] = almanac();  

G =  6.67384e-11;  
M = 5.972e+24;  
domegae =  7.2921151467e-5;  

a = (Eph(1, 7))^2;  
i0 = Eph(1,5);  
e = Eph(1, 3);  
ToA = Eph(1, 4);  
omega0 = Eph(1, 8) - domegae * ToA;  
domega0 = Eph(1, 6);  
argperigee = Eph(1,9);  
M0 = Eph(1,10);  
n = sqrt(G*M/a^3);  
t = esec;  

steps = floor(86400 / 300);  
latitudes = NaN(steps, 1);
longitudes = NaN(steps, 1);

for i = 1:steps
    dt = t - ToA;  
    [lat, lon, alt] = Kepler2ECEF(a, i0, e, omega0, domega0, argperigee, M0, n, dt);
    latitudes(i) = lat;
    longitudes(i) = lon;
    t = t + 300;  
end

plotworld();  

hold on;
scatter(longitudes, latitudes, 10, 'r', 'filled');  
scatter(longitudes(1), latitudes(1), 100, 'r');  
text(longitudes(1) + 3, latitudes(1) + 3, sprintf('%d', Eph(1, 1))); 

xlabel('Longitude (°)');
ylabel('Latitude (°)');
title('Ground Track of the GPS Satellite');
grid on;
hold off;
