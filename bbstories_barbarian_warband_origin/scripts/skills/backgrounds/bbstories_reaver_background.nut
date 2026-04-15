this.bbstories_reaver_background <- this.inherit("scripts/skills/backgrounds/barbarian_background", {
	m = {},
	function create()
	{
		this.barbarian_background.create();
		this.m.ID = "background.bbstories_reaver";
		this.m.Name = "Reaver";
		this.m.Icon = "ui/backgrounds/background_65.png";
	}

	function onBuildDescription()
	{
		return "%name% is not noble-born, chosen or mystic. %HeShe% is the hard middle of a real raiding band: quick to loot, quick to kill and quick to move when the horn sounds.";
	}
});
