// THE FREE HAND while one of this set's guns is out: open, closed, or with a magazine or shells in it. Put into the off hand only when that
// hand is empty (or holds the RSQ sets' own empty hand), and the hand it found is given back when the gun goes away.
// THE ONE HAND (forge2/onehand.py). Every grip of every gun of the set is a named clip in one small model, and the engine moves the fingers
// from one to the next at the headset's own rate. A model's clip belongs to an actor, not to a layer, so the hand on the gun is an actor of
// its own that its layer is drawn for. Each grip has its own picture of the same hand: the gun's shadow is painted in it.
class VDVR_Hand : Inventory
{
	const REGRIP = 7; const PULL = 2;                      // tics: from one grip to another, and for the trigger finger
	Name grip; int at; Name worn;
	Default { Inventory.MaxAmount 1; +DECOUPLEDANIMATIONS +INVENTORY.UNDROPPABLE +INVENTORY.UNTOSSABLE }
	static VDVR_Hand Of(PlayerPawn p, class<VDVR_Hand> c)
	{
		if (!p.FindInventory(c)) p.GiveInventory(c, 1);
		return VDVR_Hand(p.FindInventory(c));
	}
	Name held; int suitNow;
	String fit, fitPath, fitNow;                           // RSQ Avatar's outfit for this hand, "" none
	// tics: how long the fingers take to a frame of the clip they are in already
	void Hold(int suit, Name g, int frame = 0, bool smooth = true, int tics = PULL)
	{
		if (suit != suitNow || !(fit == fitNow)) { suitNow = suit; fitNow = fit; Skin(self, suit, self is "VDVR_HandLeft", fitPath, fit); grip = 'None'; worn = 'None'; held = 'None'; }
		[grip, at, worn] = Pose(self, g, frame, smooth, grip, at, worn, suit, tics);
	}
	void Bring(Name m, String pic) { held = Carry(self, m, pic, held); }
	// WHOSE HAND IT IS: the glove, or the avatar's own (forge2/fingers.py): another model on the same bones with the same clips in the same order
	static void Skin(Actor a, int suit, bool left, String fPath = "", String fPic = "")
	{
		static const String SUITS[] = { "rsqav.png", "rsqav_blue.png", "rsqav_dg.png", "rsqav_dg_blue.png" };
		String m = left ? "hand_left.iqm" : "hand_right.iqm", pic = "open_hand.png";
		if (suit) { m = left ? "vdvr_bones_left.iqm" : "vdvr_bones_right.iqm"; pic = VDVR_At.Own() ? "vdvr_skin.png" : SUITS[clamp(suit - 1, 0, 3)]; }
		bool fits = suit && fPic != ""; if (fits) pic = fPic;
		Name mn = m, pn = pic;
		a.A_ChangeModel("", 0, suit ? "models/rsqav" : "models/vdvr", mn, 0, fits ? fPath : suit ? "models/rsqav" : "models/vdvr", pn, CMDL_USESURFACESKIN);
		a.A_ChangeModel("", 1, flags: CMDL_HIDEMODEL);
	}
	// a thing in that hand, or none. It is on the palm's bone, so it goes where the palm goes
	static Name Carry(Actor a, Name m, String pic, Name was)
	{
		if (m == was) return was;
		if (m == 'None') a.A_ChangeModel("", 1, flags: CMDL_HIDEMODEL);
		else { Name k = pic; a.A_ChangeModel("", 1, "models/vdvr", m, 0, "models/vdvr", k, CMDL_USESURFACESKIN); }
		return m;
	}
	// any actor made of the hand: a grip, how far through it, and what it was doing before
	static Name, int, Name Pose(Actor a, Name g, int frame, bool smooth, Name was, int wasAt, Name wore, int suit = 0, int tics = PULL)
	{
		// each grip's picture has its own shadows painted in it. Put on as the fingers set off, a closing hand is black inside while it is still open:
		// so it changes half way, when nothing can be told apart; an opening hand changes at once. (The avatar's hand has one picture.)
		if (was != g) a.special2 = level.maptime;
		bool due = !smooth || was == 'None' || wore == 'None' || wore == 'away' || g == 'open' || level.maptime < a.special2 || level.maptime - a.special2 >= REGRIP / 2 + 1;
		if (!suit && wore != g && g != 'away' && due)
		{
			String pic = Shaded(g) .. "_hand.png"; Name n = pic;
			a.A_ChangeModel("", 0, "", "", 0, "models/vdvr", n, CMDL_USESURFACESKIN);
			wore = g;
		}
		if (was != g || wasAt != frame) a.SetAnimation(g, 0, frame, interpolateTics: was == g ? tics : REGRIP, flags: smooth && was != 'None' ? 0 : SAF_INSTANT);
		return g, frame, wore;
	}
	// a movement has no picture of its own: it wears that of the grip it is nearest to
	static String Shaded(String g)
	{
		if (g == "rest" || g == "palm" || g == "pinch") return "open";
		int i = g.IndexOf("_near"); if (i > 0) return "open";
		i = g.IndexOf("_lend"); if (i > 0) return g.Left(i) .. "_carry";
		i = g.IndexOf("_auto"); if (i > 0) return "open";
		return g;
	}
	States { Spawn: TNT1 A -1; Stop; Show: VDXH A -1; Stop; }
}
class VDVR_HandRight : VDVR_Hand { }
class VDVR_HandLeft : VDVR_Hand { }

