class VDVR_SuperBarrel : VDVR_Part
{
	Default { Tag "Super Shotgun Barrels"; Inventory.PickupMessage "You got the Super Shotgun Barrels!"; }
	States { Spawn: VDI6 C -1; Stop; Show: VDI6 A -1; Stop; Lens: VDI6 B -1; Stop; }
}
