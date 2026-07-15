function [lat, lon, alt] = Kepler2ECEF(a, i0, e, omega0, domega0, argperigee, M0, n, dt)
    domegae =  7.2921151467e-5; 

    Mk = M0 + n * dt; 
    Ekprevious = Mk;
    Ek = Mk + e*sin(Ekprevious);
    while (abs(Ek - Ekprevious) < 10^-8)
        Ek = Mk + e*sin(Ekprevious); 
    end
    
    sin_vk = sqrt(1 - e^2) * sin(Ek) / (1 - e * cos(Ek));
    cos_vk = (cos(Ek) - e) / (1 - e * cos(Ek));
    vk = angle(complex(cos_vk, sin_vk)); 
    
    uk = vk + argperigee; 
    rk = a * (1 - e * cos(Ek)); 
    omegak = omega0 + domega0 * dt - domegae * dt; 
    
    xp = rk * cos(uk); 
    yp = rk * sin(uk); 

    x = xp * cos(omegak) - yp * cos(i0) * sin(omegak);
    y = xp * sin(omegak) + yp * cos(i0) * cos(omegak);
    z = yp * sin(i0);

    [lat, lon, alt] = ECEF2LLA(x, y, z);
    
    wgs84 = wgs84Ellipsoid('kilometer');
    [lat2, lon2, alt2] = ecef2geodetic(wgs84, x, y, z);
end
