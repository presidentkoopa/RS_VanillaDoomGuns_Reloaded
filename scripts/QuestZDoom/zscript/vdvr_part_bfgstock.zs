class VDVR_BfgStock : VDVR_Part
{
	Default { Tag "BFG Folding Arms"; Inventory.PickupMessage "You got the BFG Folding Arms!"; }
	States { Spawn: VDGB C -1; Stop; Show: VDGB A -1; Stop; Lens: VDGB B -1; Stop; }
}
