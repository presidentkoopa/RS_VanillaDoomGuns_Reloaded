class VDVR_BfgFront : VDVR_Part
{
	Default { Tag "BFG Front Grip"; Inventory.PickupMessage "You got the BFG Front Grip!"; }
	States { Spawn: VDG6 C -1; Stop; Show: VDG6 A -1; Stop; Lens: VDG6 B -1; Stop; }
}
