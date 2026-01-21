function T=T_DH(a_ij, alpha_ij, sj, theta_j)
    T=    [              cos(theta_j),              -sin(theta_j),              0,              a_ij;
           cos(alpha_ij)*sin(theta_j), cos(alpha_ij)*cos(theta_j), -sin(alpha_ij), -sin(alpha_ij)*sj;
           sin(alpha_ij)*sin(theta_j), sin(alpha_ij)*cos(theta_j),  cos(alpha_ij),  cos(alpha_ij)*sj;
                                    0,                          0,              0,                1];
end