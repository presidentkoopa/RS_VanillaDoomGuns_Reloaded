// Written by forge2/gun.py from the design: do not edit. Controller frame, cm: x along the aim, y left, z up.
class VDVR_Rocket : VDVR_Gun replaces RocketLauncher
{
	Default
	{
		Tag "Rocket Launcher";
		Inventory.PickupMessage "You got the rocket launcher!";
		Inventory.PickupSound "vdvr/rocket/up";
		Weapon.UpSound "vdvr/rocket/x/up";
		Weapon.SlotNumber 5;
		Weapon.SelectionOrder 2500;
		Weapon.AmmoType "RocketAmmo";
		Weapon.AmmoGive 2;
		Obituary "%o was cut down by %k's Rocket Launcher.";
	}
	override void Fit()
	{
		kin = "vdvr_Rocket";
		code = "VD6"; snd = "vdvr/rocket/"; feeds = "RocketAmmo"; grip = "rocket";
		loading = SHELLS; works = HANDLE; modes = FULLAUTO;
		clipSize = 5; shotDamage = 15; pellets = 1; grabs = 1;
		spreadOne = 0.400; spreadTwo = 0.100; zeroCm = 2000.0; kickCm = 3.20; kickDeg = 3.60;
		rackCm = 0.00; boltCm = 0.00;
		muzzleAt = (64.833, 0.000, 7.597);
		portAt = (0.000, 0.000, 0.000);
		sightAt = (-3.317, 0.000, 16.732);
		knobAt = (0.000, 0.000, 0.000);
		wellAt = (-22.617, 0.000, 7.597);
		hingeAt = (0.000, 0.000, 0.000);
		heldTopAt = (-1.144, 0.267, 6.612);
		heldAxis = (0.208, 0.000, 0.978);
		magTopAt = (-6.617, 0.000, 7.597);
		magWay = (-1.000, 0.000, 0.000);
		magGrabAt = (-15.017, 0.000, 7.597);
		restTics = 19;
		frontHand = (35.108, 0.000, 3.392);
		Hangs(0, (-1.767, 0.000, -9.680), (0.000, 0.000, 0.000), (0.121, 0.134, -6.844), 0.02, 80.0, -1, PSP_WEAPON);
		perShot = 1; chargeTics = 0; wideDeg = 0.000; highDeg = 0.000; dice = false;
		bareFist = false;
		trick = 'ram'; smokes = false; trigAt = (3.643, 0.000, -1.828);
		boom = 4;
		loud = ",fire,magin,magup,up,dry,";
		doom2s = ",magin,magup,";
		mountAt[0] = (64.853, 0.000, 7.597); mountSize[0] = 3; mountOn[0] = 0;
		mountAt[1] = (1.250, 0.000, 15.502); mountSize[1] = 2; mountOn[1] = 0;
		mountAt[3] = (28.728, 5.780, 7.670); mountSize[3] = 3; mountOn[3] = 0;
		mountAt[2] = (41.125, 0.000, 0.854); mountSize[2] = 3; mountOn[2] = 0;
		mountAt[4] = (-8.972, 0.000, 0.927); mountSize[4] = 3; mountOn[4] = 0;
		mountJoint[4] = "clamp"; mountTakes[4] = ",flat:-6.695 0.000 -6.330 0,tenon:-6.695 0.000 -6.330 0,tenontall:-6.695 0.000 -6.330 0,bed:-6.695 0.000 -6.330 0,screws:-6.695 0.000 -6.330 0,";
		comes[4] = 'VDVR_RocketStock';
		touchAt[4] = (-0.000, 0.000, 6.706);
		mountAt[6] = (-8.972, 5.010, 6.292); mountSize[6] = 2; mountOn[6] = 0;
		mountAt[7] = (18.483, 0.000, 7.597); mountSize[7] = 3; mountOn[7] = 0;
		mountJoint[7] = "boss"; mountTakes[7] = ",plug:0.000 0.000 0.000 0,pair:0.000 0.000 0.000 0,plate:32.850 0.000 -3.000 0,";
		comes[7] = 'VDVR_RocketBarrel';
		touchAt[7] = (37.080, 0.000, 0.840);
		mountAt[8] = (35.108, 0.000, 2.577); mountSize[8] = 3; mountOn[8] = 0;
		mountJoint[8] = "rail"; mountTakes[8] = ",hangers:0.000 0.000 -1.700 0,studs:-5.000 0.000 -1.700 0,";
		comes[8] = 'VDVR_RocketFront';
		touchAt[8] = (3.118, 0.000, -0.397);
		spinRate = 0.00; spinAt = (-23.617, 0.000, 7.597); chambers = 5;
		twinKind = 'VDVR_RocketTwin'; pair = false; tubes = 0; tubeBy = 0; marks = 0; hasHull = false;
		hasSuited = false;
		hasLever = false; hasSafe = false;
		stack = 0;
		counts = 5;
		hasSpin = true; hasHeat = false; hasMag = true; hasBolt = false; hasRack = false; hasTrig = true; hasSel = false; hasGlass = false; hasOff = true; hasOver = false; hasPull = true;
		casingKind = 'None'; magKind = 'VDVR_RocketMag'; puffKind = 'BulletPuff'; missileKind = 'Rocket';
		flashColor = Color(255, 110, 30);
		autoLong = 24; autoShort = 12; autoFrom = 5; autoTo = 12; autoAt = (-18.267, -0.137, 8.004); canNear = true; fistAt = (-10.020, -5.169, -2.389);
	}
	static const double WRIST[] = { -18.27, 7.78, 3.68, -19.38, 8.82, 3.31, -20.77, 10.28, 2.68, -21.49, 11.86, 1.59, -22.36, 14.04, 0.01, -23.07, 15.61, -1.17, -23.42, 15.31, -1.04, -23.76, 12.80, 0.52, -23.96, 9.70, 2.47, -23.77, 7.78, 3.68, -22.14, 7.46, 3.88, -19.59, 7.62, 3.78, -18.27, 7.78, 3.68, -19.42, 8.64, 3.31, -21.01, 10.27, 2.50, -20.27, 11.28, 1.68, -15.82, 11.52, 0.63, -9.04, 11.76, -1.20, -0.99, 11.86, -3.67, 7.48, 11.59, -6.41, 15.66, 10.96, -8.91, 22.78, 10.28, -10.84, 27.88, 9.88, -12.04, 29.85, 9.81, -12.45 };
	override Vector3 AutoWrist(int k) { k = clamp(k, 0, autoLong - 1) * 3; return (WRIST[k], WRIST[k + 1], WRIST[k + 2]); }
	States
	{
	Spawn:
		VD6P A -1;
		Stop;
	Select:
		VD6G A 1 A_Up();
		Loop;
	Deselect:
		VD6G A 0;
	Lower:
		VD6G A 1 A_Down();
		Loop;
	Ready:
		VD6G A 1 A_GunReady();
		Loop;
	Fire:
		TNT1 A 0 A_JumpIf(invoker.chargeTics == 0, "Shoot");
	Build:
		VD6G A 1 { A_Build(); A_Tend(); }
		Loop;
	Gather:                                               // held, and let go (feeds.zs)
		VD6G A 1 { A_Gather(); A_Tend(); }
		Loop;
	Shoot:
		VD6G A 1 { A_Shoot(); A_Tend(); }
		VD6G AAAAAAAAAAAAAAAAAAA 1 A_Rest();
	Rested:
		TNT1 A 0 A_JumpIf(invoker.restMore-- > 0, "RestMore");
		TNT1 A 0 { if (invoker.full) A_ReFire(); }           // still held: on to Hold, which fires again
		TNT1 A 0 A_JumpIf(invoker.full, "Ready");             // let go
		Goto Wait1;
	RestMore:                                             // a barrel that shoots slower (mounts.py, tics)
		VD6G A 1 A_Rest();
		Goto Rested;
	Hold:
		TNT1 A 0 A_JumpIf(invoker.full, "Fire");
	Wait1:                                                // one shot a pull
		VD6G A 1 A_Tend();
		TNT1 A 0 A_ReFire();
		Goto Ready;
	Dry:
		VD6G AAAA 1 A_Tend();
	DryHold:
		VD6G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Fires(), "DryHold");
		Goto Ready;
	AltFire:
		VD6G A 1 { A_Selector(); A_Tend(); }
	AltWait:
		VD6G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Alts(), "AltWait");
		Goto Ready;
	Reload:                                               // the button is read in Tend
		VD6G A 1 A_Tend();
		Goto Ready;
	PartHand:     VD6H A -1; Stop;                        // with the avatar's body on, its gauntlets: gun.zs, Layers
	Names:        VD6Y ABCD 0; VD6N ABCDEFGH 0; Stop;
	PartMag:      VD6M A -1; Stop;
	PartBolt:     VD6B A -1; Stop;
	PartRack:     VD6C A -1; Stop;
	PartTrigger:  VD6T A -1; Stop;
	PartSelector: VD6S A -1; Stop;
	PartOff:      VD6O A -1; Stop;
	PartGlass:    VD6L A -1 Bright; Stop;
	PartFlash:    VD6F A -1 Bright; Stop;
	PartHeat:     VD6Q A -1 Bright; Stop;
	PartSpin:     VD6R A -1; Stop;
	PartTube:     VD6A A -1; Stop;                        // what is in its tube, a frame a shell gone
	PartLent:     VD6W A -1; Stop;                        // another gun's magazine in this hand (a second gun's: gun.zs, Lending)
	PartLever:    VD6Z A -1; Stop;                        // hammer, slide stop, magazine button
	PartHull:     VD6I A -1; Stop;                        // the empty in its chamber
	Names:
		VD6X A 0; VD6K A 0; VD6J A 0; VD6A BCDEFGH 0; VD6Z BCDEFGH 0; VD6C B 0; VD6G B 0; VD6Q B 0; VD6H B 0; VD6T B 0; VD6S B 0; VD6O B 0; VD6F BC 0; VD6R BCD 0; VD6U ABCDEFGHIJKLMNOP 0; VD6V ABCDEFGHIJKLMNOP 0; VD6W ABCDEFGHIJKLMNOP 0;
		Stop;
	}
}
class VDVR_RocketMag : VDVR_DroppedMag { Default { BounceSound "vdvr/rocket/magdrop"; } override void BeginPlay() { Super.BeginPlay(); thick = 1.00; } States { Spawn: VD6D A 0; Goto Super::Spawn; } }
class VDVR_RocketCasing : VDVR_Casing { Default { BounceSound "vdvr/rocket/case"; } override void BeginPlay() { Super.BeginPlay(); thick = 0.48; } States { Spawn: VD6E A 0; Goto Super::Spawn; } }
