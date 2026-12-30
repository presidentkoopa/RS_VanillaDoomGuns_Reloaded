// Written by forge2/gun.py from the design: do not edit. Controller frame, cm: x along the aim, y left, z up.
class VDVR_Plasma : VDVR_Gun replaces PlasmaRifle
{
	Default
	{
		Tag "Plasma Rifle";
		Inventory.PickupMessage "You got the plasma gun!";
		Inventory.PickupSound "vdvr/plasma/up";
		Weapon.UpSound "vdvr/plasma/x/up";
		Weapon.SlotNumber 6;
		Weapon.SelectionOrder 100;
		Weapon.AmmoType "Cell";
		Weapon.AmmoGive 40;
		Obituary "%o was cut down by %k's Plasma Rifle.";
	}
	override void Fit()
	{
		kin = "vdvr_Plasma";
		code = "VD7"; snd = "vdvr/plasma/"; feeds = "Cell"; grip = "plasma";
		loading = MAGAZINE; works = HANDLE; modes = FULLAUTO;
		clipSize = 40; shotDamage = 15; pellets = 1; grabs = 2;
		spreadOne = 0.500; spreadTwo = 0.150; zeroCm = 2000.0; kickCm = 0.50; kickDeg = 0.40;
		rackCm = 0.00; boltCm = 0.00;
		muzzleAt = (70.644, 0.000, 8.597);
		portAt = (0.000, 0.000, 0.000);
		sightAt = (10.644, 0.000, 15.797);
		knobAt = (0.000, 0.000, 0.000);
		wellAt = (16.644, 0.000, -1.603);
		hingeAt = (0.000, 0.000, 0.000);
		heldTopAt = (-0.194, 1.221, 1.656);
		heldAxis = (0.208, 0.000, 0.978);
		magTopAt = (16.644, 0.000, 5.447);
		magWay = (0.000, 0.000, -1.000);
		magGrabAt = (16.944, 0.000, -2.053);
		restTics = 2;
		frontHand = (39.894, 0.000, 1.847);
		Hangs(0, (22.394, 3.420, 8.347), (-18.000, 0.000, 0.000), (-9.000, 0.339, -1.290), 0.45, 24.0, -1, PSP_WEAPON);
		Hangs(1, (23.494, 3.880, 4.127), (0.000, 0.000, 0.000), (0.000, 0.000, -3.709), 0.00, 75.0, -1, PSP_WEAPON);
		perShot = 1; chargeTics = 0; wideDeg = 0.000; highDeg = 0.000; dice = false;
		bareFist = false;
		trick = 'None'; smokes = false; trigAt = (2.544, 0.000, -0.553);
		boom = 5;
		loud = ",fire,magout,magin,magup,up,dry,";
		doom2s = ",magin,magup,magout,";
		mountAt[0] = (70.644, 0.000, 8.597); mountSize[0] = 2; mountOn[0] = 0;
		mountAt[1] = (10.269, 0.000, 15.392); mountSize[1] = 2; mountOn[1] = 0;
		mountAt[3] = (61.794, 4.200, 2.747); mountSize[3] = 2; mountOn[3] = 0;
		mountAt[2] = (61.644, 0.000, -1.153); mountSize[2] = 2; mountOn[2] = 0;
		mountAt[4] = (-10.026, 0.000, 5.597); mountSize[4] = 2; mountOn[4] = 0;
		mountJoint[4] = "screws"; mountTakes[4] = ",cover:0.000 0.000 0.000 0,flat:-2.500 0.000 0.000 0,tenon:-2.500 0.000 0.000 0,tenontall:-2.500 0.000 0.000 0,bed:-2.500 0.000 0.000 0,";
		comes[4] = 'VDVR_PlasmaStock';
		touchAt[4] = (-0.335, 0.004, 0.448);
		mountAt[6] = (-1.056, 3.240, 3.797); mountSize[6] = 2; mountOn[6] = 0;
		mountAt[5] = (18.894, 0.000, -6.028); mountSize[5] = 2; mountOn[5] = 2;
		mountJoint[5] = "cell"; mountTakes[5] = ",:0.000 0.000 0.000 0,";
		mountAt[7] = (54.144, 0.000, 5.597); mountSize[7] = 2; mountOn[7] = 0;
		mountJoint[7] = "plate"; mountTakes[7] = "";
		comes[7] = 'VDVR_PlasmaBarrel';
		touchAt[7] = (13.200, 0.002, 0.138);
		mountAt[8] = (39.894, 0.000, 5.597); mountSize[8] = 2; mountOn[8] = 0;
		mountJoint[8] = "winding"; mountTakes[8] = "";
		comes[8] = 'VDVR_PlasmaFront';
		touchAt[8] = (-0.140, 0.001, 0.046);
		spinRate = 26.00; spinAt = (61.644, 0.000, 8.597); chambers = 0;
		twinKind = 'VDVR_PlasmaTwin'; pair = false; tubes = 7; tubeBy = 0; marks = 0; hasHull = false;
		hasSuited = false;
		hasLever = false; hasSafe = false;
		stack = 10;
		counts = 0;
		hasSpin = true; hasHeat = false; hasMag = true; hasBolt = false; hasRack = false; hasTrig = true; hasSel = false; hasGlass = false; hasOff = true; hasOver = false; hasPull = true;
		casingKind = 'None'; magKind = 'VDVR_PlasmaMag'; puffKind = 'BulletPuff'; missileKind = 'PlasmaBall';
		flashColor = Color(80, 110, 255);
		restAfter = 20;
		autoLong = 54; autoShort = 43; autoFrom = 0; autoTo = 0; autoAt = (18.622, 7.234, -26.303); canNear = true; fistAt = (-7.379, -5.976, -4.739);
	}
	static const double WRIST[] = { 11.28, 12.48, -26.30, 11.12, 12.41, -26.62, 10.72, 12.22, -27.45, 10.17, 11.95, -28.59, 9.56, 11.61, -29.84, 8.97, 11.23, -31.01, 8.52, 10.84, -31.90, 8.28, 10.48, -32.30, 8.31, 9.76, -32.10, 8.54, 8.55, -31.41, 8.85, 7.20, -30.43, 9.13, 6.05, -29.33, 9.28, 5.48, -28.30, 9.28, 5.48, -27.86, 9.28, 5.48, -26.64, 9.28, 5.48, -24.80, 9.28, 5.48, -22.50, 9.28, 5.48, -19.88, 9.28, 5.48, -17.10, 9.28, 5.48, -14.33, 9.28, 5.48, -11.71, 9.28, 5.48, -9.40, 9.28, 5.48, -7.56, 9.28, 5.48, -6.34, 9.28, 5.48, -5.90, 8.62, 8.01, -7.38, 13.35, 5.16, -13.02, 15.45, 1.85, -13.83, 15.45, 1.85, -12.03, 15.45, 1.85, -10.23, 15.45, 1.80, -10.18, 15.45, 1.85, -10.53, 15.13, 2.57, -11.48, 15.45, 3.35, -12.23, 17.21, 3.77, -12.09, 19.72, 4.26, -12.02, 22.69, 4.69, -12.11, 25.87, 4.96, -12.31, 29.06, 5.02, -12.47, 32.04, 4.97, -12.51, 34.56, 4.94, -12.41, 36.31, 5.01, -12.25, 36.96, 5.09, -12.17, 15.45, 1.85, -10.53, 15.14, 2.27, -11.24, 14.83, 3.14, -12.55, 15.45, 3.85, -13.23, 17.69, 4.43, -13.12, 21.14, 5.12, -13.13, 25.18, 5.63, -13.35, 29.33, 5.82, -13.55, 33.10, 5.85, -13.51, 35.88, 5.96, -13.30, 36.96, 6.09, -13.17 };
	override Vector3 AutoWrist(int k) { k = clamp(k, 0, autoLong - 1) * 3; return (WRIST[k], WRIST[k + 1], WRIST[k + 2]); }
	States
	{
	Spawn:
		VD7P A -1;
		Stop;
	Select:
		VD7G A 1 A_Up();
		Loop;
	Deselect:
		VD7G A 0;
	Lower:
		VD7G A 1 A_Down();
		Loop;
	Ready:
		VD7G A 1 A_GunReady();
		Loop;
	Fire:
		TNT1 A 0 A_JumpIf(invoker.chargeTics == 0, "Shoot");
	Build:
		VD7G A 1 { A_Build(); A_Tend(); }
		Loop;
	Gather:                                               // held, and let go (feeds.zs)
		VD7G A 1 { A_Gather(); A_Tend(); }
		Loop;
	Shoot:
		VD7G A 1 { A_Shoot(); A_Tend(); }
		VD7G AA 1 A_Rest();
	Rested:
		TNT1 A 0 A_JumpIf(invoker.restMore-- > 0, "RestMore");
		TNT1 A 0 { if (invoker.full) A_ReFire(); }           // still held: on to Hold, which fires again
		TNT1 A 0 A_JumpIf(invoker.full, "Ready");             // let go
		Goto Wait1;
	RestMore:                                             // a barrel that shoots slower (mounts.py, tics)
		VD7G A 1 A_Rest();
		Goto Rested;
	Hold:
		TNT1 A 0 A_JumpIf(invoker.full, "Fire");
	Wait1:                                                // one shot a pull
		VD7G A 1 A_Tend();
		TNT1 A 0 A_ReFire();
		Goto Ready;
	Dry:
		VD7G AAAA 1 A_Tend();
	DryHold:
		VD7G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Fires(), "DryHold");
		Goto Ready;
	AltFire:
		VD7G A 1 { A_Selector(); A_Tend(); }
	AltWait:
		VD7G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Alts(), "AltWait");
		Goto Ready;
	Reload:                                               // the button is read in Tend
		VD7G A 1 A_Tend();
		Goto Ready;
	PartHand:     VD7H A -1; Stop;                        // with the avatar's body on, its gauntlets: gun.zs, Layers
	Names:        VD7Y ABCD 0; VD7N ABCDEFGH 0; Stop;
	PartMag:      VD7M A -1; Stop;
	PartBolt:     VD7B A -1; Stop;
	PartRack:     VD7C A -1; Stop;
	PartTrigger:  VD7T A -1; Stop;
	PartSelector: VD7S A -1; Stop;
	PartOff:      VD7O A -1; Stop;
	PartGlass:    VD7L A -1 Bright; Stop;
	PartFlash:    VD7F A -1 Bright; Stop;
	PartHeat:     VD7Q A -1 Bright; Stop;
	PartSpin:     VD7R A -1; Stop;
	PartTube:     VD7A A -1; Stop;                        // what is in its tube, a frame a shell gone
	PartLent:     VD7W A -1; Stop;                        // another gun's magazine in this hand (a second gun's: gun.zs, Lending)
	PartLever:    VD7Z A -1; Stop;                        // hammer, slide stop, magazine button
	PartHull:     VD7I A -1; Stop;                        // the empty in its chamber
	Names:
		VD7X A 0; VD7K A 0; VD7J A 0; VD7A BCDEFGH 0; VD7Z BCDEFGH 0; VD7C B 0; VD7G B 0; VD7Q B 0; VD7H B 0; VD7T B 0; VD7S B 0; VD7O B 0; VD7F BC 0; VD7R BCD 0; VD7U ABCDEFGHIJKLMNOP 0; VD7V ABCDEFGHIJKLMNOP 0; VD7W ABCDEFGHIJKLMNOP 0;
		Stop;
	}
}
class VDVR_PlasmaMag : VDVR_DroppedMag { Default { BounceSound "vdvr/plasma/magdrop"; } override void BeginPlay() { Super.BeginPlay(); thick = 1.95; } States { Spawn: VD7D A 0; Goto Super::Spawn; } }
class VDVR_PlasmaCasing : VDVR_Casing { Default { BounceSound "vdvr/plasma/case"; } override void BeginPlay() { Super.BeginPlay(); thick = 0.48; } States { Spawn: VD7E A 0; Goto Super::Spawn; } }
