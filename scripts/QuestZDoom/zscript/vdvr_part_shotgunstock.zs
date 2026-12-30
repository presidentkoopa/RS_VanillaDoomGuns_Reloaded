class VDVR_ShotgunStock : VDVR_Part
{
	Default { Tag "Shotgun Stock"; Inventory.PickupMessage "You got the Shotgun Stock!"; }
	States { Spawn: VDI0 C -1; Stop; Show: VDI0 A -1; Stop; Lens: VDI0 B -1; Stop; }
}
