// THE LOOKS OF A GUN: RSQ FX Lab: Guns on the forge's own guns. Put into a set by forge2/looks.py, which also writes the picture side (kit/looks.fp).
// One meaning for a colour, his rule (2026-12-15): green, blue, purple and orange are a legendary's; glitching is low ammo; red is empty; cyan is a head
// shot; white is a level; pale ice is a life. States are steady, events are one beat over the top and then gone.
// The rules are RSQFXG_Handler's (fx/fxlab/guns/zscript/rsqfxg_handler.zs: Hand, MagStep, Rarity, Element, HeadShots, Lives, NetworkProcess), asked of the same
// services by name: RS_ScoreService, RSQGB_Service, RSLDP_Service. What differs: a gun here is many layers, so a layer is shown under a second sprite whose
// picture is one dot, and its translation says the look. Nothing of the gun is changed, and a gun in each hand can show another.
class VDVR_Looks : EventHandler
{
	const HANDS = 16;        // MAXPLAYERS * 2, a player's main hand and then his off hand
	enum EBeat { NONE, HEAD, SWEEP, LIFE }

	Weapon held[HANDS]; bool worn[HANDS];
	int beatOf[HANDS], since[HANDS], elemOf[HANDS], asked[HANDS], had[HANDS], lit[HANDS], fired[HANDS], livesOf[MAXPLAYERS];
	Array<Actor> hit; Array<int> hitBy, hitAt;
	Array<string> ldFor; Array<int> ldIs, ldAt;

	transient bool ready;
	double bandAt, bandWide;
	transient Array<int> own, other;
	transient Array<string> gunOf; transient Array<double> gunFrom, gunTo;      // where each gun begins and ends, cm from the hand
	transient Service score, bonsai, legends;
	transient CVar shaders;

	override void WorldLoaded(WorldEvent e)
	{
		ready = false;
		for (int i = 0; i < MAXPLAYERS; i++) livesOf[i] = -1;      // a new map or a load: read fresh, no beat
		hit.Clear(); hitBy.Clear(); hitAt.Clear();
	}
	static Service Ask(string n) { let it = ServiceIterator.Find(n); return it.Next(); }
	void Init()
	{
		if (ready) return;
		ready = true;
		score = Ask("RS_ScoreService"); bonsai = Ask("RSQGB_Service"); legends = Ask("RSLDP_Service");
		shaders = CVar.FindCVar("gl_customshader");
		own.Clear(); other.Clear();
		string all = "VD08 VDZ0 VD0A VDZ1 VD0G VDZ2 VD18 VDZ3 VD1C VDZ4 VD1G VDZ5 VD1R VDZ6 VD1T VDZ7 VD28 VDZ8 VD2A VDZ9 VD2C VDZA VD2G VDZB VD2J VDZC VD2M VDZD VD2T VDZE VD2Z VDZF VD38 VDZG VD3A VDZH VD3B VDZI VD3C VDZJ VD3G VDZK VD3I VDZL VD3J VDZM VD3M VDZN VD3T VDZO VD48 VDZP VD4C VDZQ VD4G VDZR VD4J VDZS VD4M VDZT VD4T VDZU VD58 VDZV VD5A VDZW VD5G VDY1 VD5J VDY2 VD5M VDY4 VD5R VDY6 VD5T VDY7 VD68 VDY9 VD6G VDYA VD6J VDYC VD6M VDYE VD6R VDYF VD6T VDYI VD78 VDYJ VD7A VDYK VD7G VDYL VD7J VDYM VD7M VDYN VD7R VDYP VD7T VDYR VD88 VDYS VD8G VDYU VD8R VDYV VD8T VDYW VD98 VDYY VD9A VDYZ VD9C VDX0 VD9G VDX1 VD9J VDX2 VD9M VDX3 VD9T VDX4 VD9Z VDX5 VDG0 VDX6 VDG3 VDX7 VDG6 VDX8 VDGB VDX9 VDGF VDXA VDGG VDXB VDGJ VDXC VDGK VDXE VDGL VDXI VDGM VDXJ VDGS VDXK VDGY VDXL VDH2 VDXM VDH3 VDXN VDH6 VDXO VDH9 VDXP VDHE VDXQ VDHH VDXR VDHJ VDXS VDHN VDXT VDHP VDXU VDHU VDXV VDHZ VDXW VDI0 VDXX VDI2 VDXY VDI6 VDXZ VDI8 VDW0 VDIC VDW2 VDIH VDW3 VDIJ VDW4 VDIM VDW6 VDIP VDW8 VDIS VDW9 VDIX VDWA VDW1 VDWD VDW5 VDWE VDW7 VDWF VDWB VDWH VDWC VDWI VDWG VDWJ VDWK VDWL VDWN VDWM VDWQ VDWO VDWT VDWP VDWV VDWR VDY0 VDWS VDY3 VDWU VDY5 VDWW VDY8 VDWX VDYB VDWY VDYD VDWZ VDYG VDV0 VDYH VDV1 VDYO VDV2 VDYQ VDV3 VDYT VDV4 VDYX VDV5";
		Array<string> two; all.Split(two, " ", TOK_SKIPEMPTY);
		for (int i = 0; i + 1 < two.Size(); i += 2)
		{
			Name a = two[i], b = two[i + 1];
			int x = Actor.GetSpriteIndex(a), y = Actor.GetSpriteIndex(b);
			if (x > 0 && y > 0) { own.Push(x); other.Push(y); }
		}
		gunOf.Clear(); gunFrom.Clear(); gunTo.Clear();
		string spans = "VDVR_Bfg -42.8 50.1 VDVR_Chaingun -11.4 70.4 VDVR_Fist -4.5 2.7 VDVR_Pistol -6.5 16.1 VDVR_Plasma -10.7 70.6 VDVR_Rocket -32.8 64.8 VDVR_Saw -12.3 70.1 VDVR_Shotgun -25.1 72.8 VDVR_Super -32.0 54.5 VDVR_UacPistol -7.2 15.3"; two.Clear(); spans.Split(two, " ", TOK_SKIPEMPTY);
		for (int i = 0; i + 2 < two.Size(); i += 3) { gunOf.Push(two[i]); gunFrom.Push(two[i + 1].ToDouble()); gunTo.Push(two[i + 2].ToDouble()); }
	}
	// on when the set's own switch is on, and FX Lab: Guns' as well when he has that loaded
	static bool On(PlayerInfo p, string mine, string lab)
	{
		let c = CVar.GetCVar("vdvr_look_" .. mine, p);
		if (c && !c.GetBool()) return false;
		let a = CVar.FindCVar("rsqfxgx_on"), b = CVar.FindCVar("rsqfxgx_" .. lab);
		return (!a || a.GetBool()) && (!b || b.GetBool());
	}

