class VDVR_PistolDot : VDVR_Part
{
	Default { Tag "Pistol Dot"; Inventory.PickupMessage "You got the Pistol Dot!"; }
	States { Spawn: VDGI C -1; Stop; Show: VDGI A -1; Stop; Lens: VDGI B -1; Stop; }
}
