class VDVR_PistolStock : VDVR_Part
{
	Default { Tag "92FS Heel"; Inventory.PickupMessage "You got the 92FS Heel!"; }
	States { Spawn: VDYX C -1; Stop; Show: VDYX A -1; Stop; Lens: VDYX B -1; Stop; }
}
