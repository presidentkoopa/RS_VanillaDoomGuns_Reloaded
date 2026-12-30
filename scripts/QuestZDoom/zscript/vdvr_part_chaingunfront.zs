class VDVR_ChaingunFront : VDVR_Part
{
	Default { Tag "Chaingun Bar"; Inventory.PickupMessage "You got the Chaingun Bar!"; }
	States { Spawn: VDIS C -1; Stop; Show: VDIS A -1; Stop; Lens: VDIS B -1; Stop; }
}
