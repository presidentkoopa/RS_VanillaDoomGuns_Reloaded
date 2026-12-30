class VDVR_Holo : VDVR_Part
{
	Default { Tag "Holographic Sight"; Inventory.PickupMessage "You got the Holographic Sight!"; }
	States { Spawn: VDGG C -1; Stop; Show: VDGG A -1; Stop; Lens: VDGG B -1; Stop; }
}
