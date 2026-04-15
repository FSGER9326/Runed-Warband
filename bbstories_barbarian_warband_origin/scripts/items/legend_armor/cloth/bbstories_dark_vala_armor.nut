this.bbstories_dark_vala_armor <- this.inherit("scripts/items/legend_armor/cloth/legend_armor_vala_dress", {
	m = {},

	function create()
	{
		this.legend_armor_vala_dress.create();
		this.m.ID = "legend_armor.body.bbstories_dark_vala_armor";
		this.m.Name = "Ash-Vala Vestments";
		this.m.Description = "Dark northern vala vestments lined for hard weather, smoke, and a firelit oath no one in the company will forget.";
		this.m.Value = 4200;
		this.m.Condition = 70;
		this.m.ConditionMax = 70;
		this.m.StaminaModifier = -4;
	}
});
