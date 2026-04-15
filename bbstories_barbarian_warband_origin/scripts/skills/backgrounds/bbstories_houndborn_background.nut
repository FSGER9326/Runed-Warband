this.bbstories_houndborn_background <- this.inherit("scripts/skills/backgrounds/barbarian_background", {
	m = {},
	function create()
	{
		this.barbarian_background.create();
		this.m.ID = "background.bbstories_houndborn";
		this.m.Name = "Hound-Born Raider";
		this.m.Icon = "ui/backgrounds/background_65.png";
	}

	function onBuildDescription()
	{
		return "%name% runs with the warhounds, not behind them. %HeShe% knows how to loose a beast into panic and how to follow that panic with an axe before it fades.";
	}
});
