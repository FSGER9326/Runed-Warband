this.bbstories_berserker_main_axe <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},

	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.bbstories_berserker_main_axe";
		this.m.Name = "Red-Maw";
		this.m.Description = "A named hatchet ground to bite fast, not fair.";
		this.m.IconLarge = "weapons/melee/axe_03.png";
		this.m.Icon = "weapons/melee/axe_03_70x70.png";
		this.m.ArmamentIcon = "icon_axe_03";
		this.m.WeaponType = this.Const.Items.WeaponType.Axe;
		this.m.SlotType = this.Const.ItemSlot.Mainhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.OneHanded;
		this.m.AddGenericSkill = true;
		this.m.ShowArmamentIcon = true;
		this.m.Value = 4200;
		this.m.Condition = 56.0;
		this.m.ConditionMax = 56.0;
		this.m.StaminaModifier = -8;
		this.m.RegularDamage = 42;
		this.m.RegularDamageMax = 60;
		this.m.ArmorDamageMult = 1.05;
		this.m.DirectDamageMult = 0.35;
	}
});
