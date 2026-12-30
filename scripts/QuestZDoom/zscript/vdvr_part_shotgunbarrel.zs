class VDVR_ShotgunBarrel : VDVR_Part
{
	Default { Tag "Shotgun Barrel"; Inventory.PickupMessage "You got the Shotgun Barrel!"; }
	States { Spawn: VDWQ C -1; Stop; Show: VDWQ A -1; Stop; Lens: VDWQ B -1; Stop; }
}
