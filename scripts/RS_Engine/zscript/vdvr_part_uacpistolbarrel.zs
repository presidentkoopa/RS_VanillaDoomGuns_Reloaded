class VDVR_UacPistolBarrel : VDVR_Part
{
	Default { Tag "Pistol Barrel"; Inventory.PickupMessage "You got the Pistol Barrel!"; }
	States { Spawn: VDW7 C -1; Stop; Show: VDW7 A -1; Stop; Lens: VDW7 B -1; Stop; }
}
