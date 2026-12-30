class VDVR_RocketStockQuiver : VDVR_Part
{
	Default { Tag "Rocket Launcher Two More Rockets"; Inventory.PickupMessage "You got the Rocket Launcher Two More Rockets!"; }
	States { Spawn: VDHH C -1; Stop; Show: VDHH A -1; Stop; Lens: VDHH B -1; Stop; }
}
