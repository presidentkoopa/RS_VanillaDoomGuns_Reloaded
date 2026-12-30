class VDVR_SawBarrel : VDVR_Part
{
	Default { Tag "Chainsaw Bar"; Inventory.PickupMessage "You got the Chainsaw Bar!"; }
	States { Spawn: VDY8 C -1; Stop; Show: VDY8 A -1; Stop; Lens: VDY8 B -1; Stop; }
}
