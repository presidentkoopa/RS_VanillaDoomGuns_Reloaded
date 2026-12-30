class VDVR_SuperBarrelShort : VDVR_Part
{
	Default { Tag "Super Shotgun Short Barrels"; Inventory.PickupMessage "You got the Super Shotgun Short Barrels!"; }
	States { Spawn: VDI8 C -1; Stop; Show: VDI8 A -1; Stop; Lens: VDI8 B -1; Stop; }
}
