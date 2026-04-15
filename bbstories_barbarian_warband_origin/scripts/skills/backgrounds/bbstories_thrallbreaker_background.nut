this.bbstories_thrallbreaker_background <- this.inherit("scripts/skills/backgrounds/slave_barbarian_background", {
	m = {},
	function create()
	{
		this.slave_barbarian_background.create();
		this.m.ID = "background.bbstories_thrallbreaker";
		this.m.Name = "Thrall-Breaker";
		this.m.Icon = "ui/backgrounds/background_63.png";
	}

	function onBuildDescription()
	{
		return "%name% wore iron once. Now %heshe% makes others wear it. A long memory for chains has left %himher% humorless, hard and brutally patient in a fight.";
	}
});