	override void WorldTick()
	{
		Init();
		for (int i = 0; i < MAXPLAYERS; i++)
		{
			if (!playeringame[i] || !players[i].mo) continue;
			Hand(i, 0); Hand(i, 1);
		}
		HeadShots(); Lives();
	}
	void Beat(int h, int kind) { beatOf[h] = kind; since[h] = level.maptime; }

	void Hand(int pn, int off)
	{
		let p = players[pn]; int h = pn * 2 + off;
		Weapon w = off ? p.OffhandWeapon : p.ReadyWeapon;
		let g = VDVR_Gun(w);
		if (w != held[h])
		{
			if (worn[h]) Paint(p, off, 0);                         // the layer the next gun is drawn on is the same one
			held[h] = w; worn[h] = false; beatOf[h] = NONE; asked[h] = -999; fired[h] = -999;
			had[h] = g ? Loaded(g) : 0; lit[h] = g ? g.flash : 0;
			return;
		}
		if (!g) return;
		int n = Loaded(g);
		if (g.flash > lit[h] || (n < had[h] && g.magIn && g.phase == 0)) fired[h] = level.maptime;
		had[h] = n; lit[h] = g.flash;
		// (a switch turned off takes the look off the gun at once; and with the engine's Material Shaders off there is nothing that could draw one)
		TranslationID look = 0;
		if (!shaders || shaders.GetBool()) look = Wanted(p, pn, off, h, g);
		if (int(look) != 0 || worn[h]) Paint(p, off, look, g);
		worn[h] = int(look) != 0;
	}
	static int Loaded(VDVR_Gun g) { return g.Direct() ? g.Spare() : g.rounds + g.chamber; }

