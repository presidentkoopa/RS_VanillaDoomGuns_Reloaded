// Written by forge2/gun.py from the design: do not edit. Controller frame, cm: x along the aim, y left, z up.
class VDVR_Bfg : VDVR_Gun replaces BFG9000
{
	Default
	{
		Tag "BFG 9000";
		Inventory.PickupMessage "You got the BFG9000!  Oh, yes.";
		Inventory.PickupSound "vdvr/bfg/up";
		Weapon.UpSound "vdvr/bfg/x/up";
		Weapon.SlotNumber 7;
		Weapon.SelectionOrder 2800;
		Weapon.AmmoType "Cell";
		Weapon.AmmoGive 40;
		Obituary "%o was cut down by %k's BFG 9000.";
	}
	override void Fit()
	{
		kin = "vdvr_Bfg";
		code = "VD8"; snd = "vdvr/bfg/"; feeds = "Cell"; grip = "bfg";
		loading = BELT; works = HANDLE; modes = FULLAUTO;
		clipSize = 30; shotDamage = 15; pellets = 1; grabs = 2;
		spreadOne = 0.300; spreadTwo = 0.100; zeroCm = 2000.0; kickCm = 4.00; kickDeg = 3.40;
		rackCm = 0.00; boltCm = 0.00;
		muzzleAt = (50.130, 0.000, 7.186);
		portAt = (0.000, 0.000, 0.000);
		sightAt = (11.380, 0.000, 22.066);
		knobAt = (0.000, 0.000, 0.000);
		wellAt = (0.000, 0.000, 0.000);
		hingeAt = (0.000, 0.000, 0.000);
		loading = SHELLS; clipSize = 2; grabs = 1; wellAt = (-20.937, 0.000, -0.564); heldTopAt = (-0.194, 1.221, 1.656); heldAxis = (0.208, 0.000, 0.978);
		holds = "plasma"; holdCode = "VD7";
		cellKind = 'VDVR_PlasmaMag'; cellFrame = 10; cellAt = (30.910, 0.000, -6.609);
		restTics = 9;
		frontHand = (18.510, 0.000, -4.284);
		Hangs(0, (-7.275, 5.750, 6.586), (25.600, -0.300, -1.000), (12.716, 0.750, -2.893), 0.55, 20.0, -1, PSP_WEAPON);
		Hangs(1, (-7.675, -5.700, 2.786), (26.000, 1.350, 0.000), (13.036, -0.071, -1.564), 0.50, 24.0, -1, PSP_WEAPON);
		Hangs(2, (-39.150, 6.900, 9.486), (0.000, 0.000, 0.000), (0.000, -0.000, -1.139), 0.00, 70.0, -1, PSP_WEAPON);
		perShot = 40; chargeTics = 30; wideDeg = 0.000; highDeg = 0.000; dice = false;
		bareFist = false;
		trick = 'thump'; smokes = false; trigAt = (1.770, 0.000, -2.424);
		boom = 6;
		loud = ",fire,magout,magup,magin,up,dry,";
		doom2s = ",magout,";
		mountAt[0] = (50.150, 0.000, 7.186); mountSize[0] = 3; mountOn[0] = 0;
		mountAt[1] = (6.963, 0.000, 20.751); mountSize[1] = 3; mountOn[1] = 0;
		mountAt[3] = (31.724, 6.350, 10.186); mountSize[3] = 3; mountOn[3] = 0;
		mountAt[2] = (30.910, 0.000, -6.609); mountSize[2] = 3; mountOn[2] = 0;
		mountAt[4] = (-40.157, 0.000, 11.805); mountSize[4] = 3; mountOn[4] = 0;
		mountJoint[4] = "hinges"; mountTakes[4] = ",flat:-7.600 0.000 0.000 0,tenon:-7.600 0.000 0.000 0,tenontall:-7.600 0.000 0.000 0,bed:-7.600 0.000 0.000 0,screws:-7.600 0.000 0.000 0,";
		comes[4] = 'VDVR_BfgStock';
		touchAt[4] = (12.869, -0.000, 14.615);
		mountAt[5] = (-20.937, 0.000, -0.564); mountSize[5] = 3; mountOn[5] = 0;
		mountAt[6] = (-39.150, 6.900, 8.424); mountSize[6] = 3; mountOn[6] = 0;
		mountAt[7] = (34.165, 0.000, 7.186); mountSize[7] = 3; mountOn[7] = 0;
		mountJoint[7] = "arch"; mountTakes[7] = "";
		comes[7] = 'VDVR_BfgBarrel';
		touchAt[7] = (12.772, 0.003, -0.474);
		mountAt[8] = (18.510, 0.000, -2.114); mountSize[8] = 3; mountOn[8] = 0;
		mountJoint[8] = "studs"; mountTakes[8] = ",hangers:0.000 0.000 -1.000 0,rail:0.000 0.000 -1.620 0,";
		comes[8] = 'VDVR_BfgFront';
		touchAt[8] = (7.119, -0.000, -2.102);
		spinRate = 27.00; spinAt = (23.780, 0.000, 7.186); chambers = 0;
		twinKind = 'VDVR_BfgTwin'; pair = false; tubes = 0; tubeBy = 0; marks = 0; hasHull = false;
		hasSuited = false;
		hasLever = false; hasSafe = false;
		stack = 0;
		counts = 0;
		hasSpin = true; hasHeat = true; hasMag = false; hasBolt = false; hasRack = false; hasTrig = true; hasSel = false; hasGlass = false; hasOff = true; hasOver = false; hasPull = true;
		casingKind = 'None'; magKind = 'None'; puffKind = 'BulletPuff'; missileKind = 'BFGBall';
		flashColor = Color(70, 255, 80);
		autoLong = 25; autoShort = 12; autoFrom = 5; autoTo = 12; autoAt = (-20.959, 0.234, -9.314); canNear = false; fistAt = (-7.379, -5.976, -4.739);
	}
	static const double WRIST[] = { -28.30, 5.48, -9.31, -28.30, 6.51, -10.79, -28.30, 7.98, -12.81, -28.30, 9.56, -14.62, -28.30, 11.74, -17.07, -28.30, 13.30, -18.96, -28.30, 13.00, -19.18, -28.30, 10.49, -17.97, -28.30, 7.40, -16.21, -28.30, 5.48, -14.81, -28.30, 5.15, -12.98, -28.30, 5.31, -10.53, -28.30, 5.48, -9.31, -28.30, 5.48, -9.31, -28.80, 6.37, -10.25, -29.29, 8.04, -12.08, -28.30, 8.98, -13.31, -24.86, 9.03, -13.78, -19.47, 9.33, -14.22, -12.73, 10.04, -14.85, -5.26, 10.83, -16.03, 2.10, 11.13, -17.66, 8.32, 10.85, -19.10, 12.55, 10.47, -19.91, 14.09, 10.34, -20.12 };
	override Vector3 AutoWrist(int k) { k = clamp(k, 0, autoLong - 1) * 3; return (WRIST[k], WRIST[k + 1], WRIST[k + 2]); }
	States
	{
	Spawn:
		VD8P A -1;
		Stop;
	Select:
		VD8G A 1 A_Up();
		Loop;
	Deselect:
		VD8G A 0;
	Lower:
		VD8G A 1 A_Down();
		Loop;
	Ready:
		VD8G A 1 A_GunReady();
		Loop;
	Fire:
		TNT1 A 0 A_JumpIf(invoker.chargeTics == 0, "Shoot");
	Build:
		VD8G A 1 { A_Build(); A_Tend(); }
		Loop;
	Gather:                                               // held, and let go (feeds.zs)
		VD8G A 1 { A_Gather(); A_Tend(); }
		Loop;
	Shoot:
		VD8G A 1 { A_Shoot(); A_Tend(); }
		VD8G AAAAAAAAA 1 A_Rest();
	Rested:
		TNT1 A 0 A_JumpIf(invoker.restMore-- > 0, "RestMore");
		TNT1 A 0 { if (invoker.full) A_ReFire(); }           // still held: on to Hold, which fires again
		TNT1 A 0 A_JumpIf(invoker.full, "Ready");             // let go
		Goto Wait1;
	RestMore:                                             // a barrel that shoots slower (mounts.py, tics)
		VD8G A 1 A_Rest();
		Goto Rested;
	Hold:
		TNT1 A 0 A_JumpIf(invoker.full, "Fire");
	Wait1:                                                // one shot a pull
		VD8G A 1 A_Tend();
		TNT1 A 0 A_ReFire();
		Goto Ready;
	Dry:
		VD8G AAAA 1 A_Tend();
	DryHold:
		VD8G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Fires(), "DryHold");
		Goto Ready;
	AltFire:
		VD8G A 1 { A_Selector(); A_Tend(); }
	AltWait:
		VD8G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Alts(), "AltWait");
		Goto Ready;
	Reload:                                               // the button is read in Tend
		VD8G A 1 A_Tend();
		Goto Ready;
	PartHand:     VD8H A -1; Stop;                        // with the avatar's body on, its gauntlets: gun.zs, Layers
	Names:        VD8Y ABCD 0; VD8N ABCDEFGH 0; Stop;
	PartMag:      VD8M A -1; Stop;
	PartBolt:     VD8B A -1; Stop;
	PartRack:     VD8C A -1; Stop;
	PartTrigger:  VD8T A -1; Stop;
	PartSelector: VD8S A -1; Stop;
	PartOff:      VD8O A -1; Stop;
	PartGlass:    VD8L A -1 Bright; Stop;
	PartFlash:    VD8F A -1 Bright; Stop;
	PartHeat:     VD8Q A -1 Bright; Stop;
	PartSpin:     VD8R A -1; Stop;
	PartTube:     VD8A A -1; Stop;                        // what is in its tube, a frame a shell gone
	PartLent:     VD8W A -1; Stop;                        // another gun's magazine in this hand (a second gun's: gun.zs, Lending)
	PartLever:    VD8Z A -1; Stop;                        // hammer, slide stop, magazine button
	PartHull:     VD8I A -1; Stop;                        // the empty in its chamber
	Names:
		VD8X A 0; VD8K A 0; VD8J A 0; VD8A BCDEFGH 0; VD8Z BCDEFGH 0; VD8C B 0; VD8G B 0; VD8Q B 0; VD8H B 0; VD8T B 0; VD8S B 0; VD8O B 0; VD8F BC 0; VD8R BCD 0; VD8U ABCDEFGHIJKLMNOP 0; VD8V ABCDEFGHIJKLMNOP 0; VD8W ABCDEFGHIJKLMNOP 0;
		Stop;
	}
}
class VDVR_BfgMag : VDVR_DroppedMag { Default { BounceSound "vdvr/bfg/magdrop"; } override void BeginPlay() { Super.BeginPlay(); thick = 1.00; } States { Spawn: VD8D A 0; Goto Super::Spawn; } }
class VDVR_BfgCasing : VDVR_Casing { Default { BounceSound "vdvr/bfg/case"; } override void BeginPlay() { Super.BeginPlay(); thick = 0.48; } States { Spawn: VD8E A 0; Goto Super::Spawn; } }
