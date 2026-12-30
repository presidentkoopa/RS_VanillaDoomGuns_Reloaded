class VDVR_UacPistolSightHorns : VDVR_Part
{
	Default { Tag "Pistol Horned Sight"; Inventory.PickupMessage "You got the Pistol Horned Sight!"; }
	States { Spawn: VDWN C -1; Stop; Show: VDWN A -1; Stop; Lens: VDWN B -1; Stop; }
}
