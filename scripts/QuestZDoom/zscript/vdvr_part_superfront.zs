class VDVR_SuperFront : VDVR_Part
{
	Default { Tag "Super Shotgun Front End"; Inventory.PickupMessage "You got the Super Shotgun Front End!"; }
	States { Spawn: VDIC C -1; Stop; Show: VDIC A -1; Stop; Lens: VDIC B -1; Stop; }
}
