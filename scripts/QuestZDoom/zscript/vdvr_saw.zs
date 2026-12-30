// Written by forge2/gun.py from the design: do not edit. Controller frame, cm: x along the aim, y left, z up.
class VDVR_Saw : VDVR_SawKind replaces Chainsaw
{
	Default
	{
		Tag "Chainsaw";
		Inventory.PickupMessage "A chainsaw!  Find some meat!";
		Inventory.PickupSound "vdvr/saw/up";
		Weapon.UpSound "vdvr/saw/up";
		Weapon.SlotNumber 1;
		Weapon.SelectionOrder 2200;
		Obituary "%o was cut down by %k's Chainsaw.";
	}
	override void Fit()
	{
		kin = "vdvr_Saw";
		code = "VD1"; snd = "vdvr/saw/"; feeds = "None"; grip = "saw";
		loading = BELT; works = HANDLE; modes = FULLAUTO;
		clipSize = 30; shotDamage = 15; pellets = 1; grabs = 2;
		spreadOne = 1.100; spreadTwo = 0.350; zeroCm = 0.0; kickCm = 0.50; kickDeg = 0.30;
		rackCm = 22.00; boltCm = 0.00;
		muzzleAt = (69.153, 0.000, -15.702);
		portAt = (0.000, 0.000, 0.000);
		sightAt = (0.000, 0.000, 0.000);
		knobAt = (-11.672, 0.000, -15.962);
		wellAt = (22.938, 0.000, -15.702);
		hingeAt = (0.000, 0.000, 0.000);
		restTics = 3;
		frontHand = (22.418, 0.000, 4.578);
		Hangs(0, (-7.982, 4.450, -18.022), (0.000, 0.000, 0.000), (-0.030, 0.073, -5.916), 0.05, 65.0, -1, PSP_WEAPON);
		Hangs(1, (-0.112, 2.550, -10.032), (-3.990, 0.350, -0.214), (-1.959, 0.395, -0.095), 0.00, 50.0, -1, PSP_WEAPON);
		perShot = 1; chargeTics = 0; wideDeg = 0.000; highDeg = 0.000; dice = false;
		bareFist = false;
		trick = 'None'; smokes = false; trigAt = (2.008, 0.000, -6.082);
		boom = 0;
		loud = ",,";
		doom2s = ",,";
		mountAt[6] = (-9.382, -4.000, -16.702); mountSize[6] = 2; mountOn[6] = 0;
		mountAt[7] = (21.068, 0.000, -15.702); mountSize[7] = 2; mountOn[7] = 0;
		mountJoint[7] = "bar"; mountTakes[7] = "";
		comes[7] = 'VDVR_SawBarrel';
		touchAt[7] = (38.137, 0.022, -0.000);
		mountAt[8] = (18.128, 0.000, -15.702); mountSize[8] = 2; mountOn[8] = 0;
		mountJoint[8] = "hoop"; mountTakes[8] = "";
		comes[8] = 'VDVR_SawFront';
		touchAt[8] = (1.497, 0.070, 12.883);
		mountAt[4] = (16.768, 0.000, -6.352); mountSize[4] = 2; mountOn[4] = 0;
		mountJoint[4] = "flange"; mountTakes[4] = "";
		comes[4] = 'VDVR_SawStock';
		touchAt[4] = (2.987, 0.000, -0.142);
		mountAt[3] = (8.963, 3.640, -15.962); mountSize[3] = 2; mountOn[3] = 0;
		mountJoint[3] = "hole"; mountTakes[3] = ",:0.000 0.000 0.000 0,";
		twinKind = 'VDVR_SawTwin'; pair = false; tubes = 0; tubeBy = 0; marks = 0; hasHull = false;
		hasSuited = false;
		hasLever = false; hasSafe = false;
		stack = 0;
		counts = 0;
		hasSpin = true; hasHeat = false; hasMag = false; hasBolt = false; hasRack = true; hasTrig = true; hasSel = false; hasGlass = false; hasOff = true; hasOver = true; hasPull = true;
		casingKind = 'None'; magKind = 'None'; puffKind = 'BulletPuff'; missileKind = 'None';
		flashColor = Color(255, 157, 46);
		autoLong = 0; autoShort = 0; autoFrom = 0; autoTo = 0; autoAt = (0.000, 0.000, 0.000); canNear = false; fistAt = (-8.210, -5.860, -2.770);
	}
	States
	{
	Spawn:
		VD1P A -1;
		Stop;
	Select:
		VD1G A 1 A_Up();
		Loop;
	Deselect:
		VD1G A 0;
	Lower:
		VD1G A 1 A_Down();
		Loop;
	Ready:
		VD1G A 1 A_GunReady();
		Loop;
	Fire:
		TNT1 A 0 A_JumpIf(invoker.chargeTics == 0, "Shoot");
	Build:
		VD1G A 1 { A_Build(); A_Tend(); }
		Loop;
	Gather:                                               // held, and let go (feeds.zs)
		VD1G A 1 { A_Gather(); A_Tend(); }
		Loop;
	Shoot:
		VD1G A 1 { A_Shoot(); A_Tend(); }
		VD1G AAA 1 A_Rest();
	Rested:
		TNT1 A 0 A_JumpIf(invoker.restMore-- > 0, "RestMore");
		TNT1 A 0 { if (invoker.full) A_ReFire(); }           // still held: on to Hold, which fires again
		TNT1 A 0 A_JumpIf(invoker.full, "Ready");             // let go
		Goto Wait1;
	RestMore:                                             // a barrel that shoots slower (mounts.py, tics)
		VD1G A 1 A_Rest();
		Goto Rested;
	Hold:
		TNT1 A 0 A_JumpIf(invoker.full, "Fire");
	Wait1:                                                // one shot a pull
		VD1G A 1 A_Tend();
		TNT1 A 0 A_ReFire();
		Goto Ready;
	Dry:
		VD1G AAAA 1 A_Tend();
	DryHold:
		VD1G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Fires(), "DryHold");
		Goto Ready;
	AltFire:
		VD1G A 1 { A_Selector(); A_Tend(); }
	AltWait:
		VD1G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Alts(), "AltWait");
		Goto Ready;
	Reload:                                               // the button is read in Tend
		VD1G A 1 A_Tend();
		Goto Ready;
	PartHand:     VD1H A -1; Stop;                        // with the avatar's body on, its gauntlets: gun.zs, Layers
	Names:        VD1Y ABCD 0; VD1N ABCDEFGH 0; Stop;
	PartMag:      VD1M A -1; Stop;
	PartBolt:     VD1B A -1; Stop;
	PartRack:     VD1C A -1; Stop;
	PartTrigger:  VD1T A -1; Stop;
	PartSelector: VD1S A -1; Stop;
	PartOff:      VD1O A -1; Stop;
	PartGlass:    VD1L A -1 Bright; Stop;
	PartFlash:    VD1F A -1 Bright; Stop;
	PartHeat:     VD1Q A -1 Bright; Stop;
	PartSpin:     VD1R A -1; Stop;
	PartTube:     VD1A A -1; Stop;                        // what is in its tube, a frame a shell gone
	PartLent:     VD1W A -1; Stop;                        // another gun's magazine in this hand (a second gun's: gun.zs, Lending)
	PartLever:    VD1Z A -1; Stop;                        // hammer, slide stop, magazine button
	PartHull:     VD1I A -1; Stop;                        // the empty in its chamber
	Names:
		VD1X A 0; VD1K A 0; VD1J A 0; VD1A BCDEFGH 0; VD1Z BCDEFGH 0; VD1C B 0; VD1G B 0; VD1Q B 0; VD1H B 0; VD1T B 0; VD1S B 0; VD1O B 0; VD1F BC 0; VD1R BCD 0; VD1U ABCDEFGHIJKLMNOP 0; VD1V ABCDEFGHIJKLMNOP 0; VD1W ABCDEFGHIJKLMNOP 0;
		Stop;
	}
}
class VDVR_SawMag : VDVR_DroppedMag { Default { BounceSound "vdvr/saw/magdrop"; } override void BeginPlay() { Super.BeginPlay(); thick = 1.00; } States { Spawn: VD1D A 0; Goto Super::Spawn; } }
class VDVR_SawCasing : VDVR_Casing { Default { BounceSound "vdvr/saw/case"; } override void BeginPlay() { Super.BeginPlay(); thick = 0.48; } States { Spawn: VD1E A 0; Goto Super::Spawn; } }
