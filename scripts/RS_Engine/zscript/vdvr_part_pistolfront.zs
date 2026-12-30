class VDVR_PistolFront : VDVR_Part
{
	Default { Tag "92FS Rail"; Inventory.PickupMessage "You got the 92FS Rail!"; }
	States { Spawn: VDYT C -1; Stop; Show: VDYT A -1; Stop; Lens: VDYT B -1; Stop; }
}
