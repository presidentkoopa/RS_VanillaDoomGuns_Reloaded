class VDVR_ShotgunBarrelTrench : VDVR_Part
{
	Default { Tag "Shotgun Trench Barrel"; Inventory.PickupMessage "You got the Shotgun Trench Barrel!"; }
	States { Spawn: VDWT C -1; Stop; Show: VDWT A -1; Stop; Lens: VDWT B -1; Stop; }
}
