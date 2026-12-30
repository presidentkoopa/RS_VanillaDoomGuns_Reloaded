class VDVR_BfgBarrel : VDVR_Part
{
	Default { Tag "BFG Cage"; Inventory.PickupMessage "You got the BFG Cage!"; }
	States { Spawn: VDG0 C -1; Stop; Show: VDG0 A -1; Stop; Lens: VDG0 B -1; Stop; }
}
