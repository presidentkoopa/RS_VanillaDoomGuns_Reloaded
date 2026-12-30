// Written by forge2/gun.py from the design: do not edit. Controller frame, cm: x along the aim, y left, z up.
class VDVR_Super : VDVR_Gun replaces SuperShotgun
{
	Default
	{
		Tag "Super Shotgun";
		Inventory.PickupMessage "You got the super shotgun!";
		Inventory.PickupSound "vdvr/super/up";
		Weapon.UpSound "vdvr/super/x/up";
		Weapon.SlotNumber 3;
		Weapon.SelectionOrder 400;
		Weapon.AmmoType "Shell";
		Weapon.AmmoGive 8;
		Obituary "%o was cut down by %k's Super Shotgun.";
	}
	override void Fit()
	{
		kin = "vdvr_Super";
		code = "VD4"; snd = "vdvr/super/"; feeds = "Shell"; grip = "super";
		loading = SHELLS; works = BREAKS; modes = SINGLE;
		clipSize = 2; shotDamage = 5; pellets = 20; grabs = 2;
		spreadOne = 1.100; spreadTwo = 0.500; zeroCm = 2000.0; kickCm = 4.20; kickDeg = 5.20;
		rackCm = 44.00; boltCm = 0.00;
		muzzleAt = (54.336, 0.000, 3.867);
		portAt = (8.096, 0.000, 5.367);
		sightAt = (15.776, 0.000, 6.267);
		knobAt = (33.376, 0.000, 0.267);
		wellAt = (9.376, 0.000, 3.867);
		hingeAt = (17.536, 0.000, -1.333);
		heldTopAt = (-2.877, 0.611, -1.300);
		heldAxis = (0.208, 0.000, 0.978);
		magTopAt = (14.376, 0.000, 3.867);
		magWay = (-1.000, 0.000, 0.000);
		magGrabAt = (10.576, 0.000, 3.867);
		restTics = 56;
		frontHand = (33.376, 0.000, 0.427);
		Hangs(0, (7.926, 3.184, -0.603), (0.000, 0.000, 0.000), (0.634, 0.716, -9.458), 0.05, 75.0, -1, PSP_WEAPON);
		Hangs(1, (7.926, 3.184, -0.603), (0.000, 0.000, 0.000), (-0.442, 1.120, -13.429), 0.05, 75.0, -1, PSP_WEAPON);
		perShot = 2; chargeTics = 0; wideDeg = 11.200; highDeg = 7.100; dice = true;
		bareFist = false;
		trick = 'None'; smokes = true; trigAt = (4.256, 0.000, -4.693);
		boom = 2;
		loud = ",fire,magin,rack,close,up,dry,";
		doom2s = ",fire,magin,magup,rack,close,";
		mountAt[0] = (54.356, 0.000, 3.867); mountSize[0] = 2; mountOn[0] = 1;
		mountAt[1] = (16.896, 0.000, 5.867); mountSize[1] = 2; mountOn[1] = 1;
		mountAt[3] = (51.361, 4.040, 3.867); mountSize[3] = 2; mountOn[3] = 1;
		mountAt[2] = (51.361, 0.000, 1.737); mountSize[2] = 2; mountOn[2] = 1;
		mountAt[6] = (-22.624, 0.000, -13.553); mountSize[6] = 2; mountOn[6] = 0;
		mountAt[7] = (20.896, 0.000, 3.867); mountSize[7] = 2; mountOn[7] = 1;
		mountJoint[7] = "pair"; mountTakes[7] = "";
		comes[7] = 'VDVR_SuperBarrel';
		touchAt[7] = (26.846, 0.000, 0.243);
		mountAt[8] = (19.536, 0.000, 3.867); mountSize[8] = 2; mountOn[8] = 1;
		mountJoint[8] = "hook"; mountTakes[8] = "";
		comes[8] = 'VDVR_SuperFront';
		touchAt[8] = (14.839, 0.000, -3.411);
		mountAt[4] = (-6.624, 0.000, -4.733); mountSize[4] = 2; mountOn[4] = 0;
		mountJoint[4] = "tenontall"; mountTakes[4] = ",flat:-1.950 0.000 0.000 0,tenon:-1.950 0.000 0.000 0,bed:-1.950 0.000 0.000 0,screws:-1.950 0.000 0.000 0,";
		comes[4] = 'VDVR_SuperStock';
		touchAt[4] = (-11.951, -0.000, -1.794);
		twinKind = 'VDVR_SuperTwin'; pair = false; tubes = 0; tubeBy = 0; marks = 0; hasHull = false;
		hasSuited = false;
		hasLever = false; hasSafe = false;
		stack = 0;
		counts = 2;
		hasSpin = false; hasHeat = false; hasMag = true; hasBolt = false; hasRack = true; hasTrig = true; hasSel = false; hasGlass = false; hasOff = true; hasOver = false; hasPull = true;
		casingKind = 'VDVR_SuperCasing'; magKind = 'VDVR_SuperMag'; puffKind = 'BulletPuff'; missileKind = 'None';
		flashColor = Color(255, 160, 60);
		autoLong = 42; autoShort = 34; autoFrom = 6; autoTo = 16; autoAt = (34.225, -1.386, 1.030); canNear = true; fistAt = (-10.626, 4.307, -3.027);
	}
	static const double WRIST[] = { 31.67, -2.31, -7.58, 32.21, -2.21, -8.19, 32.75, -1.89, -9.36, 31.67, -1.31, -10.08, 27.15, 0.23, -10.14, 20.12, 3.23, -9.78, 12.57, 6.50, -8.93, 5.97, 8.89, -8.06, 2.08, 9.91, -7.59, 1.29, 9.68, -6.81, 1.93, 8.73, -5.46, 3.36, 7.46, -3.92, 4.96, 6.25, -2.57, 6.08, 5.51, -1.79, 7.65, 5.13, -1.81, 9.88, 4.86, -2.25, 11.08, 4.91, -2.59, 8.60, 6.56, -2.50, 7.08, 7.91, -2.59, 10.70, 7.06, -3.52, 16.21, 5.17, -5.45, 22.30, 2.52, -7.59, 27.96, 0.10, -9.12, 31.67, -1.11, -9.78, 32.58, -1.68, -9.30, 32.13, -2.13, -8.19, 31.67, -2.31, -7.58, 31.67, -2.31, -7.58, 31.67, -2.31, -7.58, 31.67, -2.31, -7.58, 31.67, -2.31, -7.58, 31.67, -2.31, -7.58, 31.67, -2.09, -8.09, 31.67, -1.57, -9.14, 31.67, -0.91, -9.98, 31.67, 0.11, -10.64, 31.67, 1.67, -11.58, 31.67, 3.52, -12.65, 31.67, 5.40, -13.72, 31.67, 7.06, -14.66, 31.67, 8.24, -15.32, 31.67, 8.69, -15.58 };
	override Vector3 AutoWrist(int k) { k = clamp(k, 0, autoLong - 1) * 3; return (WRIST[k], WRIST[k + 1], WRIST[k + 2]); }
	States
	{
	Spawn:
		VD4P A -1;
		Stop;
	Select:
		VD4G A 1 A_Up();
		Loop;
	Deselect:
		VD4G A 0;
	Lower:
		VD4G A 1 A_Down();
		Loop;
	Ready:
		VD4G A 1 A_GunReady();
		Loop;
	Fire:
		TNT1 A 0 A_JumpIf(invoker.chargeTics == 0, "Shoot");
	Build:
		VD4G A 1 { A_Build(); A_Tend(); }
		Loop;
	Gather:                                               // held, and let go (feeds.zs)
		VD4G A 1 { A_Gather(); A_Tend(); }
		Loop;
	Shoot:
		VD4G A 1 { A_Shoot(); A_Tend(); }
		VD4G AAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAA 1 A_Rest();
	Rested:
		TNT1 A 0 A_JumpIf(invoker.restMore-- > 0, "RestMore");
		TNT1 A 0 { if (invoker.full) A_ReFire(); }           // still held: on to Hold, which fires again
		TNT1 A 0 A_JumpIf(invoker.full, "Ready");             // let go
		Goto Wait1;
	RestMore:                                             // a barrel that shoots slower (mounts.py, tics)
		VD4G A 1 A_Rest();
		Goto Rested;
	Hold:
		TNT1 A 0 A_JumpIf(invoker.full, "Fire");
	Wait1:                                                // one shot a pull
		VD4G A 1 A_Tend();
		TNT1 A 0 A_ReFire();
		Goto Ready;
	Dry:
		VD4G AAAA 1 A_Tend();
	DryHold:
		VD4G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Fires(), "DryHold");
		Goto Ready;
	AltFire:
		VD4G A 1 { A_Selector(); A_Tend(); }
	AltWait:
		VD4G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Alts(), "AltWait");
		Goto Ready;
	Reload:                                               // the button is read in Tend
		VD4G A 1 A_Tend();
		Goto Ready;
	PartHand:     VD4H A -1; Stop;                        // with the avatar's body on, its gauntlets: gun.zs, Layers
	Names:        VD4Y ABCD 0; VD4N ABCDEFGH 0; Stop;
	PartMag:      VD4M A -1; Stop;
	PartBolt:     VD4B A -1; Stop;
	PartRack:     VD4C A -1; Stop;
	PartTrigger:  VD4T A -1; Stop;
	PartSelector: VD4S A -1; Stop;
	PartOff:      VD4O A -1; Stop;
	PartGlass:    VD4L A -1 Bright; Stop;
	PartFlash:    VD4F A -1 Bright; Stop;
	PartHeat:     VD4Q A -1 Bright; Stop;
	PartSpin:     VD4R A -1; Stop;
	PartTube:     VD4A A -1; Stop;                        // what is in its tube, a frame a shell gone
	PartLent:     VD4W A -1; Stop;                        // another gun's magazine in this hand (a second gun's: gun.zs, Lending)
	PartLever:    VD4Z A -1; Stop;                        // hammer, slide stop, magazine button
	PartHull:     VD4I A -1; Stop;                        // the empty in its chamber
	Names:
		VD4X A 0; VD4K A 0; VD4J A 0; VD4A BCDEFGH 0; VD4Z BCDEFGH 0; VD4C B 0; VD4G B 0; VD4Q B 0; VD4H B 0; VD4T B 0; VD4S B 0; VD4O B 0; VD4F BC 0; VD4R BCD 0; VD4U ABCDEFGHIJKLMNOP 0; VD4V ABCDEFGHIJKLMNOP 0; VD4W ABCDEFGHIJKLMNOP 0;
		Stop;
	}
}
class VDVR_SuperMag : VDVR_DroppedMag { Default { BounceSound "vdvr/super/magdrop"; } override void BeginPlay() { Super.BeginPlay(); thick = 1.00; } States { Spawn: VD4D A 0; Goto Super::Spawn; } }
class VDVR_SuperCasing : VDVR_Casing { Default { BounceSound "vdvr/super/case"; } override void BeginPlay() { Super.BeginPlay(); thick = 1.10; } States { Spawn: VD4E A 0; Goto Super::Spawn; } }