// the hand that is not on the gun: open, closed, or with a magazine or shells in it. Two ways to draw it: the one hand's clips, or, with the
// avatar's body on, that body's own gauntlet, which is a model a pose (forge2/suit.py)
class VDVR_FreeHand : Weapon
{
	int looks, step; VDVR_Gun gun;                               // as the gun last asked
	bool dressed;                                               // it has worn an outfit's picture (avatar/bridge/avatar.zs, Dress)
	Name thing;                                                 // a lantern, a knife: what it holds while nothing is asked of it (kit/things.zs; none in most sets)
	bool Lent() { return lentAt > 0 && level.maptime + 1 - lentAt >= 0 && level.maptime + 1 - lentAt <= 1; }
	bool keeps;                                                 // a thing it holds for a moment, a lighter: closed round it is no other work
	bool Idle() { return !Lent() && (looks == 0 || looks >= PALM || (keeps && looks == 1)); }
	// what it does: 0 at rest, 1 closed, 2 with a magazine or shells, 3 to 6 not here (it is drawn on the gun), 7 on its way to a thing (step: how near), 8 a flat palm, 9 just let go
	const NEARBY = 7; const PALM = 8; const LETGO = 9; const POINT = 10; const PINCH = 11;      // 10 the first finger out, 11 thumb and first finger together
	int clenchAt;                                                // and swung, with RSQ Melee there: a fist, and quickly
	int lentAt, spreadAt;                                        // level.maptime + 1 another mod last drew this hand itself, or asked for its fingers spread (RSQ Avatar's gestures)
	// EVERY POSE IS A FRAME OF A SPRITE, NOT A CLIP (forge2/freehand.py; MODELDEF.vdvrfree). With DECOUPLEDANIMATIONS, or a model or a skin put on by
	// A_ChangeModel, the engine drew this hand once more for every layer another mod hangs on the off hand (a watch card, a laser), in that layer's colour.
	const POSES = 72; const RESTS = 4; const NEAR = 8; const CARRY = 64;
	bool up, placed; int going, was, suitNow;                            // the pose it is in or on its way to, the one it came from, and whose hand
	Default
	{
		Tag "Free Hand";
		Weapon.AmmoUse 0; Weapon.SelectionOrder 9999; Weapon.BobStyle "InverseSmooth";
		+WEAPON.OFFHANDWEAPON +WEAPON.NOALERT +WEAPON.NOAUTOFIRE +WEAPON.WIMPY_WEAPON +WEAPON.NOAUTOSWITCHTO +WEAPON.CHEATNOTWEAPON +INVENTORY.UNDROPPABLE
	}
	void Show(PlayerPawn p, int look, VDVR_Gun g, int s = 0) { looks = look; gun = g; step = s; Wear(p); }
	action void A_Dress(bool ready = false) { let p = PlayerPawn(self); if (!(player.ReadyWeapon is "VDVR_Gun")) { invoker.looks = 0; invoker.gun = null; } invoker.up = ready; invoker.Wear(p); }
	action void A_HandReady() { A_WeaponReady(WRF_NOFIRE); A_Dress(true); }
	static int Kind(String g)
	{
		static const String HOLDS[] = { "pistol", "shotgun", "super", "chaingun", "rocket", "plasma", "uacpistol" };
		for (int i = 0; i < HOLDS.Size(); i++) if (HOLDS[i] == g) return i;
		return -1;
	}
	// which pose, or -1 for none: this hand is drawn on the gun
	int Pose_()
	{
		if (looks >= 3 && looks < NEARBY) return -1;
		if (lentAt > 0 && level.maptime + 1 - lentAt >= 0 && level.maptime + 1 - lentAt <= 1 && looks != 2) return -1;
		if (thing != 'None' && Idle()) { String s = thing; s = s.MakeLower(); int k = Kind(s); if (k >= 0) return CARRY + k; }
		if (spreadAt > 0 && level.maptime + 1 - spreadAt >= 0 && level.maptime + 1 - spreadAt <= 1 && looks == 0) return 5;
		if (Clenched() && (looks == 0 || looks >= PALM)) return 4;
		int k = gun ? Kind(gun.Held()) : -1;
		if (looks == 2 && gun && gun.InHandful() > 0 && FindState("More")) return POSES + gun.InHandful() - 1;      // several rounds, or a whole cylinder (gun.zs, InHandful)
		if (looks == 2 && k >= 0) return CARRY + k;
		if (looks == NEARBY && k >= 0) return NEAR + k * 8 + clamp(step, 0, 7);
		// at rest it is never quite still: every few seconds the fingers settle another way
		return looks == 1 ? 4 : looks == PALM ? 5 : looks == LETGO ? 7 : looks == POINT ? POSES - 1 : looks == PINCH ? 6 : (level.maptime / 85) % 4;
	}
	static int, int Pic(int suit, int pose)
	{
		static const String WHO[] = { "N", "P", "Q", "R", "T" };
		String s = String.Format("VD%s%c", WHO[suit], 65 + pose / 26); Name n = s;
		return Actor.GetSpriteIndex(n), pose % 26;
	}
	// two states a pose (going there, and there), in runs: every pose in 7 tics, every pose in 3, the rests in 26
	State To(int suit, int pose, int tics)
	{
		if (pose >= POSES) return FindState("More") + (suit * 4 + pose - POSES) * 2;
		int n = suit * (POSES * 2 + RESTS) + (tics > 7 ? POSES * 2 : tics < 7 ? POSES : 0) + pose;
		return FindState("Poses") + n * 2;
	}
	bool Clenched() { return clenchAt > 0 && level.maptime + 1 - clenchAt >= 0 && level.maptime + 1 - clenchAt <= 1; }
	void Wear(PlayerPawn p)
	{
		let ps = p && p.player ? p.player.FindPSprite(PSP_OFFHANDWEAPON) : null;
		if (!ps || ps.Caller != self) return;
		int suit = VDVR_At.Suit(p), want = Pose_(), sp, fr;
		if (want < 0)                                           // not here
		{
			if (up && !(placed && going == -1)) { going = -1; placed = true; suitNow = suit; ps.SetState(To(suit, 0, 7) + 1); }
			else { ps.Sprite = GetSpriteIndex('TNT1'); ps.Frame = 0; going = -1; }
			return;
		}
		if (!up) { placed = false; [sp, fr] = Pic(suit, want); ps.Sprite = sp; ps.Frame = fr; going = want; was = want; suitNow = suit; return; }      // on its way up or down
		bool here = placed && going >= 0 && suit == suitNow;
		if (here && going == want) return;
		if (!here) { going = want; was = want; suitNow = suit; placed = true; ps.SetState(To(suit, want, 7) + 1); return; }            // at once
		// from the nearer of the two it is between, if it is on its way still
		int from = ps.CurState.Tics > 1 && ps.Tics * 2 > ps.CurState.Tics ? was : going;
		int tics = want == 4 && Clenched() ? 3 : want < RESTS && going < RESTS ? 26 : want >= NEAR && want < CARRY && going >= NEAR && going < CARRY ? 3 : 7;
		was = from; going = want;
		ps.SetState(To(suit, want, tics));
		[sp, fr] = Pic(suit, from); ps.Sprite = sp; ps.Frame = fr;
	}
	// the engine asks the off hand's weapon where the layers of the hand on the gun are, because that hand is not the gun's own: they kick with it
	ui int asked; ui double askedAt;                             // the engine asks the second question wrongly: gun.zs, ModifyBobLayer3D
	ui VDVR_LayerGuest guest; ui bool guestAsked;
	override Vector3, Vector3 ModifyBobLayer3D(Vector3 t, Vector3 r, int layer, double f)
	{
		asked = layer; askedAt = f;
		if (layer >= VDVR_LayerGuest.FROM && layer != PSP_OFFHANDWEAPON)                        // a guest's layer (below): RSQ Avatar's arms
		{
			if (!guestAsked) { guestAsked = true; guest = VDVR_LayerGuest.Find(); }
			if (guest && guest.Has(layer)) [t, r] = guest.Place(self, layer, f);
			return t, r;
		}
		let g = owner && owner.player ? VDVR_Gun(owner.player.ReadyWeapon) : null;
		if (g && (layer == VDVR_Gun.L_HAND || layer == VDVR_Gun.L_OFF || (layer >= VDVR_Gun.L_PARTS && layer <= VDVR_Gun.L_PART))) { [t, r] = g.ModifyBobLayer3D(t, r, layer, f); }
		return t, r;
	}
	override Vector3 ModifyBobPivotLayer3D(int layer, double f)
	{
		layer = asked; f = askedAt;
		let g = owner && owner.player ? VDVR_Gun(owner.player.ReadyWeapon) : null;
		return g && (layer == VDVR_Gun.L_HAND || layer == VDVR_Gun.L_OFF || (layer >= VDVR_Gun.L_PARTS && layer <= VDVR_Gun.L_PART)) ? g.ModifyBobPivotLayer3D(layer, f) : BobPivot3D;
	}
	States
	{
	Spawn: TNT1 A -1; Stop;
	Select: VDXF A 1 { A_Raise(24); A_Dress(); } Loop;          // (XF has a real picture: a weapon whose Ready has none cannot be picked up)
	Deselect: VDXF A 1 { invoker.looks = 0; invoker.gun = null; A_Dress(); A_Lower(24); } Loop;
	Ready: VDXF A 1 A_HandReady(); Loop;
	Fire: AltFire: Goto Ready;
	Held: TNT1 A -1; Stop;
	Face: TNT1 A -1 Bright; Stop;                                // a changing picture on what it holds (things.zs): which one is put on by its sprite
	Names: VDXF B 0; VDXG ABCDEFGHIJKLMNOP 0; Stop;
	Poses:                                                        // written by forge2/freehand.py
		VDNA A 7 A_HandReady(); VDNA A 1 A_HandReady(); Wait;
		VDNA B 7 A_HandReady(); VDNA B 1 A_HandReady(); Wait;
		VDNA C 7 A_HandReady(); VDNA C 1 A_HandReady(); Wait;
		VDNA D 7 A_HandReady(); VDNA D 1 A_HandReady(); Wait;
		VDNA E 7 A_HandReady(); VDNA E 1 A_HandReady(); Wait;
		VDNA F 7 A_HandReady(); VDNA F 1 A_HandReady(); Wait;
		VDNA G 7 A_HandReady(); VDNA G 1 A_HandReady(); Wait;
		VDNA H 7 A_HandReady(); VDNA H 1 A_HandReady(); Wait;
		VDNA I 7 A_HandReady(); VDNA I 1 A_HandReady(); Wait;
		VDNA J 7 A_HandReady(); VDNA J 1 A_HandReady(); Wait;
		VDNA K 7 A_HandReady(); VDNA K 1 A_HandReady(); Wait;
		VDNA L 7 A_HandReady(); VDNA L 1 A_HandReady(); Wait;
		VDNA M 7 A_HandReady(); VDNA M 1 A_HandReady(); Wait;
		VDNA N 7 A_HandReady(); VDNA N 1 A_HandReady(); Wait;
		VDNA O 7 A_HandReady(); VDNA O 1 A_HandReady(); Wait;
		VDNA P 7 A_HandReady(); VDNA P 1 A_HandReady(); Wait;
		VDNA Q 7 A_HandReady(); VDNA Q 1 A_HandReady(); Wait;
		VDNA R 7 A_HandReady(); VDNA R 1 A_HandReady(); Wait;
		VDNA S 7 A_HandReady(); VDNA S 1 A_HandReady(); Wait;
		VDNA T 7 A_HandReady(); VDNA T 1 A_HandReady(); Wait;
		VDNA U 7 A_HandReady(); VDNA U 1 A_HandReady(); Wait;
		VDNA V 7 A_HandReady(); VDNA V 1 A_HandReady(); Wait;
		VDNA W 7 A_HandReady(); VDNA W 1 A_HandReady(); Wait;
		VDNA X 7 A_HandReady(); VDNA X 1 A_HandReady(); Wait;
		VDNA Y 7 A_HandReady(); VDNA Y 1 A_HandReady(); Wait;
		VDNA Z 7 A_HandReady(); VDNA Z 1 A_HandReady(); Wait;
		VDNB A 7 A_HandReady(); VDNB A 1 A_HandReady(); Wait;
		VDNB B 7 A_HandReady(); VDNB B 1 A_HandReady(); Wait;
		VDNB C 7 A_HandReady(); VDNB C 1 A_HandReady(); Wait;
		VDNB D 7 A_HandReady(); VDNB D 1 A_HandReady(); Wait;
		VDNB E 7 A_HandReady(); VDNB E 1 A_HandReady(); Wait;
		VDNB F 7 A_HandReady(); VDNB F 1 A_HandReady(); Wait;
		VDNB G 7 A_HandReady(); VDNB G 1 A_HandReady(); Wait;
		VDNB H 7 A_HandReady(); VDNB H 1 A_HandReady(); Wait;
		VDNB I 7 A_HandReady(); VDNB I 1 A_HandReady(); Wait;
		VDNB J 7 A_HandReady(); VDNB J 1 A_HandReady(); Wait;
		VDNB K 7 A_HandReady(); VDNB K 1 A_HandReady(); Wait;
		VDNB L 7 A_HandReady(); VDNB L 1 A_HandReady(); Wait;
		VDNB M 7 A_HandReady(); VDNB M 1 A_HandReady(); Wait;
		VDNB N 7 A_HandReady(); VDNB N 1 A_HandReady(); Wait;
		VDNB O 7 A_HandReady(); VDNB O 1 A_HandReady(); Wait;
		VDNB P 7 A_HandReady(); VDNB P 1 A_HandReady(); Wait;
		VDNB Q 7 A_HandReady(); VDNB Q 1 A_HandReady(); Wait;
		VDNB R 7 A_HandReady(); VDNB R 1 A_HandReady(); Wait;
		VDNB S 7 A_HandReady(); VDNB S 1 A_HandReady(); Wait;
		VDNB T 7 A_HandReady(); VDNB T 1 A_HandReady(); Wait;
		VDNB U 7 A_HandReady(); VDNB U 1 A_HandReady(); Wait;
		VDNB V 7 A_HandReady(); VDNB V 1 A_HandReady(); Wait;
		VDNB W 7 A_HandReady(); VDNB W 1 A_HandReady(); Wait;
		VDNB X 7 A_HandReady(); VDNB X 1 A_HandReady(); Wait;
		VDNB Y 7 A_HandReady(); VDNB Y 1 A_HandReady(); Wait;
		VDNB Z 7 A_HandReady(); VDNB Z 1 A_HandReady(); Wait;
		VDNC A 7 A_HandReady(); VDNC A 1 A_HandReady(); Wait;
		VDNC B 7 A_HandReady(); VDNC B 1 A_HandReady(); Wait;
		VDNC C 7 A_HandReady(); VDNC C 1 A_HandReady(); Wait;
		VDNC D 7 A_HandReady(); VDNC D 1 A_HandReady(); Wait;
		VDNC E 7 A_HandReady(); VDNC E 1 A_HandReady(); Wait;
		VDNC F 7 A_HandReady(); VDNC F 1 A_HandReady(); Wait;
		VDNC G 7 A_HandReady(); VDNC G 1 A_HandReady(); Wait;
		VDNC H 7 A_HandReady(); VDNC H 1 A_HandReady(); Wait;
		VDNC I 7 A_HandReady(); VDNC I 1 A_HandReady(); Wait;
		VDNC J 7 A_HandReady(); VDNC J 1 A_HandReady(); Wait;
		VDNC K 7 A_HandReady(); VDNC K 1 A_HandReady(); Wait;
		VDNC L 7 A_HandReady(); VDNC L 1 A_HandReady(); Wait;
		VDNC M 7 A_HandReady(); VDNC M 1 A_HandReady(); Wait;
		VDNC N 7 A_HandReady(); VDNC N 1 A_HandReady(); Wait;
		VDNC O 7 A_HandReady(); VDNC O 1 A_HandReady(); Wait;
		VDNC P 7 A_HandReady(); VDNC P 1 A_HandReady(); Wait;
		VDNC Q 7 A_HandReady(); VDNC Q 1 A_HandReady(); Wait;
		VDNC R 7 A_HandReady(); VDNC R 1 A_HandReady(); Wait;
		VDNC S 7 A_HandReady(); VDNC S 1 A_HandReady(); Wait;
		VDNC T 7 A_HandReady(); VDNC T 1 A_HandReady(); Wait;
		VDNA A 3 A_HandReady(); VDNA A 1 A_HandReady(); Wait;
		VDNA B 3 A_HandReady(); VDNA B 1 A_HandReady(); Wait;
		VDNA C 3 A_HandReady(); VDNA C 1 A_HandReady(); Wait;
		VDNA D 3 A_HandReady(); VDNA D 1 A_HandReady(); Wait;
		VDNA E 3 A_HandReady(); VDNA E 1 A_HandReady(); Wait;
		VDNA F 3 A_HandReady(); VDNA F 1 A_HandReady(); Wait;
		VDNA G 3 A_HandReady(); VDNA G 1 A_HandReady(); Wait;
		VDNA H 3 A_HandReady(); VDNA H 1 A_HandReady(); Wait;
		VDNA I 3 A_HandReady(); VDNA I 1 A_HandReady(); Wait;
		VDNA J 3 A_HandReady(); VDNA J 1 A_HandReady(); Wait;
		VDNA K 3 A_HandReady(); VDNA K 1 A_HandReady(); Wait;
		VDNA L 3 A_HandReady(); VDNA L 1 A_HandReady(); Wait;
		VDNA M 3 A_HandReady(); VDNA M 1 A_HandReady(); Wait;
		VDNA N 3 A_HandReady(); VDNA N 1 A_HandReady(); Wait;
		VDNA O 3 A_HandReady(); VDNA O 1 A_HandReady(); Wait;
		VDNA P 3 A_HandReady(); VDNA P 1 A_HandReady(); Wait;
		VDNA Q 3 A_HandReady(); VDNA Q 1 A_HandReady(); Wait;
		VDNA R 3 A_HandReady(); VDNA R 1 A_HandReady(); Wait;
		VDNA S 3 A_HandReady(); VDNA S 1 A_HandReady(); Wait;
		VDNA T 3 A_HandReady(); VDNA T 1 A_HandReady(); Wait;
		VDNA U 3 A_HandReady(); VDNA U 1 A_HandReady(); Wait;
		VDNA V 3 A_HandReady(); VDNA V 1 A_HandReady(); Wait;
		VDNA W 3 A_HandReady(); VDNA W 1 A_HandReady(); Wait;
		VDNA X 3 A_HandReady(); VDNA X 1 A_HandReady(); Wait;
		VDNA Y 3 A_HandReady(); VDNA Y 1 A_HandReady(); Wait;
		VDNA Z 3 A_HandReady(); VDNA Z 1 A_HandReady(); Wait;
		VDNB A 3 A_HandReady(); VDNB A 1 A_HandReady(); Wait;
		VDNB B 3 A_HandReady(); VDNB B 1 A_HandReady(); Wait;
		VDNB C 3 A_HandReady(); VDNB C 1 A_HandReady(); Wait;
		VDNB D 3 A_HandReady(); VDNB D 1 A_HandReady(); Wait;
		VDNB E 3 A_HandReady(); VDNB E 1 A_HandReady(); Wait;
		VDNB F 3 A_HandReady(); VDNB F 1 A_HandReady(); Wait;
		VDNB G 3 A_HandReady(); VDNB G 1 A_HandReady(); Wait;
		VDNB H 3 A_HandReady(); VDNB H 1 A_HandReady(); Wait;
		VDNB I 3 A_HandReady(); VDNB I 1 A_HandReady(); Wait;
		VDNB J 3 A_HandReady(); VDNB J 1 A_HandReady(); Wait;
		VDNB K 3 A_HandReady(); VDNB K 1 A_HandReady(); Wait;
		VDNB L 3 A_HandReady(); VDNB L 1 A_HandReady(); Wait;
		VDNB M 3 A_HandReady(); VDNB M 1 A_HandReady(); Wait;
		VDNB N 3 A_HandReady(); VDNB N 1 A_HandReady(); Wait;
		VDNB O 3 A_HandReady(); VDNB O 1 A_HandReady(); Wait;
		VDNB P 3 A_HandReady(); VDNB P 1 A_HandReady(); Wait;
		VDNB Q 3 A_HandReady(); VDNB Q 1 A_HandReady(); Wait;
		VDNB R 3 A_HandReady(); VDNB R 1 A_HandReady(); Wait;
		VDNB S 3 A_HandReady(); VDNB S 1 A_HandReady(); Wait;
		VDNB T 3 A_HandReady(); VDNB T 1 A_HandReady(); Wait;
		VDNB U 3 A_HandReady(); VDNB U 1 A_HandReady(); Wait;
		VDNB V 3 A_HandReady(); VDNB V 1 A_HandReady(); Wait;
		VDNB W 3 A_HandReady(); VDNB W 1 A_HandReady(); Wait;
		VDNB X 3 A_HandReady(); VDNB X 1 A_HandReady(); Wait;
		VDNB Y 3 A_HandReady(); VDNB Y 1 A_HandReady(); Wait;
		VDNB Z 3 A_HandReady(); VDNB Z 1 A_HandReady(); Wait;
		VDNC A 3 A_HandReady(); VDNC A 1 A_HandReady(); Wait;
		VDNC B 3 A_HandReady(); VDNC B 1 A_HandReady(); Wait;
		VDNC C 3 A_HandReady(); VDNC C 1 A_HandReady(); Wait;
		VDNC D 3 A_HandReady(); VDNC D 1 A_HandReady(); Wait;
		VDNC E 3 A_HandReady(); VDNC E 1 A_HandReady(); Wait;
		VDNC F 3 A_HandReady(); VDNC F 1 A_HandReady(); Wait;
		VDNC G 3 A_HandReady(); VDNC G 1 A_HandReady(); Wait;
		VDNC H 3 A_HandReady(); VDNC H 1 A_HandReady(); Wait;
		VDNC I 3 A_HandReady(); VDNC I 1 A_HandReady(); Wait;
		VDNC J 3 A_HandReady(); VDNC J 1 A_HandReady(); Wait;
		VDNC K 3 A_HandReady(); VDNC K 1 A_HandReady(); Wait;
		VDNC L 3 A_HandReady(); VDNC L 1 A_HandReady(); Wait;
		VDNC M 3 A_HandReady(); VDNC M 1 A_HandReady(); Wait;
		VDNC N 3 A_HandReady(); VDNC N 1 A_HandReady(); Wait;
		VDNC O 3 A_HandReady(); VDNC O 1 A_HandReady(); Wait;
		VDNC P 3 A_HandReady(); VDNC P 1 A_HandReady(); Wait;
		VDNC Q 3 A_HandReady(); VDNC Q 1 A_HandReady(); Wait;
		VDNC R 3 A_HandReady(); VDNC R 1 A_HandReady(); Wait;
		VDNC S 3 A_HandReady(); VDNC S 1 A_HandReady(); Wait;
		VDNC T 3 A_HandReady(); VDNC T 1 A_HandReady(); Wait;
		VDNA A 26 A_HandReady(); VDNA A 1 A_HandReady(); Wait;
		VDNA B 26 A_HandReady(); VDNA B 1 A_HandReady(); Wait;
		VDNA C 26 A_HandReady(); VDNA C 1 A_HandReady(); Wait;
		VDNA D 26 A_HandReady(); VDNA D 1 A_HandReady(); Wait;
		VDPA A 7 A_HandReady(); VDPA A 1 A_HandReady(); Wait;
		VDPA B 7 A_HandReady(); VDPA B 1 A_HandReady(); Wait;
		VDPA C 7 A_HandReady(); VDPA C 1 A_HandReady(); Wait;
		VDPA D 7 A_HandReady(); VDPA D 1 A_HandReady(); Wait;
		VDPA E 7 A_HandReady(); VDPA E 1 A_HandReady(); Wait;
		VDPA F 7 A_HandReady(); VDPA F 1 A_HandReady(); Wait;
		VDPA G 7 A_HandReady(); VDPA G 1 A_HandReady(); Wait;
		VDPA H 7 A_HandReady(); VDPA H 1 A_HandReady(); Wait;
		VDPA I 7 A_HandReady(); VDPA I 1 A_HandReady(); Wait;
		VDPA J 7 A_HandReady(); VDPA J 1 A_HandReady(); Wait;
		VDPA K 7 A_HandReady(); VDPA K 1 A_HandReady(); Wait;
		VDPA L 7 A_HandReady(); VDPA L 1 A_HandReady(); Wait;
		VDPA M 7 A_HandReady(); VDPA M 1 A_HandReady(); Wait;
		VDPA N 7 A_HandReady(); VDPA N 1 A_HandReady(); Wait;
		VDPA O 7 A_HandReady(); VDPA O 1 A_HandReady(); Wait;
		VDPA P 7 A_HandReady(); VDPA P 1 A_HandReady(); Wait;
		VDPA Q 7 A_HandReady(); VDPA Q 1 A_HandReady(); Wait;
		VDPA R 7 A_HandReady(); VDPA R 1 A_HandReady(); Wait;
		VDPA S 7 A_HandReady(); VDPA S 1 A_HandReady(); Wait;
		VDPA T 7 A_HandReady(); VDPA T 1 A_HandReady(); Wait;
		VDPA U 7 A_HandReady(); VDPA U 1 A_HandReady(); Wait;
		VDPA V 7 A_HandReady(); VDPA V 1 A_HandReady(); Wait;
		VDPA W 7 A_HandReady(); VDPA W 1 A_HandReady(); Wait;
		VDPA X 7 A_HandReady(); VDPA X 1 A_HandReady(); Wait;
		VDPA Y 7 A_HandReady(); VDPA Y 1 A_HandReady(); Wait;
		VDPA Z 7 A_HandReady(); VDPA Z 1 A_HandReady(); Wait;
		VDPB A 7 A_HandReady(); VDPB A 1 A_HandReady(); Wait;
		VDPB B 7 A_HandReady(); VDPB B 1 A_HandReady(); Wait;
		VDPB C 7 A_HandReady(); VDPB C 1 A_HandReady(); Wait;
		VDPB D 7 A_HandReady(); VDPB D 1 A_HandReady(); Wait;
		VDPB E 7 A_HandReady(); VDPB E 1 A_HandReady(); Wait;
		VDPB F 7 A_HandReady(); VDPB F 1 A_HandReady(); Wait;
		VDPB G 7 A_HandReady(); VDPB G 1 A_HandReady(); Wait;
		VDPB H 7 A_HandReady(); VDPB H 1 A_HandReady(); Wait;
		VDPB I 7 A_HandReady(); VDPB I 1 A_HandReady(); Wait;
		VDPB J 7 A_HandReady(); VDPB J 1 A_HandReady(); Wait;
		VDPB K 7 A_HandReady(); VDPB K 1 A_HandReady(); Wait;
		VDPB L 7 A_HandReady(); VDPB L 1 A_HandReady(); Wait;
		VDPB M 7 A_HandReady(); VDPB M 1 A_HandReady(); Wait;
		VDPB N 7 A_HandReady(); VDPB N 1 A_HandReady(); Wait;
		VDPB O 7 A_HandReady(); VDPB O 1 A_HandReady(); Wait;
		VDPB P 7 A_HandReady(); VDPB P 1 A_HandReady(); Wait;
		VDPB Q 7 A_HandReady(); VDPB Q 1 A_HandReady(); Wait;
		VDPB R 7 A_HandReady(); VDPB R 1 A_HandReady(); Wait;
		VDPB S 7 A_HandReady(); VDPB S 1 A_HandReady(); Wait;
		VDPB T 7 A_HandReady(); VDPB T 1 A_HandReady(); Wait;
		VDPB U 7 A_HandReady(); VDPB U 1 A_HandReady(); Wait;
		VDPB V 7 A_HandReady(); VDPB V 1 A_HandReady(); Wait;
		VDPB W 7 A_HandReady(); VDPB W 1 A_HandReady(); Wait;
		VDPB X 7 A_HandReady(); VDPB X 1 A_HandReady(); Wait;
		VDPB Y 7 A_HandReady(); VDPB Y 1 A_HandReady(); Wait;
		VDPB Z 7 A_HandReady(); VDPB Z 1 A_HandReady(); Wait;
		VDPC A 7 A_HandReady(); VDPC A 1 A_HandReady(); Wait;
		VDPC B 7 A_HandReady(); VDPC B 1 A_HandReady(); Wait;
		VDPC C 7 A_HandReady(); VDPC C 1 A_HandReady(); Wait;
		VDPC D 7 A_HandReady(); VDPC D 1 A_HandReady(); Wait;
		VDPC E 7 A_HandReady(); VDPC E 1 A_HandReady(); Wait;
		VDPC F 7 A_HandReady(); VDPC F 1 A_HandReady(); Wait;
		VDPC G 7 A_HandReady(); VDPC G 1 A_HandReady(); Wait;
		VDPC H 7 A_HandReady(); VDPC H 1 A_HandReady(); Wait;
		VDPC I 7 A_HandReady(); VDPC I 1 A_HandReady(); Wait;
		VDPC J 7 A_HandReady(); VDPC J 1 A_HandReady(); Wait;
		VDPC K 7 A_HandReady(); VDPC K 1 A_HandReady(); Wait;
		VDPC L 7 A_HandReady(); VDPC L 1 A_HandReady(); Wait;
		VDPC M 7 A_HandReady(); VDPC M 1 A_HandReady(); Wait;
		VDPC N 7 A_HandReady(); VDPC N 1 A_HandReady(); Wait;
		VDPC O 7 A_HandReady(); VDPC O 1 A_HandReady(); Wait;
		VDPC P 7 A_HandReady(); VDPC P 1 A_HandReady(); Wait;
		VDPC Q 7 A_HandReady(); VDPC Q 1 A_HandReady(); Wait;
		VDPC R 7 A_HandReady(); VDPC R 1 A_HandReady(); Wait;
		VDPC S 7 A_HandReady(); VDPC S 1 A_HandReady(); Wait;
		VDPC T 7 A_HandReady(); VDPC T 1 A_HandReady(); Wait;
		VDPA A 3 A_HandReady(); VDPA A 1 A_HandReady(); Wait;
		VDPA B 3 A_HandReady(); VDPA B 1 A_HandReady(); Wait;
		VDPA C 3 A_HandReady(); VDPA C 1 A_HandReady(); Wait;
		VDPA D 3 A_HandReady(); VDPA D 1 A_HandReady(); Wait;
		VDPA E 3 A_HandReady(); VDPA E 1 A_HandReady(); Wait;
		VDPA F 3 A_HandReady(); VDPA F 1 A_HandReady(); Wait;
		VDPA G 3 A_HandReady(); VDPA G 1 A_HandReady(); Wait;
		VDPA H 3 A_HandReady(); VDPA H 1 A_HandReady(); Wait;
		VDPA I 3 A_HandReady(); VDPA I 1 A_HandReady(); Wait;
		VDPA J 3 A_HandReady(); VDPA J 1 A_HandReady(); Wait;
		VDPA K 3 A_HandReady(); VDPA K 1 A_HandReady(); Wait;
		VDPA L 3 A_HandReady(); VDPA L 1 A_HandReady(); Wait;
		VDPA M 3 A_HandReady(); VDPA M 1 A_HandReady(); Wait;
		VDPA N 3 A_HandReady(); VDPA N 1 A_HandReady(); Wait;
		VDPA O 3 A_HandReady(); VDPA O 1 A_HandReady(); Wait;
		VDPA P 3 A_HandReady(); VDPA P 1 A_HandReady(); Wait;
		VDPA Q 3 A_HandReady(); VDPA Q 1 A_HandReady(); Wait;
		VDPA R 3 A_HandReady(); VDPA R 1 A_HandReady(); Wait;
		VDPA S 3 A_HandReady(); VDPA S 1 A_HandReady(); Wait;
		VDPA T 3 A_HandReady(); VDPA T 1 A_HandReady(); Wait;
		VDPA U 3 A_HandReady(); VDPA U 1 A_HandReady(); Wait;
		VDPA V 3 A_HandReady(); VDPA V 1 A_HandReady(); Wait;
		VDPA W 3 A_HandReady(); VDPA W 1 A_HandReady(); Wait;
		VDPA X 3 A_HandReady(); VDPA X 1 A_HandReady(); Wait;
		VDPA Y 3 A_HandReady(); VDPA Y 1 A_HandReady(); Wait;
		VDPA Z 3 A_HandReady(); VDPA Z 1 A_HandReady(); Wait;
		VDPB A 3 A_HandReady(); VDPB A 1 A_HandReady(); Wait;
		VDPB B 3 A_HandReady(); VDPB B 1 A_HandReady(); Wait;
		VDPB C 3 A_HandReady(); VDPB C 1 A_HandReady(); Wait;
		VDPB D 3 A_HandReady(); VDPB D 1 A_HandReady(); Wait;
		VDPB E 3 A_HandReady(); VDPB E 1 A_HandReady(); Wait;
		VDPB F 3 A_HandReady(); VDPB F 1 A_HandReady(); Wait;
		VDPB G 3 A_HandReady(); VDPB G 1 A_HandReady(); Wait;
		VDPB H 3 A_HandReady(); VDPB H 1 A_HandReady(); Wait;
		VDPB I 3 A_HandReady(); VDPB I 1 A_HandReady(); Wait;
		VDPB J 3 A_HandReady(); VDPB J 1 A_HandReady(); Wait;
		VDPB K 3 A_HandReady(); VDPB K 1 A_HandReady(); Wait;
		VDPB L 3 A_HandReady(); VDPB L 1 A_HandReady(); Wait;
		VDPB M 3 A_HandReady(); VDPB M 1 A_HandReady(); Wait;
		VDPB N 3 A_HandReady(); VDPB N 1 A_HandReady(); Wait;
		VDPB O 3 A_HandReady(); VDPB O 1 A_HandReady(); Wait;
		VDPB P 3 A_HandReady(); VDPB P 1 A_HandReady(); Wait;
		VDPB Q 3 A_HandReady(); VDPB Q 1 A_HandReady(); Wait;
		VDPB R 3 A_HandReady(); VDPB R 1 A_HandReady(); Wait;
		VDPB S 3 A_HandReady(); VDPB S 1 A_HandReady(); Wait;
		VDPB T 3 A_HandReady(); VDPB T 1 A_HandReady(); Wait;
		VDPB U 3 A_HandReady(); VDPB U 1 A_HandReady(); Wait;
		VDPB V 3 A_HandReady(); VDPB V 1 A_HandReady(); Wait;
		VDPB W 3 A_HandReady(); VDPB W 1 A_HandReady(); Wait;
		VDPB X 3 A_HandReady(); VDPB X 1 A_HandReady(); Wait;
		VDPB Y 3 A_HandReady(); VDPB Y 1 A_HandReady(); Wait;
		VDPB Z 3 A_HandReady(); VDPB Z 1 A_HandReady(); Wait;
		VDPC A 3 A_HandReady(); VDPC A 1 A_HandReady(); Wait;
		VDPC B 3 A_HandReady(); VDPC B 1 A_HandReady(); Wait;
		VDPC C 3 A_HandReady(); VDPC C 1 A_HandReady(); Wait;
		VDPC D 3 A_HandReady(); VDPC D 1 A_HandReady(); Wait;
		VDPC E 3 A_HandReady(); VDPC E 1 A_HandReady(); Wait;
		VDPC F 3 A_HandReady(); VDPC F 1 A_HandReady(); Wait;
		VDPC G 3 A_HandReady(); VDPC G 1 A_HandReady(); Wait;
		VDPC H 3 A_HandReady(); VDPC H 1 A_HandReady(); Wait;
		VDPC I 3 A_HandReady(); VDPC I 1 A_HandReady(); Wait;
		VDPC J 3 A_HandReady(); VDPC J 1 A_HandReady(); Wait;
		VDPC K 3 A_HandReady(); VDPC K 1 A_HandReady(); Wait;
		VDPC L 3 A_HandReady(); VDPC L 1 A_HandReady(); Wait;
		VDPC M 3 A_HandReady(); VDPC M 1 A_HandReady(); Wait;
		VDPC N 3 A_HandReady(); VDPC N 1 A_HandReady(); Wait;
		VDPC O 3 A_HandReady(); VDPC O 1 A_HandReady(); Wait;
		VDPC P 3 A_HandReady(); VDPC P 1 A_HandReady(); Wait;
		VDPC Q 3 A_HandReady(); VDPC Q 1 A_HandReady(); Wait;
		VDPC R 3 A_HandReady(); VDPC R 1 A_HandReady(); Wait;
		VDPC S 3 A_HandReady(); VDPC S 1 A_HandReady(); Wait;
		VDPC T 3 A_HandReady(); VDPC T 1 A_HandReady(); Wait;
		VDPA A 26 A_HandReady(); VDPA A 1 A_HandReady(); Wait;
		VDPA B 26 A_HandReady(); VDPA B 1 A_HandReady(); Wait;
		VDPA C 26 A_HandReady(); VDPA C 1 A_HandReady(); Wait;
		VDPA D 26 A_HandReady(); VDPA D 1 A_HandReady(); Wait;
		VDQA A 7 A_HandReady(); VDQA A 1 A_HandReady(); Wait;
		VDQA B 7 A_HandReady(); VDQA B 1 A_HandReady(); Wait;
		VDQA C 7 A_HandReady(); VDQA C 1 A_HandReady(); Wait;
		VDQA D 7 A_HandReady(); VDQA D 1 A_HandReady(); Wait;
		VDQA E 7 A_HandReady(); VDQA E 1 A_HandReady(); Wait;
		VDQA F 7 A_HandReady(); VDQA F 1 A_HandReady(); Wait;
		VDQA G 7 A_HandReady(); VDQA G 1 A_HandReady(); Wait;
		VDQA H 7 A_HandReady(); VDQA H 1 A_HandReady(); Wait;
		VDQA I 7 A_HandReady(); VDQA I 1 A_HandReady(); Wait;
		VDQA J 7 A_HandReady(); VDQA J 1 A_HandReady(); Wait;
		VDQA K 7 A_HandReady(); VDQA K 1 A_HandReady(); Wait;
		VDQA L 7 A_HandReady(); VDQA L 1 A_HandReady(); Wait;
		VDQA M 7 A_HandReady(); VDQA M 1 A_HandReady(); Wait;
		VDQA N 7 A_HandReady(); VDQA N 1 A_HandReady(); Wait;
		VDQA O 7 A_HandReady(); VDQA O 1 A_HandReady(); Wait;
		VDQA P 7 A_HandReady(); VDQA P 1 A_HandReady(); Wait;
		VDQA Q 7 A_HandReady(); VDQA Q 1 A_HandReady(); Wait;
		VDQA R 7 A_HandReady(); VDQA R 1 A_HandReady(); Wait;
		VDQA S 7 A_HandReady(); VDQA S 1 A_HandReady(); Wait;
		VDQA T 7 A_HandReady(); VDQA T 1 A_HandReady(); Wait;
		VDQA U 7 A_HandReady(); VDQA U 1 A_HandReady(); Wait;
		VDQA V 7 A_HandReady(); VDQA V 1 A_HandReady(); Wait;
		VDQA W 7 A_HandReady(); VDQA W 1 A_HandReady(); Wait;
		VDQA X 7 A_HandReady(); VDQA X 1 A_HandReady(); Wait;
		VDQA Y 7 A_HandReady(); VDQA Y 1 A_HandReady(); Wait;
		VDQA Z 7 A_HandReady(); VDQA Z 1 A_HandReady(); Wait;
		VDQB A 7 A_HandReady(); VDQB A 1 A_HandReady(); Wait;
		VDQB B 7 A_HandReady(); VDQB B 1 A_HandReady(); Wait;
		VDQB C 7 A_HandReady(); VDQB C 1 A_HandReady(); Wait;
		VDQB D 7 A_HandReady(); VDQB D 1 A_HandReady(); Wait;
		VDQB E 7 A_HandReady(); VDQB E 1 A_HandReady(); Wait;
		VDQB F 7 A_HandReady(); VDQB F 1 A_HandReady(); Wait;
		VDQB G 7 A_HandReady(); VDQB G 1 A_HandReady(); Wait;
		VDQB H 7 A_HandReady(); VDQB H 1 A_HandReady(); Wait;
		VDQB I 7 A_HandReady(); VDQB I 1 A_HandReady(); Wait;
		VDQB J 7 A_HandReady(); VDQB J 1 A_HandReady(); Wait;
		VDQB K 7 A_HandReady(); VDQB K 1 A_HandReady(); Wait;
		VDQB L 7 A_HandReady(); VDQB L 1 A_HandReady(); Wait;
		VDQB M 7 A_HandReady(); VDQB M 1 A_HandReady(); Wait;
		VDQB N 7 A_HandReady(); VDQB N 1 A_HandReady(); Wait;
		VDQB O 7 A_HandReady(); VDQB O 1 A_HandReady(); Wait;
		VDQB P 7 A_HandReady(); VDQB P 1 A_HandReady(); Wait;
		VDQB Q 7 A_HandReady(); VDQB Q 1 A_HandReady(); Wait;
		VDQB R 7 A_HandReady(); VDQB R 1 A_HandReady(); Wait;
		VDQB S 7 A_HandReady(); VDQB S 1 A_HandReady(); Wait;
		VDQB T 7 A_HandReady(); VDQB T 1 A_HandReady(); Wait;
		VDQB U 7 A_HandReady(); VDQB U 1 A_HandReady(); Wait;
		VDQB V 7 A_HandReady(); VDQB V 1 A_HandReady(); Wait;
		VDQB W 7 A_HandReady(); VDQB W 1 A_HandReady(); Wait;
		VDQB X 7 A_HandReady(); VDQB X 1 A_HandReady(); Wait;
		VDQB Y 7 A_HandReady(); VDQB Y 1 A_HandReady(); Wait;
		VDQB Z 7 A_HandReady(); VDQB Z 1 A_HandReady(); Wait;
		VDQC A 7 A_HandReady(); VDQC A 1 A_HandReady(); Wait;
		VDQC B 7 A_HandReady(); VDQC B 1 A_HandReady(); Wait;
		VDQC C 7 A_HandReady(); VDQC C 1 A_HandReady(); Wait;
		VDQC D 7 A_HandReady(); VDQC D 1 A_HandReady(); Wait;
		VDQC E 7 A_HandReady(); VDQC E 1 A_HandReady(); Wait;
		VDQC F 7 A_HandReady(); VDQC F 1 A_HandReady(); Wait;
		VDQC G 7 A_HandReady(); VDQC G 1 A_HandReady(); Wait;
		VDQC H 7 A_HandReady(); VDQC H 1 A_HandReady(); Wait;
		VDQC I 7 A_HandReady(); VDQC I 1 A_HandReady(); Wait;
		VDQC J 7 A_HandReady(); VDQC J 1 A_HandReady(); Wait;
		VDQC K 7 A_HandReady(); VDQC K 1 A_HandReady(); Wait;
		VDQC L 7 A_HandReady(); VDQC L 1 A_HandReady(); Wait;
		VDQC M 7 A_HandReady(); VDQC M 1 A_HandReady(); Wait;
		VDQC N 7 A_HandReady(); VDQC N 1 A_HandReady(); Wait;
		VDQC O 7 A_HandReady(); VDQC O 1 A_HandReady(); Wait;
		VDQC P 7 A_HandReady(); VDQC P 1 A_HandReady(); Wait;
		VDQC Q 7 A_HandReady(); VDQC Q 1 A_HandReady(); Wait;
		VDQC R 7 A_HandReady(); VDQC R 1 A_HandReady(); Wait;
		VDQC S 7 A_HandReady(); VDQC S 1 A_HandReady(); Wait;
		VDQC T 7 A_HandReady(); VDQC T 1 A_HandReady(); Wait;
		VDQA A 3 A_HandReady(); VDQA A 1 A_HandReady(); Wait;
		VDQA B 3 A_HandReady(); VDQA B 1 A_HandReady(); Wait;
		VDQA C 3 A_HandReady(); VDQA C 1 A_HandReady(); Wait;
		VDQA D 3 A_HandReady(); VDQA D 1 A_HandReady(); Wait;
		VDQA E 3 A_HandReady(); VDQA E 1 A_HandReady(); Wait;
		VDQA F 3 A_HandReady(); VDQA F 1 A_HandReady(); Wait;
		VDQA G 3 A_HandReady(); VDQA G 1 A_HandReady(); Wait;
		VDQA H 3 A_HandReady(); VDQA H 1 A_HandReady(); Wait;
		VDQA I 3 A_HandReady(); VDQA I 1 A_HandReady(); Wait;
		VDQA J 3 A_HandReady(); VDQA J 1 A_HandReady(); Wait;
		VDQA K 3 A_HandReady(); VDQA K 1 A_HandReady(); Wait;
		VDQA L 3 A_HandReady(); VDQA L 1 A_HandReady(); Wait;
		VDQA M 3 A_HandReady(); VDQA M 1 A_HandReady(); Wait;
		VDQA N 3 A_HandReady(); VDQA N 1 A_HandReady(); Wait;
		VDQA O 3 A_HandReady(); VDQA O 1 A_HandReady(); Wait;
		VDQA P 3 A_HandReady(); VDQA P 1 A_HandReady(); Wait;
		VDQA Q 3 A_HandReady(); VDQA Q 1 A_HandReady(); Wait;
		VDQA R 3 A_HandReady(); VDQA R 1 A_HandReady(); Wait;
		VDQA S 3 A_HandReady(); VDQA S 1 A_HandReady(); Wait;
		VDQA T 3 A_HandReady(); VDQA T 1 A_HandReady(); Wait;
		VDQA U 3 A_HandReady(); VDQA U 1 A_HandReady(); Wait;
		VDQA V 3 A_HandReady(); VDQA V 1 A_HandReady(); Wait;
		VDQA W 3 A_HandReady(); VDQA W 1 A_HandReady(); Wait;
		VDQA X 3 A_HandReady(); VDQA X 1 A_HandReady(); Wait;
		VDQA Y 3 A_HandReady(); VDQA Y 1 A_HandReady(); Wait;
		VDQA Z 3 A_HandReady(); VDQA Z 1 A_HandReady(); Wait;
		VDQB A 3 A_HandReady(); VDQB A 1 A_HandReady(); Wait;
		VDQB B 3 A_HandReady(); VDQB B 1 A_HandReady(); Wait;
		VDQB C 3 A_HandReady(); VDQB C 1 A_HandReady(); Wait;
		VDQB D 3 A_HandReady(); VDQB D 1 A_HandReady(); Wait;
		VDQB E 3 A_HandReady(); VDQB E 1 A_HandReady(); Wait;
		VDQB F 3 A_HandReady(); VDQB F 1 A_HandReady(); Wait;
		VDQB G 3 A_HandReady(); VDQB G 1 A_HandReady(); Wait;
		VDQB H 3 A_HandReady(); VDQB H 1 A_HandReady(); Wait;
		VDQB I 3 A_HandReady(); VDQB I 1 A_HandReady(); Wait;
		VDQB J 3 A_HandReady(); VDQB J 1 A_HandReady(); Wait;
		VDQB K 3 A_HandReady(); VDQB K 1 A_HandReady(); Wait;
		VDQB L 3 A_HandReady(); VDQB L 1 A_HandReady(); Wait;
		VDQB M 3 A_HandReady(); VDQB M 1 A_HandReady(); Wait;
		VDQB N 3 A_HandReady(); VDQB N 1 A_HandReady(); Wait;
		VDQB O 3 A_HandReady(); VDQB O 1 A_HandReady(); Wait;
		VDQB P 3 A_HandReady(); VDQB P 1 A_HandReady(); Wait;
		VDQB Q 3 A_HandReady(); VDQB Q 1 A_HandReady(); Wait;
		VDQB R 3 A_HandReady(); VDQB R 1 A_HandReady(); Wait;
		VDQB S 3 A_HandReady(); VDQB S 1 A_HandReady(); Wait;
		VDQB T 3 A_HandReady(); VDQB T 1 A_HandReady(); Wait;
		VDQB U 3 A_HandReady(); VDQB U 1 A_HandReady(); Wait;
		VDQB V 3 A_HandReady(); VDQB V 1 A_HandReady(); Wait;
		VDQB W 3 A_HandReady(); VDQB W 1 A_HandReady(); Wait;
		VDQB X 3 A_HandReady(); VDQB X 1 A_HandReady(); Wait;
		VDQB Y 3 A_HandReady(); VDQB Y 1 A_HandReady(); Wait;
		VDQB Z 3 A_HandReady(); VDQB Z 1 A_HandReady(); Wait;
		VDQC A 3 A_HandReady(); VDQC A 1 A_HandReady(); Wait;
		VDQC B 3 A_HandReady(); VDQC B 1 A_HandReady(); Wait;
		VDQC C 3 A_HandReady(); VDQC C 1 A_HandReady(); Wait;
		VDQC D 3 A_HandReady(); VDQC D 1 A_HandReady(); Wait;
		VDQC E 3 A_HandReady(); VDQC E 1 A_HandReady(); Wait;
		VDQC F 3 A_HandReady(); VDQC F 1 A_HandReady(); Wait;
		VDQC G 3 A_HandReady(); VDQC G 1 A_HandReady(); Wait;
		VDQC H 3 A_HandReady(); VDQC H 1 A_HandReady(); Wait;
		VDQC I 3 A_HandReady(); VDQC I 1 A_HandReady(); Wait;
		VDQC J 3 A_HandReady(); VDQC J 1 A_HandReady(); Wait;
		VDQC K 3 A_HandReady(); VDQC K 1 A_HandReady(); Wait;
		VDQC L 3 A_HandReady(); VDQC L 1 A_HandReady(); Wait;
		VDQC M 3 A_HandReady(); VDQC M 1 A_HandReady(); Wait;
		VDQC N 3 A_HandReady(); VDQC N 1 A_HandReady(); Wait;
		VDQC O 3 A_HandReady(); VDQC O 1 A_HandReady(); Wait;
		VDQC P 3 A_HandReady(); VDQC P 1 A_HandReady(); Wait;
		VDQC Q 3 A_HandReady(); VDQC Q 1 A_HandReady(); Wait;
		VDQC R 3 A_HandReady(); VDQC R 1 A_HandReady(); Wait;
		VDQC S 3 A_HandReady(); VDQC S 1 A_HandReady(); Wait;
		VDQC T 3 A_HandReady(); VDQC T 1 A_HandReady(); Wait;
		VDQA A 26 A_HandReady(); VDQA A 1 A_HandReady(); Wait;
		VDQA B 26 A_HandReady(); VDQA B 1 A_HandReady(); Wait;
		VDQA C 26 A_HandReady(); VDQA C 1 A_HandReady(); Wait;
		VDQA D 26 A_HandReady(); VDQA D 1 A_HandReady(); Wait;
		VDRA A 7 A_HandReady(); VDRA A 1 A_HandReady(); Wait;
		VDRA B 7 A_HandReady(); VDRA B 1 A_HandReady(); Wait;
		VDRA C 7 A_HandReady(); VDRA C 1 A_HandReady(); Wait;
		VDRA D 7 A_HandReady(); VDRA D 1 A_HandReady(); Wait;
		VDRA E 7 A_HandReady(); VDRA E 1 A_HandReady(); Wait;
		VDRA F 7 A_HandReady(); VDRA F 1 A_HandReady(); Wait;
		VDRA G 7 A_HandReady(); VDRA G 1 A_HandReady(); Wait;
		VDRA H 7 A_HandReady(); VDRA H 1 A_HandReady(); Wait;
		VDRA I 7 A_HandReady(); VDRA I 1 A_HandReady(); Wait;
		VDRA J 7 A_HandReady(); VDRA J 1 A_HandReady(); Wait;
		VDRA K 7 A_HandReady(); VDRA K 1 A_HandReady(); Wait;
		VDRA L 7 A_HandReady(); VDRA L 1 A_HandReady(); Wait;
		VDRA M 7 A_HandReady(); VDRA M 1 A_HandReady(); Wait;
		VDRA N 7 A_HandReady(); VDRA N 1 A_HandReady(); Wait;
		VDRA O 7 A_HandReady(); VDRA O 1 A_HandReady(); Wait;
		VDRA P 7 A_HandReady(); VDRA P 1 A_HandReady(); Wait;
		VDRA Q 7 A_HandReady(); VDRA Q 1 A_HandReady(); Wait;
		VDRA R 7 A_HandReady(); VDRA R 1 A_HandReady(); Wait;
		VDRA S 7 A_HandReady(); VDRA S 1 A_HandReady(); Wait;
		VDRA T 7 A_HandReady(); VDRA T 1 A_HandReady(); Wait;
		VDRA U 7 A_HandReady(); VDRA U 1 A_HandReady(); Wait;
		VDRA V 7 A_HandReady(); VDRA V 1 A_HandReady(); Wait;
		VDRA W 7 A_HandReady(); VDRA W 1 A_HandReady(); Wait;
		VDRA X 7 A_HandReady(); VDRA X 1 A_HandReady(); Wait;
		VDRA Y 7 A_HandReady(); VDRA Y 1 A_HandReady(); Wait;
		VDRA Z 7 A_HandReady(); VDRA Z 1 A_HandReady(); Wait;
		VDRB A 7 A_HandReady(); VDRB A 1 A_HandReady(); Wait;
		VDRB B 7 A_HandReady(); VDRB B 1 A_HandReady(); Wait;
		VDRB C 7 A_HandReady(); VDRB C 1 A_HandReady(); Wait;
		VDRB D 7 A_HandReady(); VDRB D 1 A_HandReady(); Wait;
		VDRB E 7 A_HandReady(); VDRB E 1 A_HandReady(); Wait;
		VDRB F 7 A_HandReady(); VDRB F 1 A_HandReady(); Wait;
		VDRB G 7 A_HandReady(); VDRB G 1 A_HandReady(); Wait;
		VDRB H 7 A_HandReady(); VDRB H 1 A_HandReady(); Wait;
		VDRB I 7 A_HandReady(); VDRB I 1 A_HandReady(); Wait;
		VDRB J 7 A_HandReady(); VDRB J 1 A_HandReady(); Wait;
		VDRB K 7 A_HandReady(); VDRB K 1 A_HandReady(); Wait;
		VDRB L 7 A_HandReady(); VDRB L 1 A_HandReady(); Wait;
		VDRB M 7 A_HandReady(); VDRB M 1 A_HandReady(); Wait;
		VDRB N 7 A_HandReady(); VDRB N 1 A_HandReady(); Wait;
		VDRB O 7 A_HandReady(); VDRB O 1 A_HandReady(); Wait;
		VDRB P 7 A_HandReady(); VDRB P 1 A_HandReady(); Wait;
		VDRB Q 7 A_HandReady(); VDRB Q 1 A_HandReady(); Wait;
		VDRB R 7 A_HandReady(); VDRB R 1 A_HandReady(); Wait;
		VDRB S 7 A_HandReady(); VDRB S 1 A_HandReady(); Wait;
		VDRB T 7 A_HandReady(); VDRB T 1 A_HandReady(); Wait;
		VDRB U 7 A_HandReady(); VDRB U 1 A_HandReady(); Wait;
		VDRB V 7 A_HandReady(); VDRB V 1 A_HandReady(); Wait;
		VDRB W 7 A_HandReady(); VDRB W 1 A_HandReady(); Wait;
		VDRB X 7 A_HandReady(); VDRB X 1 A_HandReady(); Wait;
		VDRB Y 7 A_HandReady(); VDRB Y 1 A_HandReady(); Wait;
		VDRB Z 7 A_HandReady(); VDRB Z 1 A_HandReady(); Wait;
		VDRC A 7 A_HandReady(); VDRC A 1 A_HandReady(); Wait;
		VDRC B 7 A_HandReady(); VDRC B 1 A_HandReady(); Wait;
		VDRC C 7 A_HandReady(); VDRC C 1 A_HandReady(); Wait;
		VDRC D 7 A_HandReady(); VDRC D 1 A_HandReady(); Wait;
		VDRC E 7 A_HandReady(); VDRC E 1 A_HandReady(); Wait;
		VDRC F 7 A_HandReady(); VDRC F 1 A_HandReady(); Wait;
		VDRC G 7 A_HandReady(); VDRC G 1 A_HandReady(); Wait;
		VDRC H 7 A_HandReady(); VDRC H 1 A_HandReady(); Wait;
		VDRC I 7 A_HandReady(); VDRC I 1 A_HandReady(); Wait;
		VDRC J 7 A_HandReady(); VDRC J 1 A_HandReady(); Wait;
		VDRC K 7 A_HandReady(); VDRC K 1 A_HandReady(); Wait;
		VDRC L 7 A_HandReady(); VDRC L 1 A_HandReady(); Wait;
		VDRC M 7 A_HandReady(); VDRC M 1 A_HandReady(); Wait;
		VDRC N 7 A_HandReady(); VDRC N 1 A_HandReady(); Wait;
		VDRC O 7 A_HandReady(); VDRC O 1 A_HandReady(); Wait;
		VDRC P 7 A_HandReady(); VDRC P 1 A_HandReady(); Wait;
		VDRC Q 7 A_HandReady(); VDRC Q 1 A_HandReady(); Wait;
		VDRC R 7 A_HandReady(); VDRC R 1 A_HandReady(); Wait;
		VDRC S 7 A_HandReady(); VDRC S 1 A_HandReady(); Wait;
		VDRC T 7 A_HandReady(); VDRC T 1 A_HandReady(); Wait;
		VDRA A 3 A_HandReady(); VDRA A 1 A_HandReady(); Wait;
		VDRA B 3 A_HandReady(); VDRA B 1 A_HandReady(); Wait;
		VDRA C 3 A_HandReady(); VDRA C 1 A_HandReady(); Wait;
		VDRA D 3 A_HandReady(); VDRA D 1 A_HandReady(); Wait;
		VDRA E 3 A_HandReady(); VDRA E 1 A_HandReady(); Wait;
		VDRA F 3 A_HandReady(); VDRA F 1 A_HandReady(); Wait;
		VDRA G 3 A_HandReady(); VDRA G 1 A_HandReady(); Wait;
		VDRA H 3 A_HandReady(); VDRA H 1 A_HandReady(); Wait;
		VDRA I 3 A_HandReady(); VDRA I 1 A_HandReady(); Wait;
		VDRA J 3 A_HandReady(); VDRA J 1 A_HandReady(); Wait;
		VDRA K 3 A_HandReady(); VDRA K 1 A_HandReady(); Wait;
		VDRA L 3 A_HandReady(); VDRA L 1 A_HandReady(); Wait;
		VDRA M 3 A_HandReady(); VDRA M 1 A_HandReady(); Wait;
		VDRA N 3 A_HandReady(); VDRA N 1 A_HandReady(); Wait;
		VDRA O 3 A_HandReady(); VDRA O 1 A_HandReady(); Wait;
		VDRA P 3 A_HandReady(); VDRA P 1 A_HandReady(); Wait;
		VDRA Q 3 A_HandReady(); VDRA Q 1 A_HandReady(); Wait;
		VDRA R 3 A_HandReady(); VDRA R 1 A_HandReady(); Wait;
		VDRA S 3 A_HandReady(); VDRA S 1 A_HandReady(); Wait;
		VDRA T 3 A_HandReady(); VDRA T 1 A_HandReady(); Wait;
		VDRA U 3 A_HandReady(); VDRA U 1 A_HandReady(); Wait;
		VDRA V 3 A_HandReady(); VDRA V 1 A_HandReady(); Wait;
		VDRA W 3 A_HandReady(); VDRA W 1 A_HandReady(); Wait;
		VDRA X 3 A_HandReady(); VDRA X 1 A_HandReady(); Wait;
		VDRA Y 3 A_HandReady(); VDRA Y 1 A_HandReady(); Wait;
		VDRA Z 3 A_HandReady(); VDRA Z 1 A_HandReady(); Wait;
		VDRB A 3 A_HandReady(); VDRB A 1 A_HandReady(); Wait;
		VDRB B 3 A_HandReady(); VDRB B 1 A_HandReady(); Wait;
		VDRB C 3 A_HandReady(); VDRB C 1 A_HandReady(); Wait;
		VDRB D 3 A_HandReady(); VDRB D 1 A_HandReady(); Wait;
		VDRB E 3 A_HandReady(); VDRB E 1 A_HandReady(); Wait;
		VDRB F 3 A_HandReady(); VDRB F 1 A_HandReady(); Wait;
		VDRB G 3 A_HandReady(); VDRB G 1 A_HandReady(); Wait;
		VDRB H 3 A_HandReady(); VDRB H 1 A_HandReady(); Wait;
		VDRB I 3 A_HandReady(); VDRB I 1 A_HandReady(); Wait;
		VDRB J 3 A_HandReady(); VDRB J 1 A_HandReady(); Wait;
		VDRB K 3 A_HandReady(); VDRB K 1 A_HandReady(); Wait;
		VDRB L 3 A_HandReady(); VDRB L 1 A_HandReady(); Wait;
		VDRB M 3 A_HandReady(); VDRB M 1 A_HandReady(); Wait;
		VDRB N 3 A_HandReady(); VDRB N 1 A_HandReady(); Wait;
		VDRB O 3 A_HandReady(); VDRB O 1 A_HandReady(); Wait;
		VDRB P 3 A_HandReady(); VDRB P 1 A_HandReady(); Wait;
		VDRB Q 3 A_HandReady(); VDRB Q 1 A_HandReady(); Wait;
		VDRB R 3 A_HandReady(); VDRB R 1 A_HandReady(); Wait;
		VDRB S 3 A_HandReady(); VDRB S 1 A_HandReady(); Wait;
		VDRB T 3 A_HandReady(); VDRB T 1 A_HandReady(); Wait;
		VDRB U 3 A_HandReady(); VDRB U 1 A_HandReady(); Wait;
		VDRB V 3 A_HandReady(); VDRB V 1 A_HandReady(); Wait;
		VDRB W 3 A_HandReady(); VDRB W 1 A_HandReady(); Wait;
		VDRB X 3 A_HandReady(); VDRB X 1 A_HandReady(); Wait;
		VDRB Y 3 A_HandReady(); VDRB Y 1 A_HandReady(); Wait;
		VDRB Z 3 A_HandReady(); VDRB Z 1 A_HandReady(); Wait;
		VDRC A 3 A_HandReady(); VDRC A 1 A_HandReady(); Wait;
		VDRC B 3 A_HandReady(); VDRC B 1 A_HandReady(); Wait;
		VDRC C 3 A_HandReady(); VDRC C 1 A_HandReady(); Wait;
		VDRC D 3 A_HandReady(); VDRC D 1 A_HandReady(); Wait;
		VDRC E 3 A_HandReady(); VDRC E 1 A_HandReady(); Wait;
		VDRC F 3 A_HandReady(); VDRC F 1 A_HandReady(); Wait;
		VDRC G 3 A_HandReady(); VDRC G 1 A_HandReady(); Wait;
		VDRC H 3 A_HandReady(); VDRC H 1 A_HandReady(); Wait;
		VDRC I 3 A_HandReady(); VDRC I 1 A_HandReady(); Wait;
		VDRC J 3 A_HandReady(); VDRC J 1 A_HandReady(); Wait;
		VDRC K 3 A_HandReady(); VDRC K 1 A_HandReady(); Wait;
		VDRC L 3 A_HandReady(); VDRC L 1 A_HandReady(); Wait;
		VDRC M 3 A_HandReady(); VDRC M 1 A_HandReady(); Wait;
		VDRC N 3 A_HandReady(); VDRC N 1 A_HandReady(); Wait;
		VDRC O 3 A_HandReady(); VDRC O 1 A_HandReady(); Wait;
		VDRC P 3 A_HandReady(); VDRC P 1 A_HandReady(); Wait;
		VDRC Q 3 A_HandReady(); VDRC Q 1 A_HandReady(); Wait;
		VDRC R 3 A_HandReady(); VDRC R 1 A_HandReady(); Wait;
		VDRC S 3 A_HandReady(); VDRC S 1 A_HandReady(); Wait;
		VDRC T 3 A_HandReady(); VDRC T 1 A_HandReady(); Wait;
		VDRA A 26 A_HandReady(); VDRA A 1 A_HandReady(); Wait;
		VDRA B 26 A_HandReady(); VDRA B 1 A_HandReady(); Wait;
		VDRA C 26 A_HandReady(); VDRA C 1 A_HandReady(); Wait;
		VDRA D 26 A_HandReady(); VDRA D 1 A_HandReady(); Wait;
		VDTA A 7 A_HandReady(); VDTA A 1 A_HandReady(); Wait;
		VDTA B 7 A_HandReady(); VDTA B 1 A_HandReady(); Wait;
		VDTA C 7 A_HandReady(); VDTA C 1 A_HandReady(); Wait;
		VDTA D 7 A_HandReady(); VDTA D 1 A_HandReady(); Wait;
		VDTA E 7 A_HandReady(); VDTA E 1 A_HandReady(); Wait;
		VDTA F 7 A_HandReady(); VDTA F 1 A_HandReady(); Wait;
		VDTA G 7 A_HandReady(); VDTA G 1 A_HandReady(); Wait;
		VDTA H 7 A_HandReady(); VDTA H 1 A_HandReady(); Wait;
		VDTA I 7 A_HandReady(); VDTA I 1 A_HandReady(); Wait;
		VDTA J 7 A_HandReady(); VDTA J 1 A_HandReady(); Wait;
		VDTA K 7 A_HandReady(); VDTA K 1 A_HandReady(); Wait;
		VDTA L 7 A_HandReady(); VDTA L 1 A_HandReady(); Wait;
		VDTA M 7 A_HandReady(); VDTA M 1 A_HandReady(); Wait;
		VDTA N 7 A_HandReady(); VDTA N 1 A_HandReady(); Wait;
		VDTA O 7 A_HandReady(); VDTA O 1 A_HandReady(); Wait;
		VDTA P 7 A_HandReady(); VDTA P 1 A_HandReady(); Wait;
		VDTA Q 7 A_HandReady(); VDTA Q 1 A_HandReady(); Wait;
		VDTA R 7 A_HandReady(); VDTA R 1 A_HandReady(); Wait;
		VDTA S 7 A_HandReady(); VDTA S 1 A_HandReady(); Wait;
		VDTA T 7 A_HandReady(); VDTA T 1 A_HandReady(); Wait;
		VDTA U 7 A_HandReady(); VDTA U 1 A_HandReady(); Wait;
		VDTA V 7 A_HandReady(); VDTA V 1 A_HandReady(); Wait;
		VDTA W 7 A_HandReady(); VDTA W 1 A_HandReady(); Wait;
		VDTA X 7 A_HandReady(); VDTA X 1 A_HandReady(); Wait;
		VDTA Y 7 A_HandReady(); VDTA Y 1 A_HandReady(); Wait;
		VDTA Z 7 A_HandReady(); VDTA Z 1 A_HandReady(); Wait;
		VDTB A 7 A_HandReady(); VDTB A 1 A_HandReady(); Wait;
		VDTB B 7 A_HandReady(); VDTB B 1 A_HandReady(); Wait;
		VDTB C 7 A_HandReady(); VDTB C 1 A_HandReady(); Wait;
		VDTB D 7 A_HandReady(); VDTB D 1 A_HandReady(); Wait;
		VDTB E 7 A_HandReady(); VDTB E 1 A_HandReady(); Wait;
		VDTB F 7 A_HandReady(); VDTB F 1 A_HandReady(); Wait;
		VDTB G 7 A_HandReady(); VDTB G 1 A_HandReady(); Wait;
		VDTB H 7 A_HandReady(); VDTB H 1 A_HandReady(); Wait;
		VDTB I 7 A_HandReady(); VDTB I 1 A_HandReady(); Wait;
		VDTB J 7 A_HandReady(); VDTB J 1 A_HandReady(); Wait;
		VDTB K 7 A_HandReady(); VDTB K 1 A_HandReady(); Wait;
		VDTB L 7 A_HandReady(); VDTB L 1 A_HandReady(); Wait;
		VDTB M 7 A_HandReady(); VDTB M 1 A_HandReady(); Wait;
		VDTB N 7 A_HandReady(); VDTB N 1 A_HandReady(); Wait;
		VDTB O 7 A_HandReady(); VDTB O 1 A_HandReady(); Wait;
		VDTB P 7 A_HandReady(); VDTB P 1 A_HandReady(); Wait;
		VDTB Q 7 A_HandReady(); VDTB Q 1 A_HandReady(); Wait;
		VDTB R 7 A_HandReady(); VDTB R 1 A_HandReady(); Wait;
		VDTB S 7 A_HandReady(); VDTB S 1 A_HandReady(); Wait;
		VDTB T 7 A_HandReady(); VDTB T 1 A_HandReady(); Wait;
		VDTB U 7 A_HandReady(); VDTB U 1 A_HandReady(); Wait;
		VDTB V 7 A_HandReady(); VDTB V 1 A_HandReady(); Wait;
		VDTB W 7 A_HandReady(); VDTB W 1 A_HandReady(); Wait;
		VDTB X 7 A_HandReady(); VDTB X 1 A_HandReady(); Wait;
		VDTB Y 7 A_HandReady(); VDTB Y 1 A_HandReady(); Wait;
		VDTB Z 7 A_HandReady(); VDTB Z 1 A_HandReady(); Wait;
		VDTC A 7 A_HandReady(); VDTC A 1 A_HandReady(); Wait;
		VDTC B 7 A_HandReady(); VDTC B 1 A_HandReady(); Wait;
		VDTC C 7 A_HandReady(); VDTC C 1 A_HandReady(); Wait;
		VDTC D 7 A_HandReady(); VDTC D 1 A_HandReady(); Wait;
		VDTC E 7 A_HandReady(); VDTC E 1 A_HandReady(); Wait;
		VDTC F 7 A_HandReady(); VDTC F 1 A_HandReady(); Wait;
		VDTC G 7 A_HandReady(); VDTC G 1 A_HandReady(); Wait;
		VDTC H 7 A_HandReady(); VDTC H 1 A_HandReady(); Wait;
		VDTC I 7 A_HandReady(); VDTC I 1 A_HandReady(); Wait;
		VDTC J 7 A_HandReady(); VDTC J 1 A_HandReady(); Wait;
		VDTC K 7 A_HandReady(); VDTC K 1 A_HandReady(); Wait;
		VDTC L 7 A_HandReady(); VDTC L 1 A_HandReady(); Wait;
		VDTC M 7 A_HandReady(); VDTC M 1 A_HandReady(); Wait;
		VDTC N 7 A_HandReady(); VDTC N 1 A_HandReady(); Wait;
		VDTC O 7 A_HandReady(); VDTC O 1 A_HandReady(); Wait;
		VDTC P 7 A_HandReady(); VDTC P 1 A_HandReady(); Wait;
		VDTC Q 7 A_HandReady(); VDTC Q 1 A_HandReady(); Wait;
		VDTC R 7 A_HandReady(); VDTC R 1 A_HandReady(); Wait;
		VDTC S 7 A_HandReady(); VDTC S 1 A_HandReady(); Wait;
		VDTC T 7 A_HandReady(); VDTC T 1 A_HandReady(); Wait;
		VDTA A 3 A_HandReady(); VDTA A 1 A_HandReady(); Wait;
		VDTA B 3 A_HandReady(); VDTA B 1 A_HandReady(); Wait;
		VDTA C 3 A_HandReady(); VDTA C 1 A_HandReady(); Wait;
		VDTA D 3 A_HandReady(); VDTA D 1 A_HandReady(); Wait;
		VDTA E 3 A_HandReady(); VDTA E 1 A_HandReady(); Wait;
		VDTA F 3 A_HandReady(); VDTA F 1 A_HandReady(); Wait;
		VDTA G 3 A_HandReady(); VDTA G 1 A_HandReady(); Wait;
		VDTA H 3 A_HandReady(); VDTA H 1 A_HandReady(); Wait;
		VDTA I 3 A_HandReady(); VDTA I 1 A_HandReady(); Wait;
		VDTA J 3 A_HandReady(); VDTA J 1 A_HandReady(); Wait;
		VDTA K 3 A_HandReady(); VDTA K 1 A_HandReady(); Wait;
		VDTA L 3 A_HandReady(); VDTA L 1 A_HandReady(); Wait;
		VDTA M 3 A_HandReady(); VDTA M 1 A_HandReady(); Wait;
		VDTA N 3 A_HandReady(); VDTA N 1 A_HandReady(); Wait;
		VDTA O 3 A_HandReady(); VDTA O 1 A_HandReady(); Wait;
		VDTA P 3 A_HandReady(); VDTA P 1 A_HandReady(); Wait;
		VDTA Q 3 A_HandReady(); VDTA Q 1 A_HandReady(); Wait;
		VDTA R 3 A_HandReady(); VDTA R 1 A_HandReady(); Wait;
		VDTA S 3 A_HandReady(); VDTA S 1 A_HandReady(); Wait;
		VDTA T 3 A_HandReady(); VDTA T 1 A_HandReady(); Wait;
		VDTA U 3 A_HandReady(); VDTA U 1 A_HandReady(); Wait;
		VDTA V 3 A_HandReady(); VDTA V 1 A_HandReady(); Wait;
		VDTA W 3 A_HandReady(); VDTA W 1 A_HandReady(); Wait;
		VDTA X 3 A_HandReady(); VDTA X 1 A_HandReady(); Wait;
		VDTA Y 3 A_HandReady(); VDTA Y 1 A_HandReady(); Wait;
		VDTA Z 3 A_HandReady(); VDTA Z 1 A_HandReady(); Wait;
		VDTB A 3 A_HandReady(); VDTB A 1 A_HandReady(); Wait;
		VDTB B 3 A_HandReady(); VDTB B 1 A_HandReady(); Wait;
		VDTB C 3 A_HandReady(); VDTB C 1 A_HandReady(); Wait;
		VDTB D 3 A_HandReady(); VDTB D 1 A_HandReady(); Wait;
		VDTB E 3 A_HandReady(); VDTB E 1 A_HandReady(); Wait;
		VDTB F 3 A_HandReady(); VDTB F 1 A_HandReady(); Wait;
		VDTB G 3 A_HandReady(); VDTB G 1 A_HandReady(); Wait;
		VDTB H 3 A_HandReady(); VDTB H 1 A_HandReady(); Wait;
		VDTB I 3 A_HandReady(); VDTB I 1 A_HandReady(); Wait;
		VDTB J 3 A_HandReady(); VDTB J 1 A_HandReady(); Wait;
		VDTB K 3 A_HandReady(); VDTB K 1 A_HandReady(); Wait;
		VDTB L 3 A_HandReady(); VDTB L 1 A_HandReady(); Wait;
		VDTB M 3 A_HandReady(); VDTB M 1 A_HandReady(); Wait;
		VDTB N 3 A_HandReady(); VDTB N 1 A_HandReady(); Wait;
		VDTB O 3 A_HandReady(); VDTB O 1 A_HandReady(); Wait;
		VDTB P 3 A_HandReady(); VDTB P 1 A_HandReady(); Wait;
		VDTB Q 3 A_HandReady(); VDTB Q 1 A_HandReady(); Wait;
		VDTB R 3 A_HandReady(); VDTB R 1 A_HandReady(); Wait;
		VDTB S 3 A_HandReady(); VDTB S 1 A_HandReady(); Wait;
		VDTB T 3 A_HandReady(); VDTB T 1 A_HandReady(); Wait;
		VDTB U 3 A_HandReady(); VDTB U 1 A_HandReady(); Wait;
		VDTB V 3 A_HandReady(); VDTB V 1 A_HandReady(); Wait;
		VDTB W 3 A_HandReady(); VDTB W 1 A_HandReady(); Wait;
		VDTB X 3 A_HandReady(); VDTB X 1 A_HandReady(); Wait;
		VDTB Y 3 A_HandReady(); VDTB Y 1 A_HandReady(); Wait;
		VDTB Z 3 A_HandReady(); VDTB Z 1 A_HandReady(); Wait;
		VDTC A 3 A_HandReady(); VDTC A 1 A_HandReady(); Wait;
		VDTC B 3 A_HandReady(); VDTC B 1 A_HandReady(); Wait;
		VDTC C 3 A_HandReady(); VDTC C 1 A_HandReady(); Wait;
		VDTC D 3 A_HandReady(); VDTC D 1 A_HandReady(); Wait;
		VDTC E 3 A_HandReady(); VDTC E 1 A_HandReady(); Wait;
		VDTC F 3 A_HandReady(); VDTC F 1 A_HandReady(); Wait;
		VDTC G 3 A_HandReady(); VDTC G 1 A_HandReady(); Wait;
		VDTC H 3 A_HandReady(); VDTC H 1 A_HandReady(); Wait;
		VDTC I 3 A_HandReady(); VDTC I 1 A_HandReady(); Wait;
		VDTC J 3 A_HandReady(); VDTC J 1 A_HandReady(); Wait;
		VDTC K 3 A_HandReady(); VDTC K 1 A_HandReady(); Wait;
		VDTC L 3 A_HandReady(); VDTC L 1 A_HandReady(); Wait;
		VDTC M 3 A_HandReady(); VDTC M 1 A_HandReady(); Wait;
		VDTC N 3 A_HandReady(); VDTC N 1 A_HandReady(); Wait;
		VDTC O 3 A_HandReady(); VDTC O 1 A_HandReady(); Wait;
		VDTC P 3 A_HandReady(); VDTC P 1 A_HandReady(); Wait;
		VDTC Q 3 A_HandReady(); VDTC Q 1 A_HandReady(); Wait;
		VDTC R 3 A_HandReady(); VDTC R 1 A_HandReady(); Wait;
		VDTC S 3 A_HandReady(); VDTC S 1 A_HandReady(); Wait;
		VDTC T 3 A_HandReady(); VDTC T 1 A_HandReady(); Wait;
		VDTA A 26 A_HandReady(); VDTA A 1 A_HandReady(); Wait;
		VDTA B 26 A_HandReady(); VDTA B 1 A_HandReady(); Wait;
		VDTA C 26 A_HandReady(); VDTA C 1 A_HandReady(); Wait;
		VDTA D 26 A_HandReady(); VDTA D 1 A_HandReady(); Wait;
	}
}

