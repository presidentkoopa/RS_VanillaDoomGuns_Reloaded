class VDVR_PlasmaBarrelDish : VDVR_Part
{
	Default { Tag "Plasma Rifle Dish"; Inventory.PickupMessage "You got the Plasma Rifle Dish!"; }
	States { Spawn: VDHN C -1; Stop; Show: VDHN A -1; Stop; Lens: VDHN B -1; Stop; }
}
