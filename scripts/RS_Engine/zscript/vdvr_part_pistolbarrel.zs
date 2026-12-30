class VDVR_PistolBarrel : VDVR_Part
{
	Default { Tag "92FS Barrel"; Inventory.PickupMessage "You got the 92FS Barrel!"; }
	States { Spawn: VDYO C -1; Stop; Show: VDYO A -1; Stop; Lens: VDYO B -1; Stop; }
}