// A GUEST ON THESE HANDS. The engine asks the weapon in the OTHER hand, every frame, where a layer goes that is not the ready gun's
// (hw_weapon.cpp, GetWeaponPosition3D), and that weapon is always one of this set's: the free hand, or the second of a pair. So a pack that wants
// layers of its own drawn with these guns, moved every frame as they are, makes a class of this one, and the set finds it by itself. RSQ Avatar's
// arms are such layers: without this they stand in the world, move 35 times a second, and the guns are drawn over them.
// The set starts without any guest too. (From the RSQ Avatar session, avatar-armlayer-vanilla-not-tested, 2026-12-22.)
class VDVR_LayerGuest ui
{
	const FROM = 3000;                                          // this set's own layers are all below it, but for the other hand's own (PSP_OFFHANDWEAPON)
	virtual bool Has(int layer) { return false; }
	virtual Vector3, Vector3 Place(Weapon w, int layer, double f) { return (0, 0, 0), (0, 0, 0); }
	static VDVR_LayerGuest Find()
	{
		for (int i = 0; i < AllClasses.Size(); i++)
		{
			let c = (class<VDVR_LayerGuest>)(AllClasses[i]);
			if (c && c != "VDVR_LayerGuest") return VDVR_LayerGuest(new(c));
		}
		return null;
	}
}

