class VDVR_RedDot : VDVR_Part
{
	Default { Tag "Open Red Dot"; Inventory.PickupMessage "You got the Open Red Dot!"; }
	States { Spawn: VDGH C -1; Stop; Show: VDGH A -1; Stop; Lens: VDGH B -1; Stop; }
}
