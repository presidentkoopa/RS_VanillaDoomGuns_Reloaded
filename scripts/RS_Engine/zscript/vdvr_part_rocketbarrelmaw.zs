class VDVR_RocketBarrelMaw : VDVR_Part
{
	Default { Tag "Rocket Launcher Maw"; Inventory.PickupMessage "You got the Rocket Launcher Maw!"; }
	States { Spawn: VDH6 C -1; Stop; Show: VDH6 A -1; Stop; Lens: VDH6 B -1; Stop; }
}