// WHAT FALLS OUT OF A GUN lies ON the floor: its middle is `thick` cm above it (half as thick as it is). It lay in it to the waist.
class VDVR_Dropped : Actor
{
	double thick;
	Default { +MISSILE +NOBLOCKMAP +DROPOFF +THRUACTORS +NOTELEPORT BounceType "Doom"; }
	void Settle() { pitch = 0; roll = 0; vel = (0, 0, 0); bNoInteraction = true; OnTop(); A_StartSound(BounceSound); }
	void OnTop() { SetZ(floorz + thick * 0.36 * Scale.y + 0.2); }          // (nothing moves it from here: left to the engine, it is put back into the floor)
}
// A magazine. With "ammo stays in" (a setting) it keeps its rounds: it glows by how many, green when full to red for the last one, and nothing when
// it is empty. Take it by hand, or walk back over it.
class VDVR_DroppedMag : VDVR_Dropped
{
	int left, full, lying; class<Ammo> kind; bool been, taken; Actor ring;      // taken: its rounds went into a pocket: it goes, and its ring (the owner, 2026-12-30). One that fell empty lies there for a while, as it did
	Default { Radius 4; Height 4; Mass 10; BounceFactor 0.35; WallBounceFactor 0.4; Gravity 0.7; }
	static Color Tint(double f) { f = clamp(f, 0, 1); return Color(int(255 * min(1, 2 - 2 * f)), int(255 * min(1, 2 * f)), 20); }
	state Lie()
	{
		if (taken) { if (ring) ring.Destroy(); Destroy(); return ResolveState(null); }
		if (lying == 0) Settle(); else OnTop();
		lying += 4;
		if (left <= 0) return lying > 350 ? ResolveState("Gone") : ResolveState(null);
		if (!ring) { class<Actor> c = "VDVR_ClipRing"; ring = c ? Spawn(c, (pos.xy, floorz + 0.5), NO_REPLACE) : null; if (ring) ring.master = self; }
		if (ring) ring.SetShade(Tint(full > 1 ? (left - 1) / double(full - 1) : 1));
		for (int i = 0; i < MAXPLAYERS; i++)
		{
			let p = playeringame[i] ? players[i].mo : null;
			if (!p || p.Health <= 0) continue;
			double far = (p.pos.xy - pos.xy).Length();
			if (far > 48) { if (p == target) been = true; continue; }      // the one who dropped it has to have left it first
			if (far > 26 || abs(p.pos.z - pos.z) > 40 || (p == target && !been)) continue;
			Pocket(p);
			break;
		}
		return ResolveState(null);
	}
	void Pocket(PlayerPawn p)
	{
		let a = kind ? Ammo(p.FindInventory(kind)) : null;
		int n = a ? min(left, max(0, a.MaxAmount - a.Amount)) : 0;
		if (n <= 0) return;
		a.Amount += n; left -= n; lying = 4;
		if (left <= 0) { taken = true; bInvisible = true; if (ring) ring.Destroy(); }
		p.A_StartSound("misc/i_pkup", CHAN_ITEM); if (p.player) p.player.bonuscount = 6;
	}
	States { Spawn: "####" "#" 1 { pitch += 19; } Loop; Death: "####" "#" 1; Rest: "####" "#" 4 { return Lie(); } Loop; Gone: "####" "#" 1 A_FadeOut(0.05); Wait; }
}
class VDVR_Casing : VDVR_Dropped
{
	Default { Radius 1; Height 1; Mass 1; BounceFactor 0.45; WallBounceFactor 0.5; Gravity 0.6; }
	States { Spawn: "####" A 1 { pitch += 47; angle += 31; } Loop; Death: "####" A 1; "####" A 0 { Settle(); } "####" A 210; "####" A 1 A_FadeOut(0.05); Wait; }
}
class VDVR_FlashLight : Actor
{
	Color tint; int age;
	Default { +NOINTERACTION +NOBLOCKMAP +NOGRAVITY }
	override void Tick() { if (age == 0) A_AttachLight('f', DynamicLight.PointLight, tint, 120, 0, DYNAMICLIGHT.LF_ATTENUATE); if (++age > 3) Destroy(); }
	States { Spawn: TNT1 A -1; Stop; }
}

