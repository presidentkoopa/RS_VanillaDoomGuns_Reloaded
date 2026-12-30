class VDVR_BfgBarrelOrgan : VDVR_Part
{
	Default { Tag "BFG Organ"; Inventory.PickupMessage "You got the BFG Organ!"; }
	States { Spawn: VDG3 C -1; Stop; Show: VDG3 A -1; Stop; Lens: VDG3 B -1; Stop; }
}
