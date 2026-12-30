class VDVR_PistolBarrelComp : VDVR_Part
{
	Default { Tag "92FS Compensator"; Inventory.PickupMessage "You got the 92FS Compensator!"; }
	States { Spawn: VDYQ C -1; Stop; Show: VDYQ A -1; Stop; Lens: VDYQ B -1; Stop; }
}
