this.bbstories_dark_vala_staff <- this.inherit("scripts/items/weapons/named/legend_named_staff_vala", {
	m = {},

	function create()
	{
		this.legend_named_staff_vala.create();
		this.m.ID = "weapon.bbstories_dark_vala_staff";
		this.m.Name = "Ashsong Staff";
		this.m.Description = "A frost-black vala staff cut with ash-runes and old blood lines. It was not made for mercy.";
		this.m.Value = 12000;
		this.m.Condition = 130.0;
		this.m.ConditionMax = 130.0;
		this.m.StaminaModifier = -3;
		this.m.RegularDamage = 52;
		this.m.RegularDamageMax = 64;
		this.m.ArmorDamageMult = 0.75;
		this.m.DirectDamageMult = 0.45;
	}
});