	// 0 nothing, or the translation's number
	TranslationID Wanted(PlayerInfo p, int pn, int off, int h, VDVR_Gun g)
	{
		static const double AT[] = { 0.92, 0.66, 0.40, 0.14 };       // muzzle to stock, two tics each
		int t = level.maptime - since[h];
		bandWide = 0;
		string c = g.GetClassName();
		if (c.Length() > 4 && c.Mid(c.Length() - 4) == "Twin") c = c.Left(c.Length() - 4);
		// a beat, over everything, then gone
		if (beatOf[h] == HEAD) { if (t < 5) return Say(t < 2 ? "F2L_H1" : "F2L_H2"); beatOf[h] = NONE; }
		else if (beatOf[h] == SWEEP) { int i = gunOf.Find(c); if (t < 8 && i < gunOf.Size()) { double a = gunFrom[i], z = gunTo[i]; bandAt = a + (z - a) * AT[t / 2]; bandWide = (z - a) * 0.14; return Stripe(bandAt, bandWide); } beatOf[h] = NONE; }
		else if (beatOf[h] == LIFE) { if (t < 7) return Say(t < 3 ? "F2L_L1" : "F2L_L2"); beatOf[h] = NONE; }
		// the magazine, over what stands
		int m = Step(g);
		if (m == 6 && On(p, "empty", "empty")) return Say("F2L_E");
		if (m >= 1 && m <= 5 && On(p, "ammo", "ammored")) return Say("F2L_A" .. m);
		// a legendary's colour, and Gun Bonsai's elements on top of it: fire and lightning as veins, acid and poison as a creeping coat
		int r = On(p, "legend", "gold") ? Rarity(g) : -1, e = On(p, "element", "elem") ? Element(p, off, h) : 0;
		if (r < 0 && !e) return 0;
		return Say(String.Format("F2L_S%d%d%d", r < 0 ? 0 : clamp(r, 0, 3) + 1, e & 3, (e >> 2) & 3));
	}
	static TranslationID Say(string n) { Name k = n; return Translate.GetID(k); }

	// the white band, x cm along a thing from its own middle. Its colour says where and how wide (forge2/looks.py makes 64 places by eight widths)
	static TranslationID Stripe(double x, double wide)
	{
		static const int BROAD[] = { 3, 5, 7, 10, 14, 19, 25, 32 };
		int k = 0; double w = wide * 255 / 160;
		while (k < 7 && BROAD[k] < w - 1) k++;
		return Say(String.Format("F2L_B%d_%d", k, clamp(int((x + 50) / 160 * 255 / 4 + 0.5), 0, 63)));
	}

	// 0 above two thirds of what it holds, 1 to 5 from there down to its last round, 6 empty (MagStep)
	static int Step(VDVR_Gun g)
	{
		if (!g.feed || g.clipSize <= 0) return 0;
		int most = g.clipSize, n = g.Direct() ? g.Endless() ? most : min(most, g.Spare()) : g.rounds + g.chamber;
		if (most == 1 && g.owner)                                  // one shot at a time: what is left for it is what there is to watch
		{
			let a = g.owner.FindInventory(g.feed);
			if (g.Endless() || !a) return n > 0 ? 0 : 6;
			most = max(1, a.MaxAmount / g.Unit()); n += g.Direct() ? g.Spare() - n : g.Spare();
		}
		if (n <= 0) return 6;
		double f = double(n) / most, from = 2.0 / 3;
		if (f > from || most == 1) return 0;
		return n == 1 ? 5 : clamp(int((from - f) / from * 5) + 1, 1, 5);
	}
	// the rarity of the legendary it holds, -1 for none. No effect in the answer, no legendary
	int Rarity(VDVR_Gun g)
	{
		if (!legends) return -1;
		string c = g.GetClassName(); int i = ldFor.Find(c);
		if (i < ldFor.Size() && level.maptime >= ldAt[i] && level.maptime - ldAt[i] < 35) return ldIs[i];
		int r = -1;
		Array<string> a; string s = legends.GetString("ld_legend", c, 0, 0, null);
		s.Split(a, "|");
		if (a.Size() >= 2 && a[1] != "") r = clamp(a[0].ToInt(), 0, 3);
		if (i < ldFor.Size()) { ldIs[i] = r; ldAt[i] = level.maptime; } else { ldFor.Push(c); ldIs.Push(r); ldAt.Push(level.maptime); }
		return r;
	}
	// Gun Bonsai's on this hand's gun: 1 fire, 2 lightning, 4 acid, 8 poison
	int Element(PlayerInfo p, int off, int h)
	{
		if (!bonsai) return 0;
		if (level.maptime >= asked[h] && level.maptime - asked[h] < 35) return elemOf[h];
		asked[h] = level.maptime; elemOf[h] = 0;
		static const Name CLS[] = { 'TFLV_Upgrade_IncendiaryShots', 'TFLV_Upgrade_ShockingInscription', 'TFLV_Upgrade_CorrosiveShots', 'TFLV_Upgrade_PoisonShots' };
		Array<string> ups; string s = bonsai.GetString("upgrades", "", off, 0, p.mo);
		s.Split(ups, "|");
		for (int i = 0; i < ups.Size(); i++)
		{
			Array<string> f; ups[i].Split(f, ":");
			if (f.Size() < 5 || f[4] != "1" || f[1].ToInt() < 1) continue;
			Name c = f[3];
			for (int k = 0; k < 4; k++) if (c == CLS[k]) elemOf[h] |= 1 << k;
		}
		return elemOf[h];
	}

