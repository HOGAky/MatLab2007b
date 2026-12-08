function ds = lorentz_rhs(t, s, m, q, E, B)
    vx = s(3);
    vy = s(4);

    dx = vx;
    dy = vy;
    dvx = (E - B * vy) * (q / m);
    dvy = (B * vx) * (q / m);

    ds = [dx; dy; dvx; dvy];
end
