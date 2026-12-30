class VDVR_BenchUnderLantern : VDVR_Part
{
	Default { Tag "Storm Lantern"; Inventory.PickupMessage "You got the Storm Lantern!"; }
	States { Spawn: VDGS C -1; Stop; Show: VDGS A -1; Stop; Lens: VDGS B -1; Stop; }
}
