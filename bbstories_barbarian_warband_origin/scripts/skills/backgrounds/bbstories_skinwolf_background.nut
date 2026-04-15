this.bbstories_skinwolf_background <- this.inherit("scripts/skills/backgrounds/legend_berserker_background", {
	m = {},
	function create()
	{
		this.legend_berserker_background.create();
		this.m.ID = "background.bbstories_skinwolf";
		this.m.Name = "Skin-Wolf Berserker";
		this.m.Icon = "ui/backgrounds/background_63.png";
	}

	function onBuildDescription()
	{
		return "%name% goes to war half-naked not from poverty, but conviction. %HeShe% trusts scar tissue, speed and frenzy more than iron, and the dead have rarely proven %himher% wrong.";
	}
});
