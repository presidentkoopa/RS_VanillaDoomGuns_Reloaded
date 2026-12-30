// Written by forge2/gun.py from the design: do not edit. Controller frame, cm: x along the aim, y left, z up.
class VDVR_Chaingun : VDVR_Gun replaces Chaingun
{
	Default
	{
		Tag "Chaingun";
		Inventory.PickupMessage "You got the chaingun!";
		Inventory.PickupSound "vdvr/chaingun/up";
		Weapon.UpSound "vdvr/chaingun/x/up";
		Weapon.SlotNumber 4;
		Weapon.SelectionOrder 700;
		Weapon.AmmoType "Clip";
		Weapon.AmmoGive 20;
		Obituary "%o was cut down by %k's Chaingun.";
	}
	override void Fit()
	{
		kin = "vdvr_Chaingun";
		code = "VD5"; snd = "vdvr/chaingun/"; feeds = "Clip"; grip = "chaingun";
		loading = MAGAZINE; works = HANDLE; modes = FULLAUTO;
		clipSize = 100; shotDamage = 5; pellets = 1; grabs = 2;
		spreadOne = 1.100; spreadTwo = 0.450; zeroCm = 2000.0; kickCm = 0.70; kickDeg = 0.50;
		rackCm = 0.00; boltCm = 0.00;
		muzzleAt = (70.353, 0.000, 11.450);
		portAt = (29.853, -3.200, 6.020);
		sightAt = (20.553, 0.000, 15.170);
		knobAt = (0.000, 0.000, 0.000);
		wellAt = (21.003, 0.000, -3.880);
		hingeAt = (0.000, 0.000, 0.000);
		heldTopAt = (0.385, 0.955, 4.907);
		heldAxis = (0.208, 0.000, 0.978);
		magTopAt = (21.003, 0.000, 3.920);
		magWay = (0.000, 0.000, -1.000);
		magGrabAt = (21.003, 0.000, -5.380);
		restTics = 3;
		frontHand = (34.253, 0.000, -6.905);
		Hangs(0, (-1.597, 2.700, 2.120), (8.350, 0.500, -0.450), (4.196, 1.644, -0.634), 0.60, 16.0, -1, PSP_WEAPON);
		Hangs(1, (-1.597, -2.700, 2.120), (8.350, -0.500, -0.450), (4.293, -1.755, -0.647), 0.60, 16.0, -1, PSP_WEAPON);
		perShot = 1; chargeTics = 0; wideDeg = 5.600; highDeg = 0.000; dice = true;
		bareFist = false;
		trick = 'None'; smokes = true; trigAt = (2.478, 0.000, -1.555);
		boom = 3;
		loud = ",fire,magout,magin,spinup,spindown,magup,up,dry,";
		doom2s = ",magin,magup,magout,";
		mountAt[1] = (8.303, 0.000, 14.820); mountSize[1] = 2; mountOn[1] = 0;
		mountAt[3] = (35.353, 9.000, 6.020); mountSize[3] = 2; mountOn[3] = 0;
		mountAt[2] = (39.453, 0.000, -8.655); mountSize[2] = 2; mountOn[2] = 0;
		mountAt[4] = (-10.647, 0.000, 4.020); mountSize[4] = 2; mountOn[4] = 0;
		mountJoint[4] = "bed"; mountTakes[4] = ",bedplate:0.000 0.000 0.000 0,flat:-3.400 0.000 0.000 0,tenon:-3.400 0.000 0.000 0,tenontall:-3.400 0.000 0.000 0,screws:-3.400 0.000 0.000 0,";
		comes[4] = 'VDVR_ChaingunStock';
		touchAt[4] = (-0.060, -0.000, 0.085);
		mountAt[5] = (21.003, 0.000, -8.980); mountSize[5] = 2; mountOn[5] = 2;
		mountJoint[5] = "crate"; mountTakes[5] = ",:0.000 0.000 0.000 0,";
		mountAt[6] = (-2.022, 1.300, -9.055); mountSize[6] = 2; mountOn[6] = 0;
		mountAt[0] = (70.053, 0.000, 6.020); mountSize[0] = 2; mountOn[0] = 0;
		mountAt[7] = (36.103, 0.000, 6.020); mountSize[7] = 2; mountOn[7] = 3;
		mountJoint[7] = "six"; mountTakes[7] = "";
		comes[7] = 'VDVR_ChaingunBarrel';
		touchAt[7] = (27.159, 0.000, -0.000);
		mountAt[8] = (34.253, 0.000, -3.300); mountSize[8] = 2; mountOn[8] = 0;
		mountJoint[8] = "hangers"; mountTakes[8] = ",studs:-3.000 0.000 -1.000 0,rail:-2.500 0.000 -1.620 0,";
		comes[8] = 'VDVR_ChaingunFront';
		touchAt[8] = (-0.000, 0.000, -2.431);
		spinRate = 34.00; spinAt = (49.053, 0.000, 6.020); chambers = 0;
		twinKind = 'VDVR_ChaingunTwin'; pair = false; tubes = 8; tubeBy = 0; marks = 0; hasHull = false;
		hasSuited = false;
		hasLever = false; hasSafe = false;
		stack = 6;
		counts = 0;
		hasSpin = true; hasHeat = false; hasMag = true; hasBolt = false; hasRack = false; hasTrig = true; hasSel = false; hasGlass = false; hasOff = true; hasOver = false; hasPull = true;
		casingKind = 'VDVR_ChaingunCasing'; magKind = 'VDVR_ChaingunMag'; puffKind = 'BulletPuff'; missileKind = 'None';
		flashColor = Color(255, 150, 40);
		autoLong = 54; autoShort = 43; autoFrom = 0; autoTo = 0; autoAt = (23.008, 6.741, -30.380); canNear = true; fistAt = (-6.141, -6.645, -4.236);
	}
	static const double WRIST[] = { 17.27, 13.71, -30.38, 17.12, 13.64, -30.70, 16.72, 13.45, -31.53, 16.16, 13.18, -32.67, 15.55, 12.84, -33.92, 14.97, 12.46, -35.09, 14.51, 12.07, -35.97, 14.27, 11.71, -36.38, 14.30, 10.99, -36.18, 14.53, 9.78, -35.49, 14.84, 8.42, -34.51, 15.13, 7.28, -33.41, 15.27, 6.71, -32.38, 15.27, 6.71, -31.94, 15.27, 6.71, -30.72, 15.27, 6.71, -28.88, 15.27, 6.71, -26.57, 15.27, 6.71, -23.95, 15.27, 6.71, -21.18, 15.27, 6.71, -18.41, 15.27, 6.71, -15.79, 15.27, 6.71, -13.48, 15.27, 6.71, -11.64, 15.27, 6.71, -10.42, 15.27, 6.71, -9.98, 14.67, 9.23, -11.48, 18.38, 5.26, -16.77, 19.81, 1.85, -17.16, 19.81, 1.85, -15.36, 19.81, 1.85, -13.56, 19.81, 1.80, -13.51, 19.81, 1.85, -13.86, 19.69, 2.52, -14.72, 19.81, 3.35, -15.56, 20.47, 4.10, -15.88, 21.36, 5.09, -16.41, 22.35, 6.17, -17.16, 23.35, 7.22, -18.03, 24.34, 8.15, -18.88, 25.27, 8.94, -19.59, 26.08, 9.60, -20.10, 26.67, 10.10, -20.39, 26.91, 10.32, -20.47, 19.81, 1.85, -13.86, 19.69, 2.22, -14.49, 19.57, 3.03, -15.71, 19.81, 3.85, -16.56, 20.64, 4.86, -17.01, 21.83, 6.26, -17.83, 23.12, 7.73, -18.92, 24.41, 9.04, -20.00, 25.60, 10.12, -20.84, 26.52, 10.94, -21.33, 26.91, 11.32, -21.47 };
	override Vector3 AutoWrist(int k) { k = clamp(k, 0, autoLong - 1) * 3; return (WRIST[k], WRIST[k + 1], WRIST[k + 2]); }
	States
	{
	Spawn:
		VD5P A -1;
		Stop;
	Select:
		VD5G A 1 A_Up();
		Loop;
	Deselect:
		VD5G A 0;
	Lower:
		VD5G A 1 A_Down();
		Loop;
	Ready:
		VD5G A 1 A_GunReady();
		Loop;
	Fire:
		TNT1 A 0 A_JumpIf(invoker.chargeTics == 0, "Shoot");
	Build:
		VD5G A 1 { A_Build(); A_Tend(); }
		Loop;
	Gather:                                               // held, and let go (feeds.zs)
		VD5G A 1 { A_Gather(); A_Tend(); }
		Loop;
	Shoot:
		VD5G A 1 { A_Shoot(); A_Tend(); }
		VD5G AAA 1 A_Rest();
	Rested:
		TNT1 A 0 A_JumpIf(invoker.restMore-- > 0, "RestMore");
		TNT1 A 0 { if (invoker.full) A_ReFire(); }           // still held: on to Hold, which fires again
		TNT1 A 0 A_JumpIf(invoker.full, "Ready");             // let go
		Goto Wait1;
	RestMore:                                             // a barrel that shoots slower (mounts.py, tics)
		VD5G A 1 A_Rest();
		Goto Rested;
	Hold:
		TNT1 A 0 A_JumpIf(invoker.full, "Fire");
	Wait1:                                                // one shot a pull
		VD5G A 1 A_Tend();
		TNT1 A 0 A_ReFire();
		Goto Ready;
	Dry:
		VD5G AAAA 1 A_Tend();
	DryHold:
		VD5G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Fires(), "DryHold");
		Goto Ready;
	AltFire:
		VD5G A 1 { A_Selector(); A_Tend(); }
	AltWait:
		VD5G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Alts(), "AltWait");
		Goto Ready;
	Reload:                                               // the button is read in Tend
		VD5G A 1 A_Tend();
		Goto Ready;
	PartHand:     VD5H A -1; Stop;                        // with the avatar's body on, its gauntlets: gun.zs, Layers
	Names:        VD5Y ABCD 0; VD5N ABCDEFGH 0; Stop;
	PartMag:      VD5M A -1; Stop;
	PartBolt:     VD5B A -1; Stop;
	PartRack:     VD5C A -1; Stop;
	PartTrigger:  VD5T A -1; Stop;
	PartSelector: VD5S A -1; Stop;
	PartOff:      VD5O A -1; Stop;
	PartGlass:    VD5L A -1 Bright; Stop;
	PartFlash:    VD5F A -1 Bright; Stop;
	PartHeat:     VD5Q A -1 Bright; Stop;
	PartSpin:     VD5R A -1; Stop;
	PartTube:     VD5A A -1; Stop;                        // what is in its tube, a frame a shell gone
	PartLent:     VD5W A -1; Stop;                        // another gun's magazine in this hand (a second gun's: gun.zs, Lending)
	PartLever:    VD5Z A -1; Stop;                        // hammer, slide stop, magazine button
	PartHull:     VD5I A -1; Stop;                        // the empty in its chamber
	Names:
		VD5X A 0; VD5K A 0; VD5J A 0; VD5A BCDEFGH 0; VD5Z BCDEFGH 0; VD5C B 0; VD5G B 0; VD5Q B 0; VD5H B 0; VD5T B 0; VD5S B 0; VD5O B 0; VD5F BC 0; VD5R BCD 0; VD5U ABCDEFGHIJKLMNOP 0; VD5V ABCDEFGHIJKLMNOP 0; VD5W ABCDEFGHIJKLMNOP 0;
		Stop;
	}
}
class VDVR_ChaingunMag : VDVR_DroppedMag { Default { BounceSound "vdvr/chaingun/magdrop"; } override void BeginPlay() { Super.BeginPlay(); thick = 2.12; } States { Spawn: VD5D A 0; Goto Super::Spawn; } }
class VDVR_ChaingunCasing : VDVR_Casing { Default { BounceSound "vdvr/chaingun/case"; } override void BeginPlay() { Super.BeginPlay(); thick = 0.48; } States { Spawn: VD5E A 0; Goto Super::Spawn; } }
