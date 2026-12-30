class VDVR_PlasmaMagPack : VDVR_Part
{
	Default { Tag "Plasma Rifle Big Pack"; Inventory.PickupMessage "You got the Plasma Rifle Big Pack!"; }
	States { Spawn: VDHZ C -1; Stop; Show: VDHZ A -1; Stop; Lens: VDHZ B -1; Stop; }
}