// gives the guns at the start of a game (a setting) and looks after the free hand
class VDVR_Game : EventHandler
{
	Weapon before[MAXPLAYERS], lastMain[MAXPLAYERS], lastOff[MAXPLAYERS]; Name wanted[MAXPLAYERS];         // wanted: what the Dual button asked for
	// no more than so many empties about at once: the oldest goes when there is one too many
	const EMPTIES = 90; Array<Actor> empty;
	void Lies(Actor c) { empty.Push(c); while (empty.Size() > EMPTIES) { let old = empty[0]; empty.Delete(0); if (old) old.Destroy(); } }
	// THE DUAL BUTTON (+user3), RSQ_BrutalDoom_Reloaded's rsq/dual.zs Toggle: read once a tic, whatever is in either hand and whatever a gun is doing (it was read by the main gun
	// itself, so a gun coming up missed it). A gun in the other hand: that hand is emptied, whichever gun the main hand has changed to since. None there: the main gun's second one,
	// in place of whatever that hand holds (but the ShieldSaw: it keeps the hand till its own key puts it away, with BD too). And as RSQ Tactical Rig has it with BD (dualkey.zs, his word 2026-11-09: "if I have an off-hand weapon and an empty
	// main hand and I press BD Dual, I want the main-hand equivalent"): with bare knuckles in the main hand it is the main hand that gets the gun, and the other keeps its own
	bool dualWas[MAXPLAYERS];
	void Dual(PlayerPawn p, int i)
	{
		let pl = p.player;
		if (pl.OffhandWeapon && pl.OffhandWeapon.GetClassName() == 'SSQ_ShieldSaw') return;
		let r = VDVR_Gun(pl.PendingWeapon != WP_NOCHANGE && pl.PendingWeapon && !pl.PendingWeapon.bOffhandWeapon ? pl.PendingWeapon : pl.ReadyWeapon), o = VDVR_Gun(pl.OffhandWeapon);
		if (o && o.side && !o.bareFist)
		{
			if (r && r.bareFist && r == pl.ReadyWeapon && pl.PendingWeapon == WP_NOCHANGE)
			{
				let k = Kin(p, o);
				if (k) { k.bOffhandWeapon = false; pl.PendingWeapon = k; VDVR_At.Buzz(p, 0, 0.5, 4); return; }
			}
			wanted[i] = 'VDVR_FreeHand';
		}
		else if (!r || r.bareFist || r.twinKind == 'None') return;
		else if (!r.CanTwo(p)) { p.A_Print(String.Format("Dual %s is off on the Dual Wield page", r.GetTag())); return; }
		else wanted[i] = r.twinKind;
		VDVR_At.Buzz(p, 1, 0.5, 4);
	}
	bool grips[MAXPLAYERS];
	PlayerPawn body[MAXPLAYERS]; int since[MAXPLAYERS];         // who has just come into the game, or back from the dead
	// BACK TO A LEVEL HE HAS BEEN IN (a hub). The engine gives that level back as he left it, and this handler with it: its counts stood where they were, so nothing that waits for a level's first tics came (the parts mode
	// walked in with him; Golden Souls' lane, 2026-12-26). So it begins again as on a new level, but nobody is given guns a second time. What is told by the clock on a gun he carries has to mind that the clock jumps, both ways
	bool back[MAXPLAYERS];
	override void WorldLoaded(WorldEvent e)
	{
		if (!e.IsReopen) return;
		for (int i = 0; i < MAXPLAYERS; i++)
		{
			back[i] = true; body[i] = null; since[i] = 0; before[i] = null; lastMain[i] = null; lastOff[i] = null; wanted[i] = 'None'; dualWas[i] = false; grips[i] = false;
		}
		// what was still in the air, or burning, when he left was the doing of the one who left
		ails.Clear(); hunters.Clear(); hadIt.Clear();
		shotActor.Clear(); shotGun.Clear(); shotKind.Clear(); shotDead.Clear(); shotX.Clear(); shotY.Clear(); shotZ.Clear();
	}
	// what a player starts with is not replaced by the game, only what lies on the floor: so it is changed here, bullet for bullet
	void Swap(PlayerPawn p)
	{
		Array<Weapon> old;
		for (let i = p.Inv; i; i = i.Inv) { let w = Weapon(i); if (w && !(w is "VDVR_Gun") && Actor.GetReplacement(w.GetClass()) is "VDVR_Gun") old.Push(w); }
		let pl = p.player;
		for (int k = 0; k < old.Size(); k++)
		{
			if (!old[k]) continue;                                      // gone with the one before it (a gun and its sister)
			class<Actor> r = Actor.GetReplacement(old[k].GetClass());
			class<Weapon> c = r.GetClassName();
			if (!c) continue;
			let kind = GetDefaultByType(c).AmmoType2 ? GetDefaultByType(c).AmmoType2 : GetDefaultByType(c).AmmoType1;      // (with a pair the first is what is in it: own.zs)
			let a = kind ? Ammo(p.FindInventory(kind)) : null;
			int had = a ? a.Amount : 0;
			bool held = pl.ReadyWeapon == old[k] || pl.PendingWeapon == old[k];
			if (!p.FindInventory(c)) p.GiveInventory(c, 1);
			let g = VDVR_Gun(p.FindInventory(c));
			if (!g) continue;
			a = kind ? Ammo(p.FindInventory(kind)) : null;
			if (a) a.Amount = max(0, had - g.rounds - (g.chamber ? 1 : 0));
			if (held) { pl.ReadyWeapon = null; pl.SetPsprite(PSP_WEAPON, null); pl.PendingWeapon = g; }
			old[k].Destroy();
			if (held) p.BringUpWeapon();
		}
		WeaponSlots.SetupWeaponSlots(p);
	}
	// WHERE THE HANDS ARE FROM THE BODY, measured in the frame that drew them. The engine writes a hand's place while it draws, against where the eye
	// was then; read a tic later, against where the body has walked to, a still hand jumps by a whole step (40 cm at a run). That threw punches and
	// magazines. As RSVR_HandSync in PresidentKoopa's BD22 VR has it: a PC hangs the hands on the frame's own eye, a Quest on the body.
	Vector3 hands[MAXPLAYERS * 2]; int handsAt[MAXPLAYERS];
	ui int sentA, sentB, sentTic;
	override void RenderOverlay(RenderEvent e)
	{
		let mo = players[consoleplayer].mo;
		if (!mo || !mo.OverrideAttackPosDir || mo.AttackPos == mo.OffhandPos || !(mo.player.ReadyWeapon is "VDVR_Gun")) return;
		bool pc = VDVR_At.F('vr_mode', 0) == 10;
		Vector3 from = (pc ? e.ViewPos.xy : mo.pos.xy, e.ViewPos.z);
		int a = Pack(VDVR_At.Round(mo.AttackPos - from, -mo.angle)), b = Pack(VDVR_At.Round(mo.OffhandPos - from, -mo.angle));
		if (a == sentA && b == sentB && level.maptime < sentTic + 3 && level.maptime >= sentTic) return;
		sentA = a; sentB = b; sentTic = level.maptime;
		SendNetworkEvent("vdvr_hands", a, b);
	}
	static clearscope int Pack(Vector3 v) { return (clamp(int(round(v.x * 8)), -511, 511) & 0x3FF) | ((clamp(int(round(v.y * 8)), -511, 511) & 0x3FF) << 10) | ((clamp(int(round(v.z * 8)), -511, 511) & 0x3FF) << 20); }
	static clearscope double Third(int a, int n) { int x = (a >> n) & 0x3FF; return (x > 511 ? x - 1024 : x) / 8.0; }
	// a hand's place from the body: x and y from its middle, z from its eyes. In the room's directions, map units
	static Vector3 HandFrom(PlayerPawn p, int hand)
	{
		let g = VDVR_Game(EventHandler.Find("VDVR_Game"));
		int i = p.PlayerNumber();
		if (g && g.handsAt[i] > 0 && level.maptime + 1 - g.handsAt[i] <= 6) return VDVR_At.Round(g.hands[i * 2 + hand], p.angle);
		Vector3 at = hand ? p.OffhandPos : p.AttackPos;
		return (at.xy - p.pos.xy, at.z - p.player.viewz);
	}
	static bool Grip(PlayerPawn p) { let g = VDVR_Game(EventHandler.Find("VDVR_Game")); return g && p.player && g.grips[p.PlayerNumber()]; }
	// THE MAIN MENU'S BUTTON IS THE MAIN MENU'S (Backspace; the main grip and B in QuestZDoom). A key given to a set's own Change Parts Key is kept in a section of its own in the settings file, and wins over the
	// same key in the general list: with the parts key on this button the main menu had no button left ("THE MENU DOES NOT OPEN", 2026-12-25). Here it opens the menu all the same; the parts have the gun to the face
	ui bool MainMenuKey()
	{
		if (Menu.GetCurrentMenu() || !(Bindings.GetBinding(14) ~== "netevent vdvr_parts")) return false;
		Menu.MenuSound("menu/activate");
		Menu.SetMenu('MainMenu', -1);
		return true;
	}
	// the off hand's grip, by its key codes in QuestZDoom (443; 436 while the main grip is held)
	override bool InputProcess(InputEvent e)
	{
		if ((e.Type == InputEvent.Type_KeyDown || e.Type == InputEvent.Type_KeyUp) && (e.KeyScan == 443 || e.KeyScan == 436)) SendNetworkEvent("vdvr_grip", e.Type == InputEvent.Type_KeyDown);
		if (e.Type == InputEvent.Type_KeyDown && e.KeyScan == 14) return MainMenuKey();
		return false;
	}
	// a page can only be opened from the screen's side: the gun asks, and this opens it, once
	ui int pageOpened;
	override void UiTick()
	{
		let g = VDVR_Gun(players[consoleplayer].ReadyWeapon);
		if (!g || g.pageAsked == 0 || g.pageAsked == pageOpened) return;
		pageOpened = g.pageAsked;
		if (level.time + 1 - g.pageAsked > 35) return;            // (asked for in a game that was saved: not now)
		if (VDVR_Gun.Wheeled(players[consoleplayer].mo)) SendNetworkEvent("wr_parts"); else OptionMenuItemVDVR_PartsNow.Open('VDVR_Parts');      // (RSQ Wheel's attachment wheel where it is loaded)
	}
	override void NetworkProcess(ConsoleEvent e)
	{
		if (e.Name ~== "vdvr_hands" && e.Player >= 0 && e.Player < MAXPLAYERS)
		{
			for (int h = 0; h < 2; h++) hands[e.Player * 2 + h] = (Third(e.Args[h], 0), Third(e.Args[h], 10), Third(e.Args[h], 20));
			handsAt[e.Player] = level.maptime + 1;
		}
		else if (e.Name ~== "vdvr_parts" && e.Player >= 0 && e.Player < MAXPLAYERS && players[e.Player].mo)      // the key: the page of this gun's parts (parts.zs, FaceTend)
		{
			let g = VDVR_Gun(players[e.Player].ReadyWeapon);
			if (g && !g.side) g.pageAsked = level.time + 1;
		}
		else if (e.Name ~== "vdvr_grip" && e.Player >= 0 && e.Player < MAXPLAYERS) grips[e.Player] = e.Args[0];
	}
	// ONE GUN, TWO VERSIONS, as in BD22 VR Reloaded (RSQ_Dual.Hands): whatever puts a gun in the other hand (the weapon wheel, a holster, the engine's own switch), it is the other
	// hand's version there, and the main one in the main hand. What was loaded goes with it.
	static VDVR_Gun Kin(PlayerPawn p, VDVR_Gun g)
	{
		Name n = g.twinKind;
		if (g.side) { n = g.mainKind; if (n == '' || n == 'None') { String c = g.GetClassName(); n = c.Left(c.Length() - 4); } }
		class<Inventory> k = n;
		if (n == 'None' || !k) return null;
		if (!p.FindInventory(k)) p.GiveInventory(k, 1);
		return VDVR_Gun(p.FindInventory(k));
	}
	static void Trade(VDVR_Gun a, VDVR_Gun b)
	{
		if (a.Sectioned() && b.Sectioned())                      // and what is on it. (Rounds aside first: a smaller magazine hands back what does not fit)
		{
			int ra = a.rounds, rb = b.rounds; a.rounds = 0; b.rounds = 0;
			for (int i = 0; i < a.PLACES; i++) { Name f = a.fitted[i]; a.fitted[i] = b.fitted[i]; b.fitted[i] = f; }
			a.Refit(); b.Refit();
			a.rounds = ra; b.rounds = rb; a.kept = true; b.kept = true;
		}
		if (a.kindN > 0 && a.kindN == b.kindN) { int s = a.sel; a.SetSel(b.sel); b.SetSel(s); }
		int n = a.rounds; a.rounds = b.rounds; b.rounds = n;
		n = a.empties; a.empties = b.empties; b.empties = n;
		bool c = a.chamber; a.chamber = b.chamber; b.chamber = c;
		c = a.magIn; a.magIn = b.magIn; b.magIn = c;
		c = a.spent; a.spent = b.spent; b.spent = c;
		c = a.locked; a.locked = b.locked; b.locked = c;
		c = a.classic; a.classic = b.classic; b.classic = c;
		a.phase = a.magIn ? VDVR_Gun.IDLE : VDVR_Gun.EMPTY; b.phase = b.magIn ? VDVR_Gun.IDLE : VDVR_Gun.EMPTY;
	}
	// ITS DUAL SWITCH IS OFF: that gun is in one hand at a time. The hand that just took it keeps it, with the rounds, and the other one is emptied
	bool OneAtATime(PlayerPawn p, int i)
	{
		let pl = p.player;
		let m = VDVR_Gun(pl.ReadyWeapon), o = VDVR_Gun(pl.OffhandWeapon);
		bool newMain = lastMain[i] != pl.ReadyWeapon, newOff = lastOff[i] != pl.OffhandWeapon;
		lastMain[i] = pl.ReadyWeapon; lastOff[i] = pl.OffhandWeapon;
		if (!m || !o || !o.side || m.bareFist || m.twinKind != o.GetClassName() || m.CanTwo(p) || newMain == newOff) return false;
		if (newOff)
		{
			class<Inventory> f = Actor.GetReplacement("Fist").GetClassName();
			let w = f ? Weapon(p.FindInventory(f)) : null;
			if (w) { pl.PendingWeapon = w; return false; }
		}
		Trade(m, o);
		return true;                                            // the other hand is emptied (WorldTick)
	}
	void OffHandRule(PlayerPawn p)
	{
		let pl = p.player;
		let g = pl.PendingWeapon != WP_NOCHANGE ? VDVR_Gun(pl.PendingWeapon) : null;
		if (g && g.bOffhandWeapon != (g.side == 1))              // on its way into the wrong hand
		{
			let w = Kin(p, g);
			if (w)
			{
				Trade(g, w);
				g.bOffhandWeapon = g.side == 1; w.bOffhandWeapon = w.side == 1;
				if ((w.side ? pl.OffhandWeapon : pl.ReadyWeapon) == w) pl.PendingWeapon = WP_NOCHANGE; else pl.PendingWeapon = w;
			}
		}
		for (int h = 0; h < 2; h++)                              // and there already
		{
			g = VDVR_Gun(h ? pl.OffhandWeapon : pl.ReadyWeapon);
			if (!g || g.side == h) continue;
			let w = Kin(p, g);
			if (!w) continue;
			g.PutAway(p);
			Trade(g, w);
			g.bOffhandWeapon = g.side == 1; w.bOffhandWeapon = w.side == 1;
			if (h) { pl.OffhandWeapon = w; if (pl.ReadyWeapon == w) pl.ReadyWeapon = null; }
			else { pl.ReadyWeapon = w; if (pl.OffhandWeapon == w) pl.OffhandWeapon = null; }
			pl.SetPsprite(h ? PSP_OFFHANDWEAPON : PSP_WEAPON, w.GetUpState(), false, w);
			if (pl.PendingWeapon == w) pl.PendingWeapon = WP_NOCHANGE;
		}
	}
	override void WorldTick()
	{
		FxTick();
		Fly();
		ShotsTick(); HuntTick();
		for (int i = 0; i < MAXPLAYERS; i++)
		{
			let p = playeringame[i] ? players[i].mo : null;
			if (!p || p.Health <= 0 || players[i].playerstate != PST_LIVE) continue;
			if (body[i] != p) { if (body[i]) back[i] = false; body[i] = p; since[i] = 0; }
			if (++since[i] == 1) Swap(p);
			if (since[i] == 1) { let g = VDVR_Gun(players[i].ReadyWeapon); if (g && g.modding) g.ModSet(p, false); }      // a new level (a loaded game is not new): the parts mode does not walk through the exit with him
			if (since[i] < 5) continue;
			let cv = CVar.GetCVar("vdvr_begin_test", players[i]);
			int with = cv && !back[i] ? cv.GetInt() : 0;
			if (since[i] == 5 && with == 1)                         // the shotgun, whoever's it is by now, full, with what came with it in his pocket
			{
				class<Actor> c = Actor.GetReplacement("Shotgun"); class<Inventory> n = (class<Inventory>)(c);
				if (n && !p.FindInventory(n)) { p.GiveInventory(n, 1); let g = VDVR_Gun(p.FindInventory(n)); if (g && g.AmmoType1) { g.TopUp(); let a = Ammo(p.FindInventory(g.AmmoType1)); if (a) a.Amount = max(a.Amount, 8); } WeaponSlots.SetupWeaponSlots(p); }
			}
			if (since[i] == 5 && with == 2)
			{
				static const String GUNS[] = { "VDVR_Fist", "VDVR_Saw", "VDVR_Shotgun", "VDVR_Super", "VDVR_Chaingun", "VDVR_Rocket", "VDVR_Plasma", "VDVR_Bfg", "VDVR_Pistol" };
				for (int k = 0; k < 9; k++) { Name n = GUNS[k]; class<Inventory> c = n; if (c && !p.FindInventory(c) && !(VDVR_Gun.Doom1() && Actor.GetReplacement("SuperShotgun") == c)) p.GiveInventory(c, 1); }
				// every gun and nothing to put in them is no fun: as much as he can carry of all four, and every gun loaded besides
				static const String KINDS[] = { "Clip", "Shell", "RocketAmmo", "Cell" };
				for (int k = 0; k < 4; k++) { Name n = KINDS[k]; class<Ammo> c = n; if (!c) continue; if (!p.FindInventory(c)) p.GiveInventory(c, 1); let a = Ammo(p.FindInventory(c)); if (a) a.Amount = max(a.Amount, a.MaxAmount); }
				for (let q = p.Inv; q; q = q.Inv) { let g = VDVR_Gun(q); if (g && !g.Direct() && g.AmmoType1) g.TopUp(); }
				WeaponSlots.SetupWeaponSlots(p);
			}
			let pl = players[i];
			bool dualNow = pl.cmd.buttons & BT_USER3;
			if (dualNow && !dualWas[i]) Dual(p, i);
			dualWas[i] = dualNow;
			bool up = pl.ReadyWeapon is "VDVR_Gun";
			let o = pl.OffhandWeapon;
			OffHandRule(p);
			o = pl.OffhandWeapon;
			if (pl.PendingWeapon != WP_NOCHANGE) continue;
			// THE OTHER HAND KEEPS WHAT IT HAS, whatever the main hand changes to (BD22 VR Reloaded's way): only the Dual button, or a gun put there or taken
			// from it, changes it. An empty one is this set's free hand; with the knuckles on, it has knuckles on too
			let mg = VDVR_Gun(pl.ReadyWeapon), og = VDVR_Gun(o); Name want = 'VDVR_FreeHand';
			if (mg && since[i] == 5 && with == 3) wanted[i] = mg.twinKind;
			bool one = OneAtATime(p, i);
			if (pl.PendingWeapon != WP_NOCHANGE) continue;
			if (og && og.side && !og.bareFist && !one) want = og.GetClassName();
			else if (mg && mg.bareFist && mg.twinKind != 'None') want = mg.twinKind;
			bool asked = wanted[i] != 'None';
			if (asked) { want = wanted[i]; if (want == 'VDVR_FreeHand' && mg && mg.bareFist && mg.twinKind != 'None') want = mg.twinKind; wanted[i] = 'None'; }
			if ((up || asked) && !(o is want) && (asked || !o || o is "VDVR_FreeHand" || o is "VDVR_Gun" || o.GetClassName() == 'RSQ_Hands'))
			{
				if (!asked && !(o is "VDVR_FreeHand") && !(o is "VDVR_Gun")) before[i] = o;
				class<Inventory> wc = want;
				if (!p.FindInventory(wc)) p.GiveInventory(wc, 1);
				let f = Weapon(p.FindInventory(wc));
				if (f) { f.bOffhandWeapon = true; pl.PendingWeapon = f; if (!o) p.BringUpWeapon(); }
			}
			else if (!up && (o is "VDVR_FreeHand" || (og && og.bareFist)))
			{
				if (before[i] && before[i].owner == p) pl.PendingWeapon = before[i];
				else { pl.SetPsprite(PSP_OFFHANDWEAPON, null); pl.OffhandWeapon = null; }
				before[i] = null;
			}
		}
	}
}

