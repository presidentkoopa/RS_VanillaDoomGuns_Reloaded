class VDVR_UacPistolSight : VDVR_Part
{
	Default { Tag "Pistol Sight"; Inventory.PickupMessage "You got the Pistol Sight!"; }
	States { Spawn: VDWK C -1; Stop; Show: VDWK A -1; Stop; Lens: VDWK B -1; Stop; }
}
