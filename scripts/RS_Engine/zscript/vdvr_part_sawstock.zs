class VDVR_SawStock : VDVR_Part
{
	Default { Tag "Chainsaw Muffler"; Inventory.PickupMessage "You got the Chainsaw Muffler!"; }
	States { Spawn: VDYH C -1; Stop; Show: VDYH A -1; Stop; Lens: VDYH B -1; Stop; }
}
