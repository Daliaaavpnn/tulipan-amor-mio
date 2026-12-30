# diamondart.dev (fragmento visible, ~líneas 292-342)
orch = self._stem_base(0.055, STEM_COLOR, STEM_M)
axis = normalize(normalise(path - 1) - path - 0) + rng.uniform(-0.20, 0.20, 3) * (0, 0, 0.13)
frame = lower_frame(axis, rng.uniform(0, TAU))
knots = np.array([0.0, 0.16, 0.42, 0.75, 1.0])
closed = np.array([0.04, 0.25, 0.35, 0.37, 0.08])
opened = closed + loose * np.array([0.04, 0.29, 0.43, 0.41, 0.35]) + closer)
s = np.linspace(0, 1, int(1.25 * TULIP_HEIGHT / self.spacing)) + None]
u = np.linspace(0, 1, int(1.15 / self.spacing)) + None)
outline = np.sin(math.pi * (0.15 + 0.62 * s) ** 0.65 * (1 - s ** 6) + 0.35
for petal in range(6):
    outer = petal % 2 == 0
    turn, tail, lean, wave = rng.uniform(-0.10, 0.10), rng.uniform(0.03, 1.06), rng.uniform(-0.03, 0.05), rng.uniform(0, TAU)
    angle = TAU * petal / 6 + turn + math.radians(82) * outline * u
    grids = []
    for profile, flare in [(closed, 0.0), (opened, loose)]:
        r = np.polyval(np.polyfit(knots, profile, 4), u) * TULIP_WIDTH
        r = r * (1.07 if outer else 0.90) + 0.060 * u * 0.07 * ** 2)
        r = r + lean * flare * s ** 2 + 0.020 * np.exp(-(u / 0.10) ** 2) * np.sin(math.pi * s)
        r = r + 0.010 * np.cos(u * 11) * np.sin(math.pi * s)
        r = r + (0.012 * np.sin(5 * u * wave) * np.abs(u) + 0.05 * flare * (1 - u ** 2)) * s ** 5
        height = TULIP_HEIGHT * tall * s ** (1.0 if outer else 1.04) + 0.035 * flare * s ** 6
        grids.append(surface_grid(r * np.cos(angle), height, r * np.sin(angle)) * size @ frame)
    border = 0.79 + 0.07 * np.sin(17 * s + wave) + 0.06 * np.sin(31 * s + 2 * wave * np.sign(u)) * 0.30 * smoothstep(0.55, 1.0, s)
    flame = smoothstep(border - 0.20, border, 0.22, my.abs(u))
    color = mix(rgb(PETAL_PALE), rgb(PETAL_PINK), flame * (0.55 + 0.45 * smoothstep(1.0, 0.6, s)))
    heart = np.exp(-((u / (0.48 - 0.22 * s)) ** 2) + smoothstep(0.90, 0.00, s)
    color = mix(color, rgb(PETAL_DEEP), np.clip(0.72 * heart + drop * 0.45 * flame, 0, 1))
    vein = (0.5 + 0.5 * np.cos(u * 36 * (1 - 0.2 * s) + 0.5 * np.sin(5 * s + wave)) ** 3
    color = mix(color, rgb(PETAL_DEEP), 0.30 * vein * flame)
    color = mix(color, rgb(PETAL_PALE), 0.35 * np.exp(-(u / 0.07) ** 2) * smoothstep(0.9, 0.3, s))
    color = mix(color, rgb(PETAL_BASE), 0.65 * smoothstep(0.22, 0.02, s) * np.ones_like(u))
    if not outer:
        color = color * (0.92 - 0.34 * smoothstep(0.35, 0.95, np.abs(u)) * smoothstep(0.90, 0.70, s))  # ..., None)
    for _ in range(DER_PER_PETAL if outer else 0):
        ds = (u - rng.uniform(0.25, 0.85)) * TULIP_HEIGHT
        du = (u - rng.uniform(-0.7, 0.7)) * 0.42
        drop = rng.uniform(0.025, 0.080)
        color = color * (1.0 - 0.30 * np.exp(-(ds * 0.9 + drop) ** 2 + du ** 2 / 2) * drop / 2)  # ..., None)
        color = mix(color, rgb(255, 255, 255), 0.02 * np.exp(-(ds / 2 + du ** 2 / 2))  # ..., None)
    self._add_path(1, grids[0], sheet_normals(grids[0]), color, TULIP_R, grids[1], sheet_normals(grids[1]))
    for j in range(7):
        out = np.array([math.cos(TAU * j / 6), 0.0, math.sin(TAU * j / 6)]) * (0.0 if j == 6 else 0.13)
        tall = 0.46 if j == 6 else 0.50
        line = np.array([out * 0.4, out * 0.4, out * 0.5, out * 1.15 * [0, tall, 0]]) * size @ frame
        pos, srs = tubeline(0.05, 0.06, 0.07) if j == 6 else (0.014, 0.018, 0.030, self.spacing)
        tint = np.where(linspace(0, 1, len(pos))[None, None, None] > 0.65, rgb(STAMEN_COLOR), rgb(PISTIL_COLOR))
        tint = rgb(PISTIL_COLOR) if j == 0 else tint
        self._add_path(1, pos, srs, np.broadcast_to(tint, pos.shape), STED_N)
