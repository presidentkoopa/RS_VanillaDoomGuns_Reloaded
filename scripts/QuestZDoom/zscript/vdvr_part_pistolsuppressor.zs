class VDVR_PistolSuppressor : VDVR_Part
{
	Default { Tag "Pistol Suppressor"; Inventory.PickupMessage "You got the Pistol Suppressor!"; }
	States { Spawn: VDGM C -1; Stop; Show: VDGM A -1; Stop; Lens: VDGM B -1; Stop; }
}
