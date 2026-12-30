class VDVR_ChaingunMagCrate : VDVR_Part
{
	Default { Tag "Chaingun Belt Crate"; Inventory.PickupMessage "You got the Chaingun Belt Crate!"; }
	States { Spawn: VDH2 C -1; Stop; Show: VDH2 A -1; Stop; Lens: VDH2 B -1; Stop; }
}
