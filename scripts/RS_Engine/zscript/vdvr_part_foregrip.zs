class VDVR_Foregrip : VDVR_Part
{
	Default { Tag "Foregrip"; Inventory.PickupMessage "You got the Foregrip!"; }
	States { Spawn: VDGK C -1; Stop; Show: VDGK A -1; Stop; Lens: VDGK B -1; Stop; }
}
