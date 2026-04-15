this.bbstories_runeforged_smith_background <- this.inherit("scripts/skills/backgrounds/legend_runesmith_background", {
	m = {},
	function create()
	{
		this.legend_runesmith_background.create();
		this.m.ID = "background.bbstories_runeforged_smith";
		this.m.Name = "Rune-Forged Smith";
		this.m.Icon = "ui/backgrounds/background_wizard_3.png";
		this.m.Modifiers.Crafting = this.Const.LegendMod.ResourceModifiers.Crafting[3];
		this.m.Modifiers.Repair = this.Const.LegendMod.ResourceModifiers.Repair[3];
		this.m.Modifiers.Enchanting = 1.25;
	}

	function onBuildDescription()
	{
		return "%name% cuts runes into iron, bone and memory. In camp, %heshe% keeps the forge hot. In battle, the same hammer that shapes wargear caves in ribs and helmets.";
	}
});
