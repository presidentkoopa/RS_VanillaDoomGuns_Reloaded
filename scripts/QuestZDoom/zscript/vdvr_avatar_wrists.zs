// WRITTEN by avatar/off_wrists.py out of the pack's own models: the wrist of the other hand where the set has it on the gun.
// cm in the gun's frame, x along the aim, y left, z up, as for a right-handed player. look: the gun's offLook (3 the magazine, 4 the pump or the fore end, 5 the slide)
class VDVR_AvatarWrists
{
	static bool, Vector3 Of(Actor g, int look)
	{
		if (look == 4 && g is "VDVR_Bfg") return true, (14.09, -0.66, -12.12);
		if (look == 41 && g is "VDVR_Bfg") return true, (14.96, 0.89, -14.38);
		if (look == 42 && g is "VDVR_Bfg") return true, (11.66, 1.12, -14.14);
		if (look == 43 && g is "VDVR_Bfg") return true, (9.48, 0.19, -13.94);
		if (look == 44 && g is "VDVR_Bfg") return true, (11.01, 0.28, -14.27);
		if (look == 45 && g is "VDVR_Bfg") return true, (14.46, 1.24, -14.72);
		if (look == 46 && g is "VDVR_Bfg") return true, (13.69, -0.13, -11.12);
		if (look == 47 && g is "VDVR_Bfg") return true, (15.72, -0.97, -11.35);
		if (look == 48 && g is "VDVR_Bfg") return true, (15.81, -4.08, -10.35);
		if (look == 49 && g is "VDVR_Bfg") return true, (14.85, -3.08, -10.63);
		if (look == 50 && g is "VDVR_Bfg") return true, (12.72, -1.07, -11.49);
		if (look == 51 && g is "VDVR_Bfg") return true, (14.09, -0.66, -12.12);
		if (look == 52 && g is "VDVR_Bfg") return true, (11.13, 1.13, -12.57);
		if (look == 53 && g is "VDVR_Bfg") return true, (12.62, -0.99, -12.51);
		if (look == 54 && g is "VDVR_Bfg") return true, (12.59, -0.66, -12.12);
		if (look == 55 && g is "VDVR_Bfg") return true, (11.26, 0.51, -12.77);
		if (look == 3 && g is "VDVR_Chaingun") return true, (15.26, 6.71, -6.38);
		if (look == 4 && g is "VDVR_Chaingun") return true, (26.91, 1.32, -14.48);
		if (look == 41 && g is "VDVR_Chaingun") return true, (26.91, 1.32, -14.47);
		if (look == 42 && g is "VDVR_Chaingun") return true, (29.38, 1.74, -14.79);
		if (look == 43 && g is "VDVR_Chaingun") return true, (25.21, 0.35, -14.76);
		if (look == 44 && g is "VDVR_Chaingun") return true, (27.31, -0.13, -14.06);
		if (look == 45 && g is "VDVR_Chaingun") return true, (29.63, 1.74, -14.79);
		if (look == 46 && g is "VDVR_Chaingun") return true, (26.94, -0.23, -12.44);
		if (look == 47 && g is "VDVR_Chaingun") return true, (28.97, -0.97, -12.54);
		if (look == 48 && g is "VDVR_Chaingun") return true, (26.96, -2.20, -12.12);
		if (look == 49 && g is "VDVR_Chaingun") return true, (28.07, -3.53, -12.03);
		if (look == 50 && g is "VDVR_Chaingun") return true, (26.21, -1.27, -12.53);
		if (look == 51 && g is "VDVR_Chaingun") return true, (27.08, -0.66, -14.31);
		if (look == 52 && g is "VDVR_Chaingun") return true, (25.76, 0.22, -14.91);
		if (look == 53 && g is "VDVR_Chaingun") return true, (25.52, 1.23, -14.80);
		if (look == 54 && g is "VDVR_Chaingun") return true, (25.91, 0.50, -14.71);
		if (look == 55 && g is "VDVR_Chaingun") return true, (25.76, 0.22, -14.91);
		if (look == 3 && g is "VDVR_Pistol") return true, (-10.14, -0.97, -2.04);
		if (look == 5 && g is "VDVR_Pistol") return true, (-5.97, 7.23, 6.59);
		if (look == 4 && g is "VDVR_Pistol") return true, (-1.35, 6.47, -4.44);
		if (look == 3 && g is "VDVR_Plasma") return true, (9.27, 5.48, -2.30);
		if (look == 4 && g is "VDVR_Plasma") return true, (36.96, -3.91, -6.17);
		if (look == 4 && g is "VDVR_Rocket") return true, (29.85, -1.18, -4.44);
		if (look == 41 && g is "VDVR_Rocket") return true, (31.30, 0.89, -10.39);
		if (look == 42 && g is "VDVR_Rocket") return true, (31.06, 1.24, -10.73);
		if (look == 43 && g is "VDVR_Rocket") return true, (27.62, -1.59, -9.74);
		if (look == 44 && g is "VDVR_Rocket") return true, (29.46, -1.61, -9.71);
		if (look == 45 && g is "VDVR_Rocket") return true, (31.06, 1.24, -10.73);
		if (look == 46 && g is "VDVR_Rocket") return true, (29.85, -1.19, -4.45);
		if (look == 47 && g is "VDVR_Rocket") return true, (32.32, -0.97, -5.04);
		if (look == 48 && g is "VDVR_Rocket") return true, (29.85, -1.39, -4.72);
		if (look == 49 && g is "VDVR_Rocket") return true, (31.18, -3.35, -4.71);
		if (look == 50 && g is "VDVR_Rocket") return true, (29.32, -1.27, -5.03);
		if (look == 51 && g is "VDVR_Rocket") return true, (28.19, -1.77, -8.94);
		if (look == 52 && g is "VDVR_Rocket") return true, (22.73, 1.13, -9.58);
		if (look == 53 && g is "VDVR_Rocket") return true, (29.28, -3.15, -8.95);
		if (look == 54 && g is "VDVR_Rocket") return true, (24.22, -0.68, -9.10);
		if (look == 55 && g is "VDVR_Rocket") return true, (30.28, -2.39, -4.61);
		if (look == 4 && g is "VDVR_Saw") return true, (19.59, 7.49, 1.30);
		if (look == 4 && g is "VDVR_Shotgun") return true, (38.74, 0.92, -9.29);
		if (look == 4 && g is "VDVR_Super") return true, (31.67, -2.31, -7.58);
		if (look == 3 && g is "VDVR_UacPistol") return true, (-6.11, 7.02, -5.78);
		if (look == 5 && g is "VDVR_UacPistol") return true, (-6.17, 7.53, 6.04);
		if (look == 4 && g is "VDVR_UacPistol") return true, (-0.70, 6.51, -5.63);
		return false, (0, 0, 0);
	}
}
