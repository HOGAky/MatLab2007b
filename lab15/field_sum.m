function I = field_sum(X, Y, sx, sy, dS, A0, z, lam, phi0)
    k = 2 * pi / lam;
    Ec = zeros(size(X));
    Es = zeros(size(X));

    for n = 1:length(sx)
        r = sqrt((X - sx(n)).^2 + (Y - sy(n)).^2 + z^2);
        cos_phi = z ./ r;
        amp = cos_phi .* (A0 ./ r) * dS;
        phase = -k * r + phi0;

        Ec = Ec + amp .* cos(phase);
        Es = Es + amp .* sin(phase);
    end

    I = 0.5 * (Ec.^2 + Es.^2);
end
