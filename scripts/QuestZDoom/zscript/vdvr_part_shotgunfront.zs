class VDVR_ShotgunFront : VDVR_Part
{
	Default { Tag "Shotgun Pump"; Inventory.PickupMessage "You got the Shotgun Pump!"; }
	States { Spawn: VDWV C -1; Stop; Show: VDWV A -1; Stop; Lens: VDWV B -1; Stop; }
}
