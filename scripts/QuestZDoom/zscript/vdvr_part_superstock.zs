class VDVR_SuperStock : VDVR_Part
{
	Default { Tag "Super Shotgun Stock"; Inventory.PickupMessage "You got the Super Shotgun Stock!"; }
	States { Spawn: VDIH C -1; Stop; Show: VDIH A -1; Stop; Lens: VDIH B -1; Stop; }
}
