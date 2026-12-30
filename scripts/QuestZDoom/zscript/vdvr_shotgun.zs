// Written by forge2/gun.py from the design: do not edit. Controller frame, cm: x along the aim, y left, z up.
class VDVR_Shotgun : VDVR_Gun replaces Shotgun
{
	Default
	{
		Tag "Shotgun";
		Inventory.PickupMessage "You got the shotgun!";
		Inventory.PickupSound "vdvr/shotgun/up";
		Weapon.UpSound "vdvr/shotgun/x/up";
		Weapon.SlotNumber 3;
		Weapon.SelectionOrder 1300;
		Weapon.AmmoType "Shell";
		Weapon.AmmoGive 8;
		Obituary "%o was cut down by %k's Shotgun.";
	}
	override void Fit()
	{
		kin = "vdvr_Shotgun";
		code = "VD3"; snd = "vdvr/shotgun/"; feeds = "Shell"; grip = "shotgun";
		loading = SHELLS; works = PUMP; modes = SINGLE;
		clipSize = 7; shotDamage = 5; pellets = 7; grabs = 2;
		spreadOne = 1.100; spreadTwo = 0.500; zeroCm = 2000.0; kickCm = 2.60; kickDeg = 3.40;
		rackCm = 8.06; boltCm = 8.06;
		muzzleAt = (72.778, 0.000, 2.375);
		portAt = (12.908, -0.200, 2.375);
		sightAt = (9.228, 0.000, 5.320);
		knobAt = (42.863, 0.000, -0.725);
		wellAt = (16.978, 0.000, -4.290);
		hingeAt = (0.000, 0.000, 0.000);
		heldTopAt = (-3.209, -0.764, -1.179);
		heldAxis = (0.208, 0.000, 0.978);
		magTopAt = (19.458, 0.000, -3.050);
		magWay = (-0.880, 0.000, -0.475);
		magGrabAt = (16.290, 0.000, -4.760);
		restTics = 36;
		frontHand = (42.863, 0.000, -0.725);
		Hangs(0, (-5.342, 2.278, -6.045), (0.000, 0.000, 0.000), (-0.122, 0.087, -4.699), 0.15, 70.0, -1, PSP_WEAPON);
		Hangs(1, (-5.692, 2.278, -13.945), (0.000, 0.000, 0.000), (0.026, 1.177, -5.804), 0.12, 75.0, 0, PSP_WEAPON);
		perShot = 1; chargeTics = 0; wideDeg = 5.600; highDeg = 0.000; dice = true;
		bareFist = false;
		trick = 'None'; smokes = true; trigAt = (3.958, 0.000, -5.763);
		boom = 1;
		loud = ",fire,magin,magup,up,dry,rack,close,";
		doom2s = ",magin,magup,rack,close,";
		mountAt[0] = (72.798, 0.000, 2.375); mountSize[0] = 2; mountOn[0] = 0;
		mountAt[1] = (17.408, 0.000, 4.003); mountSize[1] = 2; mountOn[1] = 0;
		mountAt[3] = (58.053, 1.500, 0.825); mountSize[3] = 2; mountOn[3] = 0;
		mountAt[2] = (58.053, 0.000, -2.485); mountSize[2] = 2; mountOn[2] = 0;
		mountAt[5] = (64.258, 0.000, -0.725); mountSize[5] = 2; mountOn[5] = 0;
		mountJoint[5] = "tubecap"; mountTakes[5] = ",:0.000 0.000 0.000 0,";
		mountAt[6] = (3.308, 2.200, 1.475); mountSize[6] = 2; mountOn[6] = 0;
		mountAt[7] = (23.255, 0.000, 2.375); mountSize[7] = 2; mountOn[7] = 0;
		mountJoint[7] = "plug"; mountTakes[7] = ",pair:1.950 0.000 0.600 12,";
		comes[7] = 'VDVR_ShotgunBarrel';
		touchAt[7] = (39.603, 0.000, -1.295);
		mountAt[8] = (33.253, 0.000, -0.725); mountSize[8] = 2; mountOn[8] = 1;
		mountJoint[8] = "tube"; mountTakes[8] = "";
		comes[8] = 'VDVR_ShotgunFront';
		touchAt[8] = (9.688, 0.000, -0.242);
		mountAt[4] = (-6.272, 0.000, -3.775); mountSize[4] = 2; mountOn[4] = 0;
		mountJoint[4] = "tenon"; mountTakes[4] = ",flat:-1.950 0.000 0.000 0,tenontall:-1.950 0.000 0.000 0,bed:-1.950 0.000 0.000 0,screws:-1.950 0.000 0.000 0,";
		comes[4] = 'VDVR_ShotgunStock';
		touchAt[4] = (-8.702, -0.005, -2.752);
		twinKind = 'VDVR_ShotgunTwin'; pair = false; tubes = 7; tubeBy = 0; marks = 0; hasHull = true;
		hasSuited = false;
		hasLever = false; hasSafe = false;
		stack = 0;
		counts = 0;
		hasSpin = false; hasHeat = false; hasMag = true; hasBolt = true; hasRack = true; hasTrig = true; hasSel = false; hasGlass = false; hasOff = true; hasOver = false; hasPull = true;
		casingKind = 'VDVR_ShotgunCasing'; magKind = 'VDVR_ShotgunMag'; puffKind = 'BulletPuff'; missileKind = 'None';
		flashColor = Color(255, 160, 60);
		autoLong = 44; autoShort = 12; autoFrom = 5; autoTo = 12; autoAt = (13.542, -0.981, -2.828); canNear = true; fistAt = (-2.603, -6.533, -5.499);
	}
	static const double WRIST[] = { 17.27, 3.46, -9.74, 16.29, 4.49, -10.63, 15.07, 5.96, -11.93, 14.44, 7.54, -13.36, 13.67, 9.72, -15.35, 13.05, 11.29, -16.86, 12.74, 10.98, -16.91, 12.44, 8.48, -15.51, 12.27, 5.38, -13.65, 12.43, 3.46, -12.35, 13.87, 3.13, -11.37, 16.11, 3.30, -10.27, 17.27, 3.46, -9.74, 16.50, 4.36, -10.50, 15.33, 6.04, -11.92, 15.51, 6.96, -12.69, 17.57, 6.87, -12.68, 20.41, 6.55, -12.73, 23.55, 5.96, -12.82, 26.78, 5.04, -12.74, 30.08, 3.91, -12.34, 33.40, 2.84, -11.75, 36.45, 2.09, -11.22, 38.74, 1.72, -10.89, 39.16, 1.27, -10.03, 38.74, 0.92, -9.29, 38.74, 0.92, -9.29, 38.74, 0.92, -9.29, 38.74, 0.92, -9.29, 38.74, 0.92, -9.29, 38.74, 0.92, -9.29, 38.74, 0.92, -9.29, 38.74, 0.92, -9.29, 38.74, 0.92, -9.29, 38.74, 1.46, -10.37, 38.74, 2.32, -11.69, 38.74, 3.24, -12.30, 38.74, 4.57, -13.10, 38.74, 6.13, -14.02, 38.74, 7.78, -14.97, 38.74, 9.35, -15.85, 38.74, 10.67, -16.59, 38.74, 11.58, -17.10, 38.74, 11.92, -17.29 };
	override Vector3 AutoWrist(int k) { k = clamp(k, 0, autoLong - 1) * 3; return (WRIST[k], WRIST[k + 1], WRIST[k + 2]); }
	States
	{
	Spawn:
		VD3P A -1;
		Stop;
	Select:
		VD3G A 1 A_Up();
		Loop;
	Deselect:
		VD3G A 0;
	Lower:
		VD3G A 1 A_Down();
		Loop;
	Ready:
		VD3G A 1 A_GunReady();
		Loop;
	Fire:
		TNT1 A 0 A_JumpIf(invoker.chargeTics == 0, "Shoot");
	Build:
		VD3G A 1 { A_Build(); A_Tend(); }
		Loop;
	Gather:                                               // held, and let go (feeds.zs)
		VD3G A 1 { A_Gather(); A_Tend(); }
		Loop;
	Shoot:
		VD3G A 1 { A_Shoot(); A_Tend(); }
		VD3G AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA 1 A_Rest();
	Rested:
		TNT1 A 0 A_JumpIf(invoker.restMore-- > 0, "RestMore");
		TNT1 A 0 { if (invoker.full) A_ReFire(); }           // still held: on to Hold, which fires again
		TNT1 A 0 A_JumpIf(invoker.full, "Ready");             // let go
		Goto Wait1;
	RestMore:                                             // a barrel that shoots slower (mounts.py, tics)
		VD3G A 1 A_Rest();
		Goto Rested;
	Hold:
		TNT1 A 0 A_JumpIf(invoker.full, "Fire");
	Wait1:                                                // one shot a pull
		VD3G A 1 A_Tend();
		TNT1 A 0 A_ReFire();
		Goto Ready;
	Dry:
		VD3G AAAA 1 A_Tend();
	DryHold:
		VD3G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Fires(), "DryHold");
		Goto Ready;
	AltFire:
		VD3G A 1 { A_Selector(); A_Tend(); }
	AltWait:
		VD3G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Alts(), "AltWait");
		Goto Ready;
	Reload:                                               // the button is read in Tend
		VD3G A 1 A_Tend();
		Goto Ready;
	PartHand:     VD3H A -1; Stop;                        // with the avatar's body on, its gauntlets: gun.zs, Layers
	Names:        VD3Y ABCD 0; VD3N ABCDEFGH 0; Stop;
	PartMag:      VD3M A -1; Stop;
	PartBolt:     VD3B A -1; Stop;
	PartRack:     VD3C A -1; Stop;
	PartTrigger:  VD3T A -1; Stop;
	PartSelector: VD3S A -1; Stop;
	PartOff:      VD3O A -1; Stop;
	PartGlass:    VD3L A -1 Bright; Stop;
	PartFlash:    VD3F A -1 Bright; Stop;
	PartHeat:     VD3Q A -1 Bright; Stop;
	PartSpin:     VD3R A -1; Stop;
	PartTube:     VD3A A -1; Stop;                        // what is in its tube, a frame a shell gone
	PartLent:     VD3W A -1; Stop;                        // another gun's magazine in this hand (a second gun's: gun.zs, Lending)
	PartLever:    VD3Z A -1; Stop;                        // hammer, slide stop, magazine button
	PartHull:     VD3I A -1; Stop;                        // the empty in its chamber
	Names:
		VD3X A 0; VD3K A 0; VD3J A 0; VD3A BCDEFGH 0; VD3Z BCDEFGH 0; VD3C B 0; VD3G B 0; VD3Q B 0; VD3H B 0; VD3T B 0; VD3S B 0; VD3O B 0; VD3F BC 0; VD3R BCD 0; VD3U ABCDEFGHIJKLMNOP 0; VD3V ABCDEFGHIJKLMNOP 0; VD3W ABCDEFGHIJKLMNOP 0;
		Stop;
	}
}
class VDVR_ShotgunMag : VDVR_DroppedMag { Default { BounceSound "vdvr/shotgun/magdrop"; } override void BeginPlay() { Super.BeginPlay(); thick = 1.00; } States { Spawn: VD3D A 0; Goto Super::Spawn; } }
class VDVR_ShotgunCasing : VDVR_Casing { Default { BounceSound "vdvr/shotgun/case"; } override void BeginPlay() { Super.BeginPlay(); thick = 1.06; } States { Spawn: VD3E A 0; Goto Super::Spawn; } }
