class VDVR_SawBarrelHell : VDVR_Part
{
	Default { Tag "Chainsaw Split Bar"; Inventory.PickupMessage "You got the Chainsaw Split Bar!"; }
	States { Spawn: VDYB C -1; Stop; Show: VDYB A -1; Stop; Lens: VDYB B -1; Stop; }
}
