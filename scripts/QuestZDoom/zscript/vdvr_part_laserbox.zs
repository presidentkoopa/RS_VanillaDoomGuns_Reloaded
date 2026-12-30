class VDVR_LaserBox : VDVR_Part
{
	Default { Tag "Laser Box"; Inventory.PickupMessage "You got the Laser Box!"; }
	States { Spawn: VDGJ C -1; Stop; Show: VDGJ A -1; Stop; Lens: VDGJ B -1; Stop; }
}
