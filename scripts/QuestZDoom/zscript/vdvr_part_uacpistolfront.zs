class VDVR_UacPistolFront : VDVR_Part
{
	Default { Tag "Pistol Rail"; Inventory.PickupMessage "You got the Pistol Rail!"; }
	States { Spawn: VDWC C -1; Stop; Show: VDWC A -1; Stop; Lens: VDWC B -1; Stop; }
}
