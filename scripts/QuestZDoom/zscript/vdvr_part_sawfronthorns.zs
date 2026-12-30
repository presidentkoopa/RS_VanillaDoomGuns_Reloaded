class VDVR_SawFrontHorns : VDVR_Part
{
	Default { Tag "Chainsaw Horns"; Inventory.PickupMessage "You got the Chainsaw Horns!"; }
	States { Spawn: VDYG C -1; Stop; Show: VDYG A -1; Stop; Lens: VDYG B -1; Stop; }
}
