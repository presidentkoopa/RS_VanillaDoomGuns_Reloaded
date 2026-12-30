class VDVR_ChaingunBarrel : VDVR_Part
{
	Default { Tag "Chaingun Six Barrels"; Inventory.PickupMessage "You got the Chaingun Six Barrels!"; }
	States { Spawn: VDIM C -1; Stop; Show: VDIM A -1; Stop; Lens: VDIM B -1; Stop; }
}
