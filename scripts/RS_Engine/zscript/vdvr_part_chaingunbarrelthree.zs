class VDVR_ChaingunBarrelThree : VDVR_Part
{
	Default { Tag "Chaingun Three Thick Ones"; Inventory.PickupMessage "You got the Chaingun Three Thick Ones!"; }
	States { Spawn: VDIP C -1; Stop; Show: VDIP A -1; Stop; Lens: VDIP B -1; Stop; }
}
