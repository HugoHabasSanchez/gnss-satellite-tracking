filename = 'Group_11.tle';  

fid = fopen(filename, 'r');
if fid == -1
    error('No se pudo abrir el archivo.');
end

name = strtrim(fgetl(fid));  
line1 = fgetl(fid);          
line2 = fgetl(fid);          

fclose(fid);

match = regexp(line1, '\d{3}\.\d{8}', 'match', 'once'); 

ToA = str2double(match);

C = textscan(line2, '%1d %5d %f %f %f %f %f %f %f');
i0 = C{3} * (2 * pi / 360); 
ddomega0 = C{4} * (2 * pi / 360);        
e = C{5} * 1e-7; 
argperigee = C{6} * (2 * pi / 360); 
M0 = C{7} * (2 * pi / 360);
n = (C{8}) * (2 * pi) / (24 * 3600); 

[esec, GASTdeg, tgdate] = time2toa(ToA, 23, 2, 2025, 22, 31, 34);
dt = esec;

G = 6.67384e-11;
M = 5.972e+24;

T = (2 * pi) / n;  
a = (G * M / n^2)^(1/3); 
GASTrad = GASTdeg * (2 * pi / 360);
omega0 = (ddomega0 - GASTrad); 
domega0 = 0;

steps = floor(T / 20); 
latitudes = NaN(steps, 1);
longitudes = NaN(steps, 1);

for i = 1:steps
    [lat, lon, alt] = Kepler2ECEF(a, i0, e, omega0, domega0, argperigee, M0, n, dt);
    latitudes(i) = lat;
    longitudes(i) = lon;
    dt = dt + 20; 
end

plotworld(); 

hold on;
scatter(longitudes, latitudes, 20, 'r', 'filled'); 
scatter(longitudes(1), latitudes(1), 150, 'g', 'filled', 'MarkerEdgeColor', 'r'); 

xlabel('Longitude (°)');
ylabel('Latitude (°)');
title('Ground Track of the LEO Satellite');
grid on;
hold off;