// WHICH GUN IS THE OTHER HAND'S VERSION OF WHICH, for the RSQ series' weapon wheel and holsters: they ask any service whose name has RSQ_BD22OffhandService in it, and it answers as BD22 VR
// Reloaded's does (rsq/dual.zs): "main.of", "off.of", "is.off", and "equip" (0 the main hand, 1 the other).
class VDVR_RSQ_BD22OffhandService : Service
{
	static clearscope bool Ours(String c) { class<Actor> k = c; return k && k is "VDVR_Gun"; }
	static clearscope bool IsOff(String c) { return Ours(c) && c.Length() > 4 && c.Mid(c.Length() - 4) ~== "Twin"; }
	static clearscope String Answer(String request, String c)
	{
		static const String KIN[] = { "VDVR_Pistol", "VDVR_UacPistolTwin" };                  // a gun and the other hand's own, where they are two different guns
		for (int k = 0; k < 2; k += 2)
		{
			if (KIN[k] == "") continue;
			if (request ~== "main.of" && c ~== KIN[k + 1]) return KIN[k];
			if (request ~== "off.of" && c ~== KIN[k]) return KIN[k + 1];
		}
		if (request ~== "main.of") return IsOff(c) ? c.Left(c.Length() - 4) : c;
		if (request ~== "off.of" && Ours(c) && !IsOff(c)) { String t = c .. "Twin"; return Ours(t) ? t : ""; }
		return "";
	}
	override String GetString(String request, String stringArg, int intArg, double doubleArg, Object objectArg, Name nameArg) { return Answer(request, stringArg); }
	override String GetStringUI(String request, String stringArg, int intArg, double doubleArg, Object objectArg, Name nameArg) { return Answer(request, stringArg); }
	override int GetIntUI(String request, String stringArg, int intArg, double doubleArg, Object objectArg, Name nameArg) { return request ~== "is.off" && IsOff(stringArg) ? 1 : 0; }
	override int GetInt(String request, String stringArg, int intArg, double doubleArg, Object objectArg, Name nameArg)
	{
		if (request ~== "is.off") return IsOff(stringArg) ? 1 : 0;
		let p = PlayerPawn(objectArg);
		if (!(request ~== "equip") || !Ours(stringArg) || !p || !p.player || p.health <= 0) return 0;
		String c = intArg == 1 ? (IsOff(stringArg) ? stringArg : Answer("off.of", stringArg)) : Answer("main.of", stringArg);
		if (c == "") return 0;
		class<Inventory> k = c;
		if (k && !p.FindInventory(k)) p.GiveInventory(k, 1);
		let w = k ? Weapon(p.FindInventory(k)) : null;
		if (!w) return 0;
		if ((intArg == 1 ? p.player.OffhandWeapon : p.player.ReadyWeapon) == w) return 1;
		w.bOffhandWeapon = intArg == 1;
		p.player.PendingWeapon = w;
		return 1;
	}
}

