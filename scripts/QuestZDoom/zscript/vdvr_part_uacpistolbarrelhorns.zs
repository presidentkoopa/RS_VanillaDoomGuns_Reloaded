class VDVR_UacPistolBarrelHorns : VDVR_Part
{
	Default { Tag "Pistol Horns"; Inventory.PickupMessage "You got the Pistol Horns!"; }
	States { Spawn: VDWB C -1; Stop; Show: VDWB A -1; Stop; Lens: VDWB B -1; Stop; }
}
