class VDVR_ChaingunStock : VDVR_Part
{
	Default { Tag "Chaingun Back Plate"; Inventory.PickupMessage "You got the Chaingun Back Plate!"; }
	States { Spawn: VDIX C -1; Stop; Show: VDIX A -1; Stop; Lens: VDIX B -1; Stop; }
}
