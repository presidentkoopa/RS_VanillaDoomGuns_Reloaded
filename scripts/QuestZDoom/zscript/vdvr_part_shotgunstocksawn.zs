class VDVR_ShotgunStockSawn : VDVR_Part
{
	Default { Tag "Shotgun Sawn Off"; Inventory.PickupMessage "You got the Shotgun Sawn Off!"; }
	States { Spawn: VDI2 C -1; Stop; Show: VDI2 A -1; Stop; Lens: VDI2 B -1; Stop; }
}
