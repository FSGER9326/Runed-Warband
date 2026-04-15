this.bbstories_far_toss_background <- this.inherit("scripts/skills/backgrounds/barbarian_background", {
	m = {},
	function create()
	{
		this.barbarian_background.create();
		this.m.ID = "background.bbstories_far_toss";
		this.m.Name = "Far-Toss Raider";
		this.m.Icon = "ui/backgrounds/background_65.png";
	}

	function onBuildDescription()
	{
		return "%name% learned young that a killing starts before shieldwalls touch. %HeShe% judges wind, slope and fear with the same cold eye and sends iron where others only point.";
	}
});
