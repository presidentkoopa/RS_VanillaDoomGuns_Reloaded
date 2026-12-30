class VDVR_UacPistolStock : VDVR_Part
{
	Default { Tag "Pistol Heel"; Inventory.PickupMessage "You got the Pistol Heel!"; }
	States { Spawn: VDWG C -1; Stop; Show: VDWG A -1; Stop; Lens: VDWG B -1; Stop; }
}
