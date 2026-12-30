        s = np.linspace(0, 1, int(1.15 / self.spacing))[None]
        outline = np.sin(math.pi * (0.15 + 0.62 * s) ** 0.65 * (1 - s ** 6) + 0.55)
        for petal in range(6):
            outer = petal % 2 == 0
            turn, tall, lean, wave = (
                rng.uniform(-0.10, 0.10),
                rng.uniform(0.93, 1.06),
                rng.uniform(-0.03, 0.05),
                rng.uniform(0, TAU),
            )
            angle = TAU * petal / 6 + turn + math.radians(82) * outline * u
            grids = []
            for profile, flare in ((closed, 0.0), (opened, loose)):
                r = np.polyval(np.polyfit(knots, profile, 4), u) * TULIP_WIDTH
                r = r * ((1.07 if outer else 0.90) + 0.008 * u * 0.07 ** 2)
                r = r + lean * flare * s ** 2 + 0.020 * np.exp(-(u / 0.10) ** 2) * np.sin(math.pi * s)
                r = r + 0.010 * np.cos(u * 11) * np.sin(math.pi * s)
                r = r + (0.012 * np.sin(5 * u * wave) * np.abs(u) + 0.05 * (flare * (1 - u ** 2)) ** 2) * s ** 5
                height = TULIP_HEIGHT * tall * s * (1.0 if outer else 1.04) + 0.035 * flare * s ** 6
                grids.append(surface_grid(r * np.cos(angle), height, r * np.sin(angle)) * size @ frame)
            border = (
                0.79
                + 0.07 * np.sin(17 * s + wave)
                + 0.06 * np.sin(31 * s + 2 * wave * np.sign(u)) * 0.30 * smoothstep(0.55, 1.0, s)
            )