	// every layer of that hand's gun under its other sprite, in the look's colour; 0 puts the gun back
	void Paint(PlayerInfo p, int off, TranslationID look, VDVR_Gun g = null)
	{
		for (let ps = p.psprites; ps; ps = ps.Next)
		{
			if (!ps.Caller || (ps.Caller == p.OffhandWeapon ? 1 : 0) != off) continue;
			// never the glass of a sight: a scope's is a camera's picture, and the engine films into the one without a colour only. Under a look it wore an empty copy: a black glass on a gun that was low (2026-12-25)
			let mine = VDVR_Gun(ps.Caller);
			if (mine && ps.ID == mine.L_LENS + mine.side * 30) { if (int(ps.Translation) != 0) ps.Translation = 0; continue; }
			int s = ps.Sprite, i;
			if (int(look) != 0)
			{
				i = own.Find(s);
				if (i < own.Size()) ps.Sprite = SpriteID(other[i]);
				else { i = other.Find(s); if (i >= other.Size()) { if (ps.ID == PSP_WEAPON || ps.ID == PSP_OFFHANDWEAPON) ps.Translation = 0; continue; } }
				int at = g && bandWide > 0 ? g.PlaceOf(ps.ID - g.side * 30) : -1;
				if (at >= 0) { Vector3 q = g.Place(at); ps.Translation = Stripe(bandAt - q.x, bandWide); } else ps.Translation = look;      // (a part is made about the place it goes on by)
			}
			else
			{
				i = other.Find(s);
				if (i < other.Size()) { ps.Sprite = SpriteID(own[i]); ps.Translation = 0; }
				else if (own.Find(s) < own.Size() || ps.ID == PSP_WEAPON || ps.ID == PSP_OFFHANDWEAPON) ps.Translation = 0;      // (a part is given its own sprite again every tic, so it is not under the other one here)
			}
		}
	}

