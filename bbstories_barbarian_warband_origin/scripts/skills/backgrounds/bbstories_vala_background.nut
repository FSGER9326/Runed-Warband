this.bbstories_vala_background <- this.inherit("scripts/skills/backgrounds/legend_vala_background", {
	m = {},
	function create()
	{
		this.legend_vala_background.create();
		this.m.ID = "background.bbstories_vala";
		this.m.Name = "Ash-Vala";
		this.m.Icon = "ui/backgrounds/background_wildwoman_01.png";
	}

	function onBuildDescription()
	{
		return "%name% is no village hedge-witch. %HeShe% reads omens in thaw-water, wolf lungs and the smoke of burned halls. %HeShe% came to the warband to survive, then stayed because the south promised richer ruin.";
	}
});
