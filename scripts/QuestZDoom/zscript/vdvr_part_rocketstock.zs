class VDVR_RocketStock : VDVR_Part
{
	Default { Tag "Rocket Launcher Back Band"; Inventory.PickupMessage "You got the Rocket Launcher Back Band!"; }
	States { Spawn: VDHE C -1; Stop; Show: VDHE A -1; Stop; Lens: VDHE B -1; Stop; }
}
