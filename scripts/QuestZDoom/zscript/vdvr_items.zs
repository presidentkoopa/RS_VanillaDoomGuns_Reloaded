// THE ATTACHMENTS THEMSELVES, and how a gun of any pack made by Forge 2 finds out about them: it asks every ForgePartsService that is loaded for
// a class by name, and gets one line back. This file needs no gun, so a pack of nothing but attachments is made of it alone.
//     place=1;size=1;look=XXY0;tag=Red Dot;sight=0 0 2.6;...            (what may be in it: forge2/mounts.py)
class VDVR_Part : Inventory abstract
{
	Default { Inventory.MaxAmount 10; Inventory.PickupSound "vdvr/parts/on"; +INVENTORY.KEEPDEPLETED +INVENTORY.UNTOSSABLE Radius 12; Height 12; }
	States { Nothing: TNT1 A 1; Stop; }
}
class VDVR_ForgePartsService : Service
{
	override String GetString(String request, String stringArg, int intArg, double doubleArg, Object objectArg, Name nameArg)
	{
		if (request != "about") return "";
		if (nameArg == 'VDVR_FistFront') return "place=8;size=9;most=3;look=VDY0;tag=Knuckles Thorns;joint=strap;real=1;hot=1;marks=6;only=,vdvr_Fist,";
		if (nameArg == 'VDVR_FistFrontSledge') return "place=8;size=9;most=3;look=VDY3;tag=Knuckles Sledge;hurt=1.3;joint=strap;real=1;hot=1;marks=6;only=,vdvr_Fist,";
		if (nameArg == 'VDVR_FistFrontVolts') return "place=8;size=9;most=3;look=VDY5;tag=Knuckles Prongs;hurt=1.15;joint=strap;real=1;hot=1;marks=6;only=,vdvr_Fist,";
		if (nameArg == 'VDVR_SawBarrel') return "place=7;size=9;most=3;look=VDY8;tag=Chainsaw Bar;joint=bar;real=2;only=,vdvr_Saw,";
		if (nameArg == 'VDVR_SawBarrelHell') return "place=7;size=9;most=3;look=VDYB;tag=Chainsaw Split Bar;hurt=1.2;joint=bar;real=2;only=,vdvr_Saw,";
		if (nameArg == 'VDVR_SawFront') return "place=8;size=9;most=3;look=VDYD;tag=Chainsaw Hoop;joint=hoop;real=2;only=,vdvr_Saw,";
		if (nameArg == 'VDVR_SawFrontHorns') return "place=8;size=9;most=3;look=VDYG;tag=Chainsaw Horns;kick=0.8;joint=hoop;real=2;only=,vdvr_Saw,";
		if (nameArg == 'VDVR_SawStock') return "place=4;size=9;most=3;look=VDYH;tag=Chainsaw Muffler;joint=flange;real=2;only=,vdvr_Saw,";
		if (nameArg == 'VDVR_PistolBarrel') return "place=7;size=9;most=3;look=VDYO;tag=92FS Barrel;joint=thread;real=1;reach=1.520 0.000 0.000;only=,vdvr_Pistol,vdvr_UacPistol,";
		if (nameArg == 'VDVR_PistolBarrelComp') return "place=7;size=9;most=3;look=VDYQ;tag=92FS Compensator;kick=0.65;joint=thread;real=1;reach=4.400 0.000 0.000;shuts=1;only=,vdvr_Pistol,vdvr_UacPistol,";
		if (nameArg == 'VDVR_PistolFront') return "place=8;size=9;most=3;look=VDYT;tag=92FS Rail;joint=strip;real=1;only=,vdvr_Pistol,vdvr_UacPistol,";
		if (nameArg == 'VDVR_PistolStock') return "place=4;size=9;most=3;look=VDYX;tag=92FS Heel;joint=heel;real=1;only=,vdvr_Pistol,vdvr_UacPistol,";
		if (nameArg == 'VDVR_PistolSight') return "place=1;size=9;most=3;look=VDW1;tag=92FS Sight;sight=0.000 0.000 0.600;joint=slide;real=1;only=,vdvr_Pistol,vdvr_UacPistol,";
		if (nameArg == 'VDVR_PistolMagLong') return "place=5;size=9;most=3;look=VDW5;tag=92FS Long Magazine;more=3;joint=foot;real=1;only=,vdvr_Pistol,vdvr_UacPistol,";
		if (nameArg == 'VDVR_UacPistolBarrel') return "place=7;size=9;most=3;look=VDW7;tag=Pistol Barrel;joint=thread;real=1;reach=0.830 0.000 0.000;only=,vdvr_Pistol,vdvr_UacPistol,";
		if (nameArg == 'VDVR_UacPistolBarrelHorns') return "place=7;size=9;most=3;look=VDWB;tag=Pistol Horns;blade=30;joint=thread;real=1;reach=5.500 0.000 0.000;shuts=1;only=,vdvr_Pistol,vdvr_UacPistol,";
		if (nameArg == 'VDVR_UacPistolFront') return "place=8;size=9;most=3;look=VDWC;tag=Pistol Rail;joint=strip;real=1;only=,vdvr_Pistol,vdvr_UacPistol,";
		if (nameArg == 'VDVR_UacPistolStock') return "place=4;size=9;most=3;look=VDWG;tag=Pistol Heel;joint=heel;real=1;only=,vdvr_Pistol,vdvr_UacPistol,";
		if (nameArg == 'VDVR_UacPistolSight') return "place=1;size=9;most=3;look=VDWK;tag=Pistol Sight;sight=0.000 0.000 0.610;joint=slide;real=1;only=,vdvr_Pistol,vdvr_UacPistol,";
		if (nameArg == 'VDVR_UacPistolSightHorns') return "place=1;size=9;most=3;look=VDWN;tag=Pistol Horned Sight;spread=0.92;sight=0.000 0.000 0.610;joint=slide;real=1;only=,vdvr_Pistol,vdvr_UacPistol,";
		if (nameArg == 'VDVR_ShotgunBarrel') return "place=7;size=9;most=3;look=VDWQ;tag=Shotgun Barrel;joint=plug;real=2;reach=49.520 0.000 0.000;only=,vdvr_Shotgun,vdvr_Rocket,";
		if (nameArg == 'VDVR_ShotgunBarrelTrench') return "place=7;size=9;most=3;look=VDWT;tag=Shotgun Trench Barrel;kick=0.85;joint=plug;real=2;reach=43.550 0.000 0.000;only=,vdvr_Shotgun,vdvr_Rocket,";
		if (nameArg == 'VDVR_ShotgunFront') return "place=8;size=9;most=3;look=VDWV;tag=Shotgun Pump;joint=tube;real=2;hand=9.620 0.000 0.000;only=,vdvr_Shotgun,";
		if (nameArg == 'VDVR_ShotgunStock') return "place=4;size=9;most=3;look=VDI0;tag=Shotgun Stock;joint=tenon;real=2;only=,vdvr_Shotgun,vdvr_Super,vdvr_Chaingun,vdvr_Rocket,vdvr_Plasma,vdvr_Bfg,";
		if (nameArg == 'VDVR_ShotgunStockSawn') return "place=4;size=9;most=3;look=VDI2;tag=Shotgun Sawn Off;kick=1.35;tics=-2;joint=tenon;real=2;only=,vdvr_Shotgun,vdvr_Super,vdvr_Chaingun,vdvr_Rocket,vdvr_Plasma,vdvr_Bfg,";
		if (nameArg == 'VDVR_SuperBarrel') return "place=7;size=9;most=3;look=VDI6;tag=Super Shotgun Barrels;joint=pair;real=2;reach=33.440 0.000 0.000;only=,vdvr_Shotgun,vdvr_Super,vdvr_Rocket,";
		if (nameArg == 'VDVR_SuperBarrelShort') return "place=7;size=9;most=3;look=VDI8;tag=Super Shotgun Short Barrels;spread=1.35;kick=1.1;blade=20;joint=pair;real=2;reach=30.200 0.000 0.000;shuts=1;only=,vdvr_Shotgun,vdvr_Super,vdvr_Rocket,";
		if (nameArg == 'VDVR_SuperFront') return "place=8;size=9;most=3;look=VDIC;tag=Super Shotgun Front End;joint=hook;real=2;hand=13.840 0.000 -3.440;only=,vdvr_Super,";
		if (nameArg == 'VDVR_SuperStock') return "place=4;size=9;most=3;look=VDIH;tag=Super Shotgun Stock;joint=tenontall;real=2;only=,vdvr_Shotgun,vdvr_Super,vdvr_Chaingun,vdvr_Rocket,vdvr_Plasma,vdvr_Bfg,";
		if (nameArg == 'VDVR_SuperStockRound') return "place=4;size=9;most=3;look=VDIJ;tag=Super Shotgun Round Stub;kick=1.3;tics=-2;joint=tenontall;real=2;only=,vdvr_Shotgun,vdvr_Super,vdvr_Chaingun,vdvr_Rocket,vdvr_Plasma,vdvr_Bfg,";
		if (nameArg == 'VDVR_ChaingunBarrel') return "place=7;size=9;most=3;look=VDIM;tag=Chaingun Six Barrels;joint=six;real=2;reach=34.250 0.000 5.430;only=,vdvr_Chaingun,";
		if (nameArg == 'VDVR_ChaingunBarrelThree') return "place=7;size=9;most=3;look=VDIP;tag=Chaingun Three Thick Ones;hurt=2;tics=2;joint=six;real=2;reach=29.200 0.000 5.430;only=,vdvr_Chaingun,";
		if (nameArg == 'VDVR_ChaingunFront') return "place=8;size=9;most=3;look=VDIS;tag=Chaingun Bar;hands=1;joint=hangers;real=2;only=,vdvr_Chaingun,vdvr_Rocket,vdvr_Bfg,";
		if (nameArg == 'VDVR_ChaingunStock') return "place=4;size=9;most=3;look=VDIX;tag=Chaingun Back Plate;joint=bedplate;real=2;only=,vdvr_Chaingun,";
		if (nameArg == 'VDVR_ChaingunMagCrate') return "place=5;size=9;most=3;look=VDH2;tag=Chaingun Belt Crate;more=100;joint=crate;real=2;only=,vdvr_Chaingun,";
		if (nameArg == 'VDVR_RocketBarrel') return "place=7;size=9;most=3;look=VDH3;tag=Rocket Launcher Tube;joint=boss;real=2;reach=46.350 0.000 0.000;only=,vdvr_Rocket,";
		if (nameArg == 'VDVR_RocketBarrelMaw') return "place=7;size=9;most=3;look=VDH6;tag=Rocket Launcher Maw;hurt=1.25;joint=boss;real=2;reach=40.050 0.000 0.000;shuts=1;only=,vdvr_Rocket,";
		if (nameArg == 'VDVR_RocketFront') return "place=8;size=9;most=3;look=VDH9;tag=Rocket Launcher Front Grip;hands=6;joint=rail;real=2;only=,vdvr_Chaingun,vdvr_Rocket,vdvr_Bfg,";
		if (nameArg == 'VDVR_RocketStock') return "place=4;size=9;most=3;look=VDHE;tag=Rocket Launcher Back Band;joint=clamp;real=2;only=,vdvr_Rocket,";
		if (nameArg == 'VDVR_RocketStockQuiver') return "place=4;size=9;most=3;look=VDHH;tag=Rocket Launcher Two More Rockets;more=2;joint=clamp;real=2;only=,vdvr_Rocket,";
		if (nameArg == 'VDVR_PlasmaBarrel') return "place=7;size=9;most=3;look=VDHJ;tag=Plasma Rifle Head;joint=plate;real=2;reach=16.500 0.000 3.000;only=,vdvr_Rocket,vdvr_Plasma,";
		if (nameArg == 'VDVR_PlasmaBarrelDish') return "place=7;size=9;most=3;look=VDHN;tag=Plasma Rifle Dish;spread=0.5;joint=plate;real=2;reach=15.150 0.000 3.000;shuts=13;only=,vdvr_Rocket,vdvr_Plasma,";
		if (nameArg == 'VDVR_PlasmaFront') return "place=8;size=9;most=3;look=VDHP;tag=Plasma Rifle Fins;joint=winding;real=2;hand=0.000 0.000 -3.750;only=,vdvr_Plasma,";
		if (nameArg == 'VDVR_PlasmaStock') return "place=4;size=9;most=3;look=VDHU;tag=Plasma Rifle Cover;joint=cover;real=2;only=,vdvr_Plasma,";
		if (nameArg == 'VDVR_PlasmaMagPack') return "place=5;size=9;most=3;look=VDHZ;tag=Plasma Rifle Big Pack;more=40;joint=cell;real=2;only=,vdvr_Plasma,";
		if (nameArg == 'VDVR_BfgBarrel') return "place=7;size=9;most=3;look=VDG0;tag=BFG Cage;joint=arch;real=2;reach=15.970 0.000 0.000;only=,vdvr_Bfg,";
		if (nameArg == 'VDVR_BfgBarrelOrgan') return "place=7;size=9;most=3;look=VDG3;tag=BFG Organ;hurt=1.1;joint=arch;real=2;reach=21.160 0.000 0.000;shuts=1;only=,vdvr_Bfg,";
		if (nameArg == 'VDVR_BfgFront') return "place=8;size=9;most=3;look=VDG6;tag=BFG Front Grip;hands=11;joint=studs;real=2;only=,vdvr_Chaingun,vdvr_Rocket,vdvr_Bfg,";
		if (nameArg == 'VDVR_BfgStock') return "place=4;size=9;most=3;look=VDGB;tag=BFG Folding Arms;joint=hinges;real=2;only=,vdvr_Bfg,";
		if (nameArg == 'VDVR_BfgStockFlasks') return "place=4;size=9;most=3;look=VDGF;tag=BFG Flasks;more=1;kick=0.8;joint=hinges;real=2;only=,vdvr_Bfg,";
		if (nameArg == 'VDVR_Holo') return "place=1;size=2;most=3;look=VDGG;tag=Holographic Sight;sight=0.000 0.000 4.220;spread=0.8;lens=1";
		if (nameArg == 'VDVR_RedDot') return "place=1;size=2;most=3;look=VDGH;tag=Open Red Dot;sight=0.000 0.000 2.950;spread=0.88;lens=1";
		if (nameArg == 'VDVR_PistolDot') return "place=1;size=1;most=1;look=VDGI;tag=Pistol Dot;sight=0.000 0.000 1.380;spread=0.88;lens=1";
		if (nameArg == 'VDVR_LaserBox') return "place=3;size=2;most=3;look=VDGJ;tag=Laser Box;laser=1;light=1";
		if (nameArg == 'VDVR_Foregrip') return "place=2;size=2;most=3;look=VDGK;tag=Foregrip;kick=0.72;spread=0.88";
		if (nameArg == 'VDVR_Suppressor') return "place=0;size=2;most=2;look=VDGL;tag=Rifle Suppressor;quiet=0.85;long=15.4;spread=0.85";
		if (nameArg == 'VDVR_PistolSuppressor') return "place=0;size=1;most=1;look=VDGM;tag=Pistol Suppressor;quiet=0.85;long=11.4;spread=0.88";
		if (nameArg == 'VDVR_BenchUnderLantern') return "place=2;size=2;most=3;look=VDGS;tag=Storm Lantern;light=1;hangs=0.000 0.000 -1.420;rest=0.049 0.040 -4.476;stiff=0.05;swing=45";
		if (nameArg == 'VDVR_BenchCharmDice') return "place=6;size=1;most=3;look=VDGY;tag=Bone Dice;hangs=0.000 0.000 0.000;rest=0.130 -0.008 -5.307;stiff=0.1;swing=75";
		return "";
	}
}
class VDVR_Parts play
{
	static String About(Name n)
	{
		if (n == 'None') return "";
		let it = ServiceIterator.Find("ForgePartsService"); Service s;
		while (s = it.Next()) { String a = s.GetString("about", nameArg: n); if (a != "") return a; }
		return "";
	}
	static clearscope String Get(String about, String key)
	{
		Array<String> all;
		about.Split(all, ";");
		key = key .. "=";
		for (int i = 0; i < all.Size(); i++) if (all[i].IndexOf(key) == 0) return all[i].Mid(key.Length());
		return "";
	}
	static clearscope double Num(String about, String key, double d) { String s = Get(about, key); return s == "" ? d : s.ToDouble(); }
	static clearscope Vector3 Vec(String s)
	{
		Array<String> n;
		// (forge2/things.py writes its places with commas: read at blanks alone every one of them was nought, a tracker had no nose and hung in his middle. Eradication on RS Engine, 28 December 2026)
		s.Split(n, s.IndexOf(",") >= 0 ? "," : " ");
		return n.Size() < 3 ? (0, 0, 0) : (n[0].ToDouble(), n[1].ToDouble(), n[2].ToDouble());
	}
}
class VDVR_LaserDot : Actor
{
	Default { +NOINTERACTION +NOBLOCKMAP +NOGRAVITY +FORCEXYBILLBOARD RenderStyle "Add"; Scale 0.05; }
	States { Spawn: VDXD A -1 Bright; Stop; }
}
// where they come from
class VDVR_PartsGame : EventHandler
{
	static const String PARTS[] = { "VDVR_FistFront", "VDVR_FistFrontSledge", "VDVR_FistFrontVolts", "VDVR_SawBarrel", "VDVR_SawBarrelHell", "VDVR_SawFront", "VDVR_SawFrontHorns", "VDVR_SawStock", "VDVR_PistolBarrel", "VDVR_PistolBarrelComp", "VDVR_PistolFront", "VDVR_PistolStock", "VDVR_PistolSight", "VDVR_PistolMagLong", "VDVR_UacPistolBarrel", "VDVR_UacPistolBarrelHorns", "VDVR_UacPistolFront", "VDVR_UacPistolStock", "VDVR_UacPistolSight", "VDVR_UacPistolSightHorns", "VDVR_ShotgunBarrel", "VDVR_ShotgunBarrelTrench", "VDVR_ShotgunFront", "VDVR_ShotgunStock", "VDVR_ShotgunStockSawn", "VDVR_SuperBarrel", "VDVR_SuperBarrelShort", "VDVR_SuperFront", "VDVR_SuperStock", "VDVR_SuperStockRound", "VDVR_ChaingunBarrel", "VDVR_ChaingunBarrelThree", "VDVR_ChaingunFront", "VDVR_ChaingunStock", "VDVR_ChaingunMagCrate", "VDVR_RocketBarrel", "VDVR_RocketBarrelMaw", "VDVR_RocketFront", "VDVR_RocketStock", "VDVR_RocketStockQuiver", "VDVR_PlasmaBarrel", "VDVR_PlasmaBarrelDish", "VDVR_PlasmaFront", "VDVR_PlasmaStock", "VDVR_PlasmaMagPack", "VDVR_BfgBarrel", "VDVR_BfgBarrelOrgan", "VDVR_BfgFront", "VDVR_BfgStock", "VDVR_BfgStockFlasks", "VDVR_Holo", "VDVR_RedDot", "VDVR_PistolDot", "VDVR_LaserBox", "VDVR_Foregrip", "VDVR_Suppressor", "VDVR_PistolSuppressor", "VDVR_BenchUnderLantern", "VDVR_BenchCharmDice" };
	int live[MAXPLAYERS];
	static int From(PlayerInfo pl) { let c = CVar.GetCVar("vdvr_parts_by", pl); return c ? c.GetInt() : 0; }
	override void WorldTick()
	{
		for (int i = 0; i < MAXPLAYERS; i++)
		{
			let p = playeringame[i] ? players[i].mo : null;
			if (!p || p.Health <= 0) { live[i] = 0; continue; }
			if (++live[i] != 6 || From(players[i]) != 0) continue;
			for (int k = PARTS.Size() - 1; k >= 0; k--)              // the last one given is the first one found
			{
				Name n = PARTS[k]; class<Inventory> c = n;
				if (c && !p.FindInventory(c)) p.GiveInventory(c, 9);
			}
		}
	}
	// big monsters drop what you have not got: always from 1000 health up, one time in three from 500
	override void WorldThingDied(WorldEvent e)
	{
		let m = e.Thing;
		if (!m || !m.bISMONSTER || m.SpawnHealth() < 500 || (m.SpawnHealth() < 1000 && random[Parts](0, 2))) return;
		let p = m.target ? PlayerPawn(m.target) : null;
		if (!p) p = players[0].mo;
		if (!p || !p.player || From(p.player) != 1) return;
		Array<String> none;
		for (int k = 0; k < PARTS.Size(); k++) { Name n = PARTS[k]; class<Inventory> c = n; if (c && !p.FindInventory(c)) none.Push(PARTS[k]); }
		if (none.Size() == 0) return;
		Name n = none[random[Parts](0, none.Size() - 1)]; class<Actor> c = n;
		let d = Actor.Spawn(c, m.pos + (0, 0, m.height / 2), ALLOW_REPLACE);
		if (d) { d.vel = (frandom[Parts](-3, 3), frandom[Parts](-3, 3), 6); d.bDropped = true; }
	}
}
