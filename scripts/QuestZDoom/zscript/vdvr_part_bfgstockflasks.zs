class VDVR_BfgStockFlasks : VDVR_Part
{
	Default { Tag "BFG Flasks"; Inventory.PickupMessage "You got the BFG Flasks!"; }
	States { Spawn: VDGF C -1; Stop; Show: VDGF A -1; Stop; Lens: VDGF B -1; Stop; }
}
