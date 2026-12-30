class VDVR_FistFrontVolts : VDVR_Part
{
	Default { Tag "Knuckles Prongs"; Inventory.PickupMessage "You got the Knuckles Prongs!"; }
	States { Spawn: VDY5 C -1; Stop; Show: VDY5 A -1; Stop; Lens: VDY5 B -1; Stop; }
}
