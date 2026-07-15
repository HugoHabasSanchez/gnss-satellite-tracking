function [lat, lon, alt] = ECEF2LLA(x, y, z)
    a = 6378137.0;  
    e2 = 0.00669437999014;  
    e = sqrt(e2); 
    c = a*e; 
    b = sqrt(a^2 - c^2);  
    eprima = c / b;
    
    r = sqrt(x^2 + y^2);  
    E2 = a^2 - b^2;  
    F = 54 * b^2 * z^2;  
    G = r^2 + (1 - e2) * z^2 - e2 * E2;
    C = (e2^2 * F * r^2) / (G^3);
    s = (1 + C + sqrt(C^2 + 2*C))^(1/3);
    P = F / (3 * (s + 1/s + 1)^2 * G^2);
    Q = sqrt(1 + 2 * e2^2 * P);
    
    r0 = (-(P * e2 * r) / (1 + Q)) + sqrt(0.5 * a^2 * (1 + 1/Q) - ...
        (P * (1 - e2) * z^2) / (Q * (1 + Q)) - 0.5 * P * r^2);
    
    U = sqrt(z^2 + (r - e2 * r0)^2);  
    V = sqrt((z^2) * (1 - e2) + (r - r0*e2)^2);  
    z0 = ((b^2) * z) / (a * V);  
    
    alt = U * (1 - (b^2 / (a * V)));  
    lat = atan2(z + eprima^2 * z0, r) * (180/pi);  
    lon = atan2(y, x) * (180/pi);  
end
