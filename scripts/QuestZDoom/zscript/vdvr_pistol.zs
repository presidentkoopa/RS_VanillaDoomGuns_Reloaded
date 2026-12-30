// Written by forge2/gun.py from the design: do not edit. Controller frame, cm: x along the aim, y left, z up.
class VDVR_Pistol : VDVR_Gun replaces Pistol
{
	Default
	{
		Tag "Pistol";
		Inventory.PickupMessage "You got the Pistol!";
		Inventory.PickupSound "vdvr/pistol/up";
		Weapon.UpSound "vdvr/pistol/x/up";
		Weapon.SlotNumber 2;
		Weapon.SelectionOrder 1900;
		Weapon.AmmoType "Clip";
		Weapon.AmmoGive 20;
		Obituary "%o was cut down by %k's Pistol.";
	}
	override void Fit()
	{
		kin = "vdvr_Pistol";
		code = "VD2"; snd = "vdvr/pistol/"; feeds = "Clip"; grip = "pistol";
		loading = MAGAZINE; works = SLIDE; modes = SINGLE;
		clipSize = 14; shotDamage = 5; pellets = 1; grabs = 2;
		spreadOne = 1.000; spreadTwo = 0.500; zeroCm = 2000.0; kickCm = 1.00; kickDeg = 4.00;
		rackCm = 4.40; boltCm = 4.40;
		muzzleAt = (16.092, 0.000, 3.042);
		portAt = (3.442, -0.350, 4.042);
		sightAt = (-3.158, 0.000, 4.642);
		knobAt = (-2.058, 0.000, 3.642);
		wellAt = (-3.008, 0.000, -9.158);
		hingeAt = (0.000, 0.000, 0.000);
		heldTopAt = (-2.043, -0.724, 1.108);
		heldAxis = (0.100, -0.040, 0.994);
		magTopAt = (-1.858, 0.000, 1.542);
		magWay = (-0.107, 0.000, -0.994);
		magGrabAt = (-2.558, 0.000, -5.558);
		restTics = 13;
		frontHand = (-0.458, 0.000, -4.858);
		Hangs(0, (14.092, 1.330, 1.092), (0.000, 0.000, 0.000), (0.002, 0.404, -3.796), 0.10, 70.0, -1, PSP_WEAPON);
		perShot = 1; chargeTics = 0; wideDeg = 5.600; highDeg = 0.000; dice = true;
		bareFist = false;
		trick = 'twirl'; smokes = true; trigAt = (3.142, 0.000, -0.658);
		boom = 0;
		loud = ",fire,magout,magin,rack,close,magup,up,dry,";
		doom2s = ",magin,magup,magout,rack,close,";
		mountAt[0] = (16.112, 0.000, 3.042); mountSize[0] = 1; mountOn[0] = 0;
		mountAt[1] = (-2.708, 0.000, 4.062); mountSize[1] = 1; mountOn[1] = 1;
		mountJoint[1] = "slide"; mountTakes[1] = ",:0.000 0.000 0.000 0,";
		comes[1] = 'VDVR_PistolSight';
		touchAt[1] = (0.018, 0.000, 0.349);
		mountAt[3] = (10.242, 1.380, 1.092); mountSize[3] = 1; mountOn[3] = 0;
		mountAt[2] = (10.742, 0.000, 0.342); mountSize[2] = 1; mountOn[2] = 0;
		mountAt[5] = (-2.558, 0.000, -9.458); mountSize[5] = 1; mountOn[5] = 2;
		mountJoint[5] = "foot"; mountTakes[5] = ",:0.000 0.000 0.000 0,";
		mountAt[6] = (-5.078, 0.000, -9.408); mountSize[6] = 1; mountOn[6] = 0;
		mountAt[7] = (14.572, 0.000, 3.042); mountSize[7] = 1; mountOn[7] = 0;
		mountJoint[7] = "thread"; mountTakes[7] = "";
		comes[7] = 'VDVR_PistolBarrel';
		touchAt[7] = (1.216, 0.000, -0.000);
		mountAt[8] = (9.692, 0.000, 0.612); mountSize[8] = 1; mountOn[8] = 0;
		mountJoint[8] = "strip"; mountTakes[8] = "";
		comes[8] = 'VDVR_PistolFront';
		touchAt[8] = (2.525, 0.001, -0.147);
		mountAt[4] = (-4.778, 0.000, -7.668); mountSize[4] = 1; mountOn[4] = 0;
		mountJoint[4] = "heel"; mountTakes[4] = "";
		comes[4] = 'VDVR_PistolStock';
		touchAt[4] = (-0.350, -0.000, -2.102);
		twinKind = 'VDVR_UacPistolTwin'; pair = true; tubes = 1; tubeBy = 0; marks = 0; hasHull = false;
		hasSuited = false;
		hasLever = true; hasSafe = true;
		stack = 14;
		counts = 0;
		hasSpin = false; hasHeat = false; hasMag = true; hasBolt = false; hasRack = true; hasTrig = true; hasSel = false; hasGlass = false; hasOff = true; hasOver = true; hasPull = true;
		casingKind = 'VDVR_PistolCasing'; magKind = 'VDVR_PistolMag'; puffKind = 'BulletPuff'; missileKind = 'None';
		flashColor = Color(255, 165, 60);
		autoLong = 68; autoShort = 57; autoFrom = 0; autoTo = 0; autoAt = (-2.591, 6.739, -32.061); canNear = true; fistAt = (-10.167, -2.305, -2.613);
	}
	static const double WRIST[] = { -11.37, 6.03, -30.07, -11.52, 5.96, -30.39, -11.92, 5.78, -31.22, -12.47, 5.50, -32.36, -13.09, 5.16, -33.61, -13.67, 4.79, -34.78, -14.13, 4.40, -35.67, -14.37, 4.03, -36.07, -14.34, 3.32, -35.87, -14.14, 2.11, -35.18, -13.85, 0.75, -34.20, -13.56, -0.39, -33.10, -13.37, -0.97, -32.07, -13.32, -0.97, -31.63, -13.19, -0.97, -30.42, -12.99, -0.97, -28.59, -12.74, -0.97, -26.30, -12.46, -0.97, -23.69, -12.17, -0.97, -20.94, -11.87, -0.97, -18.18, -11.59, -0.97, -15.57, -11.35, -0.97, -13.28, -11.15, -0.97, -11.45, -11.02, -0.97, -10.24, -10.97, -0.97, -9.80, -11.79, 1.47, -11.32, -7.98, 3.80, -15.94, -4.98, 1.67, -17.27, -4.79, 1.67, -15.48, -4.60, 1.67, -13.69, -4.45, 1.40, -14.22, -4.63, 1.67, -13.98, -5.64, 3.61, -10.41, -7.15, 6.74, -4.78, -8.86, 10.13, 1.30, -10.47, 12.88, 6.55, -11.37, 14.23, 9.59, -11.44, 13.34, 9.91, -11.07, 10.92, 8.79, -10.60, 8.39, 7.32, -10.37, 7.23, 6.59, -10.37, 7.23, 6.59, -10.37, 7.23, 6.59, -10.37, 7.23, 6.59, -10.37, 7.23, 6.59, -10.37, 7.23, 6.59, -11.07, 7.87, 7.28, -11.77, 8.83, 7.79, -11.72, 9.71, 7.21, -11.60, 10.94, 6.29, -11.41, 12.40, 5.15, -11.19, 13.98, 3.90, -10.96, 15.54, 2.63, -10.74, 16.97, 1.46, -10.55, 18.15, 0.49, -10.42, 18.94, -0.17, -10.37, 19.23, -0.41, -4.63, 1.67, -13.98, -4.68, 1.98, -14.87, -4.80, 2.74, -16.34, -4.92, 3.67, -16.67, -5.04, 5.11, -15.13, -5.19, 7.33, -12.50, -5.31, 9.98, -9.33, -5.48, 12.65, -6.14, -5.71, 14.96, -3.30, -5.90, 16.60, -1.22, -5.97, 17.23, -0.41 };
	override Vector3 AutoWrist(int k) { k = clamp(k, 0, autoLong - 1) * 3; return (WRIST[k], WRIST[k + 1], WRIST[k + 2]); }
	States
	{
	Spawn:
		VD2P A -1;
		Stop;
	Select:
		VD2G A 1 A_Up();
		Loop;
	Deselect:
		VD2G A 0;
	Lower:
		VD2G A 1 A_Down();
		Loop;
	Ready:
		VD2G A 1 A_GunReady();
		Loop;
	Fire:
		TNT1 A 0 A_JumpIf(invoker.chargeTics == 0, "Shoot");
	Build:
		VD2G A 1 { A_Build(); A_Tend(); }
		Loop;
	Gather:                                               // held, and let go (feeds.zs)
		VD2G A 1 { A_Gather(); A_Tend(); }
		Loop;
	Shoot:
		VD2G A 1 { A_Shoot(); A_Tend(); }
		VD2G AAAAAAAAAAAAA 1 A_Rest();
	Rested:
		TNT1 A 0 A_JumpIf(invoker.restMore-- > 0, "RestMore");
		TNT1 A 0 { if (invoker.full) A_ReFire(); }           // still held: on to Hold, which fires again
		TNT1 A 0 A_JumpIf(invoker.full, "Ready");             // let go
		Goto Wait1;
	RestMore:                                             // a barrel that shoots slower (mounts.py, tics)
		VD2G A 1 A_Rest();
		Goto Rested;
	Hold:
		TNT1 A 0 A_JumpIf(invoker.full, "Fire");
	Wait1:                                                // one shot a pull
		VD2G A 1 A_Tend();
		TNT1 A 0 A_ReFire();
		Goto Ready;
	Dry:
		VD2G AAAA 1 A_Tend();
	DryHold:
		VD2G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Fires(), "DryHold");
		Goto Ready;
	AltFire:
		VD2G A 1 { A_Selector(); A_Tend(); }
	AltWait:
		VD2G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Alts(), "AltWait");
		Goto Ready;
	Reload:                                               // the button is read in Tend
		VD2G A 1 A_Tend();
		Goto Ready;
	PartHand:     VD2H A -1; Stop;                        // with the avatar's body on, its gauntlets: gun.zs, Layers
	Names:        VD2Y ABCD 0; VD2N ABCDEFGH 0; Stop;
	PartMag:      VD2M A -1; Stop;
	PartBolt:     VD2B A -1; Stop;
	PartRack:     VD2C A -1; Stop;
	PartTrigger:  VD2T A -1; Stop;
	PartSelector: VD2S A -1; Stop;
	PartOff:      VD2O A -1; Stop;
	PartGlass:    VD2L A -1 Bright; Stop;
	PartFlash:    VD2F A -1 Bright; Stop;
	PartHeat:     VD2Q A -1 Bright; Stop;
	PartSpin:     VD2R A -1; Stop;
	PartTube:     VD2A A -1; Stop;                        // what is in its tube, a frame a shell gone
	PartLent:     VD2W A -1; Stop;                        // another gun's magazine in this hand (a second gun's: gun.zs, Lending)
	PartLever:    VD2Z A -1; Stop;                        // hammer, slide stop, magazine button
	PartHull:     VD2I A -1; Stop;                        // the empty in its chamber
	Names:
		VD2X A 0; VD2K A 0; VD2J A 0; VD2A BCDEFGH 0; VD2Z BCDEFGH 0; VD2C B 0; VD2G B 0; VD2Q B 0; VD2H B 0; VD2T B 0; VD2S B 0; VD2O B 0; VD2F BC 0; VD2R BCD 0; VD2U ABCDEFGHIJKLMNOP 0; VD2V ABCDEFGHIJKLMNOP 0; VD2W ABCDEFGHIJKLMNOP 0;
		Stop;
	}
}
class VDVR_PistolMag : VDVR_DroppedMag { Default { BounceSound "vdvr/pistol/magdrop"; } override void BeginPlay() { Super.BeginPlay(); thick = 1.24; } States { Spawn: VD2D A 0; Goto Super::Spawn; } }
class VDVR_PistolCasing : VDVR_Casing { Default { BounceSound "vdvr/pistol/case"; } override void BeginPlay() { Super.BeginPlay(); thick = 0.46; } States { Spawn: VD2E A 0; Goto Super::Spawn; } }
