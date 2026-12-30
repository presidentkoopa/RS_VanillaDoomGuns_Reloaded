class VDVR_RocketBarrel : VDVR_Part
{
	Default { Tag "Rocket Launcher Tube"; Inventory.PickupMessage "You got the Rocket Launcher Tube!"; }
	States { Spawn: VDH3 C -1; Stop; Show: VDH3 A -1; Stop; Lens: VDH3 B -1; Stop; }
}
