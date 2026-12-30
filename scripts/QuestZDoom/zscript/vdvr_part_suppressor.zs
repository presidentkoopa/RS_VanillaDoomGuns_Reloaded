class VDVR_Suppressor : VDVR_Part
{
	Default { Tag "Rifle Suppressor"; Inventory.PickupMessage "You got the Rifle Suppressor!"; }
	States { Spawn: VDGL C -1; Stop; Show: VDGL A -1; Stop; Lens: VDGL B -1; Stop; }
}
