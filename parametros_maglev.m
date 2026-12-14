% Parametros fisicos del sistema

R_bobina = 10; 
I_base = 0.05;
M_tabla = 0.2;
M_carga = 0.05;
M_total = M_tabla + M_carga;
C_roce_viscoso = 0.1;
Gravedad = 9.81;

% Condiciones de equilibrio

y0 = 0.02;
i0 = y0 * sqrt((2 * M_total * Gravedad)/I_base);
V0 = R_bobina * i0;