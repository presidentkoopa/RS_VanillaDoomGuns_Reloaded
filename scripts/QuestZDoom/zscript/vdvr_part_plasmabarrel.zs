class VDVR_PlasmaBarrel : VDVR_Part
{
	Default { Tag "Plasma Rifle Head"; Inventory.PickupMessage "You got the Plasma Rifle Head!"; }
	States { Spawn: VDHJ C -1; Stop; Show: VDHJ A -1; Stop; Lens: VDHJ B -1; Stop; }
}
