class VDVR_RocketFront : VDVR_Part
{
	Default { Tag "Rocket Launcher Front Grip"; Inventory.PickupMessage "You got the Rocket Launcher Front Grip!"; }
	States { Spawn: VDH9 C -1; Stop; Show: VDH9 A -1; Stop; Lens: VDH9 B -1; Stop; }
}
