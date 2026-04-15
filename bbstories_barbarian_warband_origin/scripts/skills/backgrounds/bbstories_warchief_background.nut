this.bbstories_warchief_background <- this.inherit("scripts/skills/backgrounds/barbarian_background", {
	m = {},
	function create()
	{
		this.barbarian_background.create();
		this.m.ID = "background.bbstories_warchief";
		this.m.Name = "War-Chief";
		this.m.Icon = "ui/backgrounds/background_65.png";
		this.m.HiringCost = 0;
		this.m.DailyCost = 0;
	}

	function onBuildDescription()
	{
		return "%name% did not inherit command. %HeShe% took it, held it and kept it through winters that buried weaker men. Smoke, oath-breaking and the ring of rune-cut iron follow %himher% south.";
	}
});