// THE RING ON THE FLOOR under a magazine with rounds in it: flat, and only for the one who is near. The same in every set (SKILL_every_set_the_same.md, rule 10)
class VDVR_ClipRing : Actor
{
	int age;
	const WIDE = 17.0; const NEAR = 105.0; const FAR = 165.0; const MOST = 0.70;
	Default { +NOINTERACTION +NOBLOCKMAP +NOGRAVITY +BRIGHT +DONTSPLASH +NOTONAUTOMAP +FLATSPRITE RenderStyle "AddShaded"; Alpha 0; Scale 0.133; }
	override void Tick()
	{
		if (level.isFrozen()) return;
		let of = VDVR_DroppedMag(master); if (!of || of.left <= 0) { Destroy(); return; }
		if (alpha <= 0 && (++age & 7)) return;
		SetOrigin((of.pos.xy, of.floorz + 0.5), true);
		let me = players[consoleplayer].camera; double d = me ? (me.pos - pos).Length() : FAR;
		double want = MOST * clamp((FAR - d) / (FAR - NEAR), 0, 1);
		alpha += clamp(want - alpha, -0.03, 0.03); if (alpha < 0.004 && want <= 0) alpha = 0;
		bInvisible = alpha <= 0;
	}
	States { Spawn: FRNG B -1; Stop; }
}
