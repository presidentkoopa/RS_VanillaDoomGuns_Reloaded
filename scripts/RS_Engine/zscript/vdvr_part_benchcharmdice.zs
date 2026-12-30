class VDVR_BenchCharmDice : VDVR_Part
{
	Default { Tag "Bone Dice"; Inventory.PickupMessage "You got the Bone Dice!"; }
	States { Spawn: VDGY C -1; Stop; Show: VDGY A -1; Stop; Lens: VDGY B -1; Stop; }
}