	// ---- the beats
	override void WorldThingDamaged(WorldEvent e)
	{
		if (!score || !e.Thing || !e.Thing.bIsMonster || !e.DamageSource || !e.DamageSource.player || hit.Size() >= 32) return;
		hit.Push(e.Thing); hitBy.Push(e.DamageSource.PlayerNumber()); hitAt.Push(level.maptime);
	}
	void HeadShots()                                           // Score says it a tic later. It is on the hand that fired last, within three tics
	{
		for (int i = hit.Size() - 1; i >= 0; i--)
		{
			if (hitAt[i] >= level.maptime) continue;
			int a = hitBy[i] * 2, b = a + 1, now = level.maptime;
			if (score && hit[i] && score.GetInt("headshot", "", 0, 0, hit[i]) == 1 && On(players[hitBy[i]], "head", "hspulse"))
			{
				bool x = now - fired[a] <= 3, y = now - fired[b] <= 3;
				if (x || y) Beat(y && (!x || fired[b] > fired[a]) ? b : a, HEAD);
			}
			hit.Delete(i); hitBy.Delete(i); hitAt.Delete(i);
		}
	}
	void Lives()
	{
		if (!score) return;
		for (int i = 0; i < MAXPLAYERS; i++)
		{
			if (!playeringame[i] || !players[i].mo) continue;
			int n = score.GetInt("lives", "", 0, 0, players[i].mo);
			if (n < 0) continue;
			if (livesOf[i] >= 0 && n > livesOf[i] && On(players[i], "life", "lifepulse")) { Beat(i * 2, LIFE); Beat(i * 2 + 1, LIFE); }
			livesOf[i] = n;
		}
	}
	override void NetworkProcess(ConsoleEvent e)
	{
		if (!(e.Name ~== "bonsai-level-up") || e.Player < 0 || !players[e.Player].mo || !On(players[e.Player], "level", "lvsweep")) return;
		Init();
		int hand = 0;
		if (e.Args[0] == 1 && bonsai)
		{
			int lv = e.Args[1], a = bonsai.GetInt("level", "", 0, 0, players[e.Player].mo), b = bonsai.GetInt("level", "", 1, 0, players[e.Player].mo);
			if (!(a == lv || a == lv - 1) && (b == lv || b == lv - 1)) hand = 1;
		}
		Beat(e.Player * 2 + hand, SWEEP);
	}
}
class VDVR_LookNames : Actor      // the engine only knows a sprite that some state names
{
	States
	{
	Spawn:
		VDZ0 A 0;
		VDZ1 A 0;
		VDZ2 A 0;
		VDZ3 A 0;
		VDZ4 A 0;
		VDZ5 A 0;
		VDZ6 A 0;
		VDZ7 A 0;
		VDZ8 A 0;
		VDZ9 A 0;
		VDZA A 0;
		VDZB A 0;
		VDZC A 0;
		VDZD A 0;
		VDZE A 0;
		VDZF A 0;
		VDZG A 0;
		VDZH A 0;
		VDZI A 0;
		VDZJ A 0;
		VDZK A 0;
		VDZL A 0;
		VDZM A 0;
		VDZN A 0;
		VDZO A 0;
		VDZP A 0;
		VDZQ A 0;
		VDZR A 0;
		VDZS A 0;
		VDZT A 0;
		VDZU A 0;
		VDZV A 0;
		VDZW A 0;
		VDY1 A 0;
		VDY2 A 0;
		VDY4 A 0;
		VDY6 A 0;
		VDY7 A 0;
		VDY9 A 0;
		VDYA A 0;
		VDYC A 0;
		VDYE A 0;
		VDYF A 0;
		VDYI A 0;
		VDYJ A 0;
		VDYK A 0;
		VDYL A 0;
		VDYM A 0;
		VDYN A 0;
		VDYP A 0;
		VDYR A 0;
		VDYS A 0;
		VDYU A 0;
		VDYV A 0;
		VDYW A 0;
		VDYY A 0;
		VDYZ A 0;
		VDX0 A 0;
		VDX1 A 0;
		VDX2 A 0;
		VDX3 A 0;
		VDX4 A 0;
		VDX5 A 0;
		VDX6 A 0;
		VDX7 A 0;
		VDX8 A 0;
		VDX9 A 0;
		VDXA A 0;
		VDXB A 0;
		VDXC A 0;
		VDXE A 0;
		VDXI A 0;
		VDXJ A 0;
		VDXK A 0;
		VDXL A 0;
		VDXM A 0;
		VDXN A 0;
		VDXO A 0;
		VDXP A 0;
		VDXQ A 0;
		VDXR A 0;
		VDXS A 0;
		VDXT A 0;
		VDXU A 0;
		VDXV A 0;
		VDXW A 0;
		VDXX A 0;
		VDXY A 0;
		VDXZ A 0;
		VDW0 A 0;
		VDW2 A 0;
		VDW3 A 0;
		VDW4 A 0;
		VDW6 A 0;
		VDW8 A 0;
		VDW9 A 0;
		VDWA A 0;
		VDWD A 0;
		VDWE A 0;
		VDWF A 0;
		VDWH A 0;
		VDWI A 0;
		VDWJ A 0;
		VDWL A 0;
		VDWM A 0;
		VDWO A 0;
		VDWP A 0;
		VDWR A 0;
		VDWS A 0;
		VDWU A 0;
		VDWW A 0;
		VDWX A 0;
		VDWY A 0;
		VDWZ A 0;
		VDV0 A 0;
		VDV1 A 0;
		VDV2 A 0;
		VDV3 A 0;
		VDV4 A 0;
		VDV5 A 0;
		Stop;
	}
}
