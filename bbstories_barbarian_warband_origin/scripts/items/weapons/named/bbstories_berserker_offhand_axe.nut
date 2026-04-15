this.bbstories_berserker_offhand_axe <- this.inherit("scripts/items/weapons/named/named_weapon", {
	m = {},

	function create()
	{
		this.named_weapon.create();
		this.m.ID = "weapon.bbstories_berserker_offhand_axe";
		this.m.Name = "Gore-Fang";
		this.m.Description = "A hooked axe carried in the off hand for the follow-up that matters.";
		this.m.IconLarge = "weapons/melee/axe_02.png";
		this.m.Icon = "weapons/melee/axe_02_70x70.png";
		this.m.ArmamentIcon = "icon_axe_02";
		this.m.WeaponType = this.Const.Items.WeaponType.Axe;
		this.m.SlotType = this.Const.ItemSlot.Offhand;
		this.m.ItemType = this.Const.Items.ItemType.Named | this.Const.Items.ItemType.Weapon | this.Const.Items.ItemType.MeleeWeapon | this.Const.Items.ItemType.OneHanded;
		this.m.AddGenericSkill = true;
		this.m.ShowArmamentIcon = true;
		this.m.Value = 3800;
		this.m.Condition = 52.0;
		this.m.ConditionMax = 52.0;
		this.m.StaminaModifier = -6;
		this.m.RegularDamage = 38;
		this.m.RegularDamageMax = 54;
		this.m.ArmorDamageMult = 0.95;
		this.m.DirectDamageMult = 0.30;
	}
});
