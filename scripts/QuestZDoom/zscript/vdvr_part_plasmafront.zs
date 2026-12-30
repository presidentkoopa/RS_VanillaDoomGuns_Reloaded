class VDVR_PlasmaFront : VDVR_Part
{
	Default { Tag "Plasma Rifle Fins"; Inventory.PickupMessage "You got the Plasma Rifle Fins!"; }
	States { Spawn: VDHP C -1; Stop; Show: VDHP A -1; Stop; Lens: VDHP B -1; Stop; }
}
