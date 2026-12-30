// THE CLAWED ONE, for the other hand, and only there: its own rounds, its own trigger and its own reload. The Dual button takes it out.
class VDVR_UacPistolTwin : VDVR_UacPistol
{
	Default
	{
		Weapon.SlotNumber -1;
		Weapon.SelectionOrder 9998;
		+WEAPON.OFFHANDWEAPON +WEAPON.NOAUTOSWITCHTO +WEAPON.CHEATNOTWEAPON +INVENTORY.UNDROPPABLE
	}
	override void Fit() { Super.Fit(); side = 1; twinKind = 'None'; mainKind = 'VDVR_Pistol'; }
}
