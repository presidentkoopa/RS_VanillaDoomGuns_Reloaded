class VDVR_PistolSight : VDVR_Part
{
	Default { Tag "92FS Sight"; Inventory.PickupMessage "You got the 92FS Sight!"; }
	States { Spawn: VDW1 C -1; Stop; Show: VDW1 A -1; Stop; Lens: VDW1 B -1; Stop; }
}
