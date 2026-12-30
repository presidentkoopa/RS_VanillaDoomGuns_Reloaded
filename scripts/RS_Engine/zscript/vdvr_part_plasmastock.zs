class VDVR_PlasmaStock : VDVR_Part
{
	Default { Tag "Plasma Rifle Cover"; Inventory.PickupMessage "You got the Plasma Rifle Cover!"; }
	States { Spawn: VDHU C -1; Stop; Show: VDHU A -1; Stop; Lens: VDHU B -1; Stop; }
}
