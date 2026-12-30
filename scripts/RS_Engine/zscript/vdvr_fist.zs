// Written by forge2/gun.py from the design: do not edit. Controller frame, cm: x along the aim, y left, z up.
class VDVR_Fist : VDVR_FistKind replaces Fist
{
	Default
	{
		Tag "Fists";
		Inventory.PickupMessage "You got the Fists!";
		Inventory.PickupSound "vdvr/fist/up";
		Weapon.UpSound "";
		Weapon.SlotNumber 1;
		Weapon.SelectionOrder 3700;
		Obituary "%o was cut down by %k's Fists.";
	}
	override void Fit()
	{
		kin = "vdvr_Fist";
		code = "VD0"; snd = "vdvr/fist/"; feeds = "None"; grip = "fist";
		loading = BELT; works = HANDLE; modes = FULLAUTO;
		clipSize = 30; shotDamage = 15; pellets = 1; grabs = 2;
		spreadOne = 1.100; spreadTwo = 0.350; zeroCm = 0.0; kickCm = 9.00; kickDeg = 0.00;
		rackCm = 0.00; boltCm = 0.00;
		muzzleAt = (2.673, 1.200, -4.982);
		portAt = (0.000, 0.000, 0.000);
		sightAt = (0.000, 0.000, 0.000);
		knobAt = (0.000, 0.000, 0.000);
		wellAt = (0.000, 0.000, 0.000);
		hingeAt = (0.000, 0.000, 0.000);
		restTics = 16;
		// (on the gauntlet: forge2/fisthangs.py)
		Hangs(0, (-3.529, -1.245, -8.981), (0.000, 0.000, 0.000), (0.050, -0.005, -2.682), 0.10, 70.0, -1, PSP_WEAPON);
		perShot = 1; chargeTics = 0; wideDeg = 0.000; highDeg = 0.000; dice = false;
		bareFist = true;
		trick = 'None'; smokes = false; trigAt = (-2.527, 0.000, -3.982);
		boom = 0;
		loud = ",,";
		doom2s = ",,";
		mountAt[8] = (-1.127, 1.680, -5.032); mountSize[8] = 1; mountOn[8] = 0;
		mountJoint[8] = "strap"; mountTakes[8] = "";
		comes[8] = 'VDVR_FistFront';
		touchAt[8] = (0.554, 0.012, 0.026);
		twinKind = 'VDVR_FistTwin'; pair = false; tubes = 0; tubeBy = 0; marks = 6; hasHull = false;
		hasSuited = true;
		hasLever = false; hasSafe = false;
		stack = 0;
		counts = 0;
		hasSpin = false; hasHeat = true; hasMag = false; hasBolt = false; hasRack = false; hasTrig = false; hasSel = false; hasGlass = false; hasOff = false; hasOver = false; hasPull = false;
		casingKind = 'None'; magKind = 'None'; puffKind = 'BulletPuff'; missileKind = 'None';
		flashColor = Color(255, 157, 46);
		heatOnPart = true;
		autoLong = 0; autoShort = 0; autoFrom = 0; autoTo = 0; autoAt = (0.000, 0.000, 0.000); canNear = false; fistAt = (-8.210, -5.860, -2.770);
	}
	States
	{
	Spawn:
		VD0P A -1;
		Stop;
	Select:
		VD0G A 1 A_Up();
		Loop;
	Deselect:
		VD0G A 0;
	Lower:
		VD0G A 1 A_Down();
		Loop;
	Ready:
		VD0G A 1 A_GunReady();
		Loop;
	Fire:
		TNT1 A 0 A_JumpIf(invoker.chargeTics == 0, "Shoot");
	Build:
		VD0G A 1 { A_Build(); A_Tend(); }
		Loop;
	Gather:                                               // held, and let go (feeds.zs)
		VD0G A 1 { A_Gather(); A_Tend(); }
		Loop;
	Shoot:
		VD0G A 1 { A_Shoot(); A_Tend(); }
		VD0G AAAAAAAAAAAAAAAA 1 A_Rest();
	Rested:
		TNT1 A 0 A_JumpIf(invoker.restMore-- > 0, "RestMore");
		TNT1 A 0 { if (invoker.full) A_ReFire(); }           // still held: on to Hold, which fires again
		TNT1 A 0 A_JumpIf(invoker.full, "Ready");             // let go
		Goto Wait1;
	RestMore:                                             // a barrel that shoots slower (mounts.py, tics)
		VD0G A 1 A_Rest();
		Goto Rested;
	Hold:
		TNT1 A 0 A_JumpIf(invoker.full, "Fire");
	Wait1:                                                // one shot a pull
		VD0G A 1 A_Tend();
		TNT1 A 0 A_ReFire();
		Goto Ready;
	Dry:
		VD0G AAAA 1 A_Tend();
	DryHold:
		VD0G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Fires(), "DryHold");
		Goto Ready;
	AltFire:
		VD0G A 1 { A_Selector(); A_Tend(); }
	AltWait:
		VD0G A 1 A_Tend();
		TNT1 A 0 A_JumpIf(player.cmd.buttons & invoker.Alts(), "AltWait");
		Goto Ready;
	Reload:                                               // the button is read in Tend
		VD0G A 1 A_Tend();
		Goto Ready;
	PartHand:     VD0H A -1; Stop;                        // with the avatar's body on, its gauntlets: gun.zs, Layers
	Names:        VD0Y ABCD 0; VD0N ABCDEFGH 0; Stop;
	PartMag:      VD0M A -1; Stop;
	PartBolt:     VD0B A -1; Stop;
	PartRack:     VD0C A -1; Stop;
	PartTrigger:  VD0T A -1; Stop;
	PartSelector: VD0S A -1; Stop;
	PartOff:      VD0O A -1; Stop;
	PartGlass:    VD0L A -1 Bright; Stop;
	PartFlash:    VD0F A -1 Bright; Stop;
	PartHeat:     VD0Q A -1 Bright; Stop;
	PartSpin:     VD0R A -1; Stop;
	PartTube:     VD0A A -1; Stop;                        // what is in its tube, a frame a shell gone
	PartLent:     VD0W A -1; Stop;                        // another gun's magazine in this hand (a second gun's: gun.zs, Lending)
	PartLever:    VD0Z A -1; Stop;                        // hammer, slide stop, magazine button
	PartHull:     VD0I A -1; Stop;                        // the empty in its chamber
	Names:
		VD0X A 0; VD0K A 0; VD0J A 0; VD0A BCDEFGH 0; VD0Z BCDEFGH 0; VD0C B 0; VD0G B 0; VD0Q B 0; VD0H B 0; VD0T B 0; VD0S B 0; VD0O B 0; VD0F BC 0; VD0R BCD 0; VD0U ABCDEFGHIJKLMNOP 0; VD0V ABCDEFGHIJKLMNOP 0; VD0W ABCDEFGHIJKLMNOP 0;
		Stop;
	}
}
class VDVR_FistMag : VDVR_DroppedMag { Default { BounceSound "vdvr/fist/magdrop"; } override void BeginPlay() { Super.BeginPlay(); thick = 1.00; } States { Spawn: VD0D A 0; Goto Super::Spawn; } }
class VDVR_FistCasing : VDVR_Casing { Default { BounceSound "vdvr/fist/case"; } override void BeginPlay() { Super.BeginPlay(); thick = 0.48; } States { Spawn: VD0E A 0; Goto Super::Spawn; } }
