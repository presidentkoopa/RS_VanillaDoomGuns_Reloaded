// Written by forge2/gun.py from the design: do not edit. Controller frame, cm: x along the aim, y left, z up.
class VDVR_UacPistol : VDVR_Pistol
{
	Default
	{
		Tag "Pistol";
		Inventory.PickupMessage "You got the Pistol!";
		Inventory.PickupSound "vdvr/uacpistol/up";
		Weapon.UpSound "vdvr/uacpistol/x/up";
		Weapon.SlotNumber -1;
		Weapon.SelectionOrder 9999;
		+WEAPON.CHEATNOTWEAPON +WEAPON.NOAUTOSWITCHTO +INVENTORY.UNDROPPABLE;
		Weapon.AmmoType "Clip";
		Weapon.AmmoGive 20;
		Obituary "%o was cut down by %k's Pistol.";
	}
	override void Fit()
	{
		kin = "vdvr_UacPistol";
		code = "VD9"; snd = "vdvr/uacpistol/"; feeds = "Clip"; grip = "pistol";
		loading = MAGAZINE; works = SLIDE; modes = SINGLE;
		clipSize = 14; shotDamage = 5; pellets = 1; grabs = 2;
		spreadOne = 1.000; spreadTwo = 0.500; zeroCm = 2000.0; kickCm = 1.00; kickDeg = 4.00;
		rackCm = 4.40; boltCm = 4.40;
		muzzleAt = (15.302, 0.000, 3.042);
		portAt = (2.742, -0.350, 4.042);
		sightAt = (-3.658, 0.000, 4.702);
		knobAt = (-2.058, 0.000, 3.642);
		wellAt = (-3.008, 0.000, -9.158);
		hingeAt = (0.000, 0.000, 0.000);
		heldTopAt = (-2.225, -0.758, 1.658);
		heldAxis = (0.114, -0.066, 0.991);
		magTopAt = (-1.858, 0.000, 1.542);
		magWay = (-0.107, 0.000, -0.994);
		magGrabAt = (-2.558, 0.000, -5.558);
		ownMag = "uacpistol";
		restTics = 13;
		frontHand = (-0.458, 0.000, -4.858);
		Hangs(0, (11.492, 1.360, 0.742), (0.000, 0.000, 0.000), (-0.000, 0.333, -4.630), 0.00, 70.0, -1, PSP_WEAPON);
		perShot = 1; chargeTics = 0; wideDeg = 5.600; highDeg = 0.000; dice = true;
		bareFist = false;
		trick = 'twirl'; smokes = true; trigAt = (3.142, 0.000, -0.658);
		boom = 0;
		loud = ",fire,magout,magin,rack,close,magup,up,dry,";
		doom2s = ",magin,magup,magout,rack,close,";
		mountAt[0] = (15.322, 0.000, 3.042); mountSize[0] = 1; mountOn[0] = 0;
		mountAt[1] = (-3.058, 0.000, 4.092); mountSize[1] = 1; mountOn[1] = 1;
		mountJoint[1] = "slide"; mountTakes[1] = ",:0.000 0.000 0.000 0,";
		comes[1] = 'VDVR_UacPistolSight';
		touchAt[1] = (0.039, -0.000, 0.320);
		mountAt[3] = (11.742, 1.350, 0.742); mountSize[3] = 1; mountOn[3] = 0;
		mountAt[2] = (11.342, 0.000, 0.262); mountSize[2] = 1; mountOn[2] = 0;
		mountAt[5] = (-2.558, 0.000, -9.358); mountSize[5] = 1; mountOn[5] = 2;
		mountJoint[5] = "foot"; mountTakes[5] = ",:0.000 0.000 0.000 0,";
		mountAt[6] = (-5.308, 0.000, -8.008); mountSize[6] = 1; mountOn[6] = 0;
		mountAt[7] = (14.472, 0.000, 3.042); mountSize[7] = 1; mountOn[7] = 0;
		mountJoint[7] = "thread"; mountTakes[7] = "";
		comes[7] = 'VDVR_UacPistolBarrel';
		touchAt[7] = (0.664, -0.000, -0.000);
		mountAt[8] = (8.892, 0.000, 0.582); mountSize[8] = 1; mountOn[8] = 0;
		mountJoint[8] = "strip"; mountTakes[8] = "";
		comes[8] = 'VDVR_UacPistolFront';
		touchAt[8] = (2.800, 0.000, -0.175);
		mountAt[4] = (-4.808, 0.000, -7.108); mountSize[4] = 1; mountOn[4] = 0;
		mountJoint[4] = "heel"; mountTakes[4] = "";
		comes[4] = 'VDVR_UacPistolStock';
		touchAt[4] = (-0.373, 0.001, -0.023);
		twinKind = 'None'; pair = true; tubes = 1; tubeBy = 0; marks = 0; hasHull = false;
		hasSuited = false;
		hasLever = true; hasSafe = true;
		stack = 14;
		counts = 0;
		hasSpin = false; hasHeat = false; hasMag = true; hasBolt = false; hasRack = true; hasTrig = true; hasSel = false; hasGlass = false; hasOff = true; hasOver = true; hasPull = true;
		casingKind = 'VDVR_UacPistolCasing'; magKind = 'VDVR_UacPistolMag'; puffKind = 'BulletPuff'; missileKind = 'None';
		flashColor = Color(255, 165, 60);
		autoLong = 68; autoShort = 57; autoFrom = 0; autoTo = 0; autoAt = (-2.591, 6.739, -32.061); canNear = true; fistAt = (-1.989, -7.958, -6.652);
	}
	static const double WRIST[] = { -11.37, 6.03, -30.07, -11.52, 5.96, -30.39, -11.92, 5.78, -31.22, -12.47, 5.50, -32.36, -13.09, 5.16, -33.61, -13.67, 4.79, -34.78, -14.13, 4.40, -35.67, -14.37, 4.03, -36.07, -14.34, 3.32, -35.87, -14.14, 2.11, -35.18, -13.85, 0.75, -34.20, -13.56, -0.39, -33.10, -13.37, -0.97, -32.07, -13.32, -0.97, -31.63, -13.19, -0.97, -30.42, -12.99, -0.97, -28.59, -12.74, -0.97, -26.30, -12.46, -0.97, -23.69, -12.17, -0.97, -20.94, -11.87, -0.97, -18.18, -11.59, -0.97, -15.57, -11.35, -0.97, -13.28, -11.15, -0.97, -11.45, -11.02, -0.97, -10.24, -10.97, -0.97, -9.80, -11.79, 1.47, -11.32, -7.98, 3.80, -15.94, -4.98, 1.67, -17.27, -4.79, 1.67, -15.48, -4.60, 1.67, -13.69, -4.45, 1.40, -14.22, -4.63, 1.67, -13.98, -5.64, 3.61, -10.41, -7.15, 6.74, -4.78, -8.86, 10.13, 1.30, -10.47, 12.88, 6.55, -11.37, 14.23, 9.59, -11.44, 13.34, 9.91, -11.07, 10.92, 8.79, -10.60, 8.39, 7.32, -10.37, 7.23, 6.59, -10.37, 7.23, 6.59, -10.37, 7.23, 6.59, -10.37, 7.23, 6.59, -10.37, 7.23, 6.59, -10.37, 7.23, 6.59, -11.07, 7.87, 7.28, -11.77, 8.83, 7.79, -11.72, 9.71, 7.21, -11.60, 10.94, 6.29, -11.41, 12.40, 5.15, -11.19, 13.98, 3.90, -10.96, 15.54, 2.63, -10.74, 16.97, 1.46, -10.55, 18.15, 0.49, -10.42, 18.94, -0.17, -10.37, 19.23, -0.41, -4.63, 1.67, -13.98, -4.68, 1.98, -14.87, -4.80, 2.74, -16.34, -4.92, 3.67, -16.67, -5.04, 5.11, -15.13, -5.19, 7.33, -12.50, -5.31, 9.98, -9.33, -5.48, 12.65, -6.14, -5.71, 14.96, -3.30, -5.90, 16.60, -1.22, -5.97, 17.23, -0.41 };
	override Vector3 AutoWrist(int k) { k = clamp(k, 0, autoLong - 1) * 3; return (WRIST[k], WRIST[k + 1], WRIST[k + 2]); }
	States
	{
	Spawn:
		VD9P A -1;
		Stop;
	Select:
		VD9G A 1 A_Up();
		Loop;
	Deselect:
		VD9G A 0;
	Lower:
		VD9G A 1 A_Down();
		Loop;
	Ready:
		VD9G A 1 A_GunReady();
		Loop;
	Fire:
		TNT1 A 0 A_JumpIf(invoker.chargeTics == 0, "Shoot");
	Build:
		VD9G A 1 { A_Build(); A_Tend(); }
		Loop;
	Gather:                                               // held, and let go (feeds.zs)
		VD9G A 1 { A_Gather(); A_Tend(); }
		Loop;
	Shoot:
		VD9G A 1 { A_Shoot(); A_Tend(); }
		VD9G AAAAAAAAAAAAA 1 A_Rest();
	Rested:
		TNT1 A 0 A_JumpIf(invoker.restMore-- > 0, "RestMore");
		TNT1 A 0 { if (invoker.full) A_ReFire(); }           // still held: on to Hold, which fires again
		TNT1 A 0 A_JumpIf(invoker.full, "Ready");             // let go
		Goto Wait1;
	RestMore:                                             // a barrel that shoots slower (mounts.py, tics)
		VD9G A 1 A_Rest();
		Goto Rested;
	Hold:
		TNT1 A 0 A_JumpIf(invoker.full, "Fire");
	Wait1:                                                // one shot a pull
		VD9G A 1 A_Tend();
		TNT1 A 0 A_ReFire();
		Goto Ready;
	Dry:
		VD9G AAAA 1 A_Tend();
	DryHold:
		VD9G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Fires(), "DryHold");
		Goto Ready;
	AltFire:
		VD9G A 1 { A_Selector(); A_Tend(); }
	AltWait:
		VD9G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Alts(), "AltWait");
		Goto Ready;
	Reload:                                               // the button is read in Tend
		VD9G A 1 A_Tend();
		Goto Ready;
	PartHand:     VD9H A -1; Stop;                        // with the avatar's body on, its gauntlets: gun.zs, Layers
	Names:        VD9Y ABCD 0; VD9N ABCDEFGH 0; Stop;
	PartMag:      VD9M A -1; Stop;
	PartBolt:     VD9B A -1; Stop;
	PartRack:     VD9C A -1; Stop;
	PartTrigger:  VD9T A -1; Stop;
	PartSelector: VD9S A -1; Stop;
	PartOff:      VD9O A -1; Stop;
	PartGlass:    VD9L A -1 Bright; Stop;
	PartFlash:    VD9F A -1 Bright; Stop;
	PartHeat:     VD9Q A -1 Bright; Stop;
	PartSpin:     VD9R A -1; Stop;
	PartTube:     VD9A A -1; Stop;                        // what is in its tube, a frame a shell gone
	PartLent:     VD9W A -1; Stop;                        // another gun's magazine in this hand (a second gun's: gun.zs, Lending)
	PartLever:    VD9Z A -1; Stop;                        // hammer, slide stop, magazine button
	PartHull:     VD9I A -1; Stop;                        // the empty in its chamber
	Names:
		VD9X A 0; VD9K A 0; VD9J A 0; VD9A BCDEFGH 0; VD9Z BCDEFGH 0; VD9C B 0; VD9G B 0; VD9Q B 0; VD9H B 0; VD9T B 0; VD9S B 0; VD9O B 0; VD9F BC 0; VD9R BCD 0; VD9U ABCDEFGHIJKLMNOP 0; VD9V ABCDEFGHIJKLMNOP 0; VD9W ABCDEFGHIJKLMNOP 0;
		Stop;
	}
}
class VDVR_UacPistolMag : VDVR_DroppedMag { Default { BounceSound "vdvr/uacpistol/magdrop"; } override void BeginPlay() { Super.BeginPlay(); thick = 1.22; } States { Spawn: VD9D A 0; Goto Super::Spawn; } }
class VDVR_UacPistolCasing : VDVR_Casing { Default { BounceSound "vdvr/uacpistol/case"; } override void BeginPlay() { Super.BeginPlay(); thick = 0.46; } States { Spawn: VD9E A 0; Goto Super::Spawn; } }
