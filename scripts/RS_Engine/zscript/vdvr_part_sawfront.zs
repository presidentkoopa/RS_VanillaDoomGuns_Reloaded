class VDVR_SawFront : VDVR_Part
{
	Default { Tag "Chainsaw Hoop"; Inventory.PickupMessage "You got the Chainsaw Hoop!"; }
	States { Spawn: VDYD C -1; Stop; Show: VDYD A -1; Stop; Lens: VDYD B -1; Stop; }
}
