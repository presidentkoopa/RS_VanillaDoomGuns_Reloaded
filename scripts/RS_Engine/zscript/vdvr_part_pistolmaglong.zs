class VDVR_PistolMagLong : VDVR_Part
{
	Default { Tag "92FS Long Magazine"; Inventory.PickupMessage "You got the 92FS Long Magazine!"; }
	States { Spawn: VDW5 C -1; Stop; Show: VDW5 A -1; Stop; Lens: VDW5 B -1; Stop; }
}
