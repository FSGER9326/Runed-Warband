this.bbstories_storm_hardened_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_storm_hardened";
		this.m.Name = "Storm-Hardened";
		this.m.Icon = "ui/traits/trait_icon_80.png";
		this.m.Description = "This character has marched too long through sleet, freezing rain and rotten ground to let weather break stride or nerve.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}

	function getTooltip()
	{
		return [
			{ id = 1, type = "title", text = this.getName() },
			{ id = 2, type = "description", text = this.getDescription() },
			{ id = 10, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs." },
			{ id = 11, type = "text", icon = "ui/icons/initiative.png", text = "Gain [color=%positive%]+4[/color] Initiative." }
		];
	}

	function onUpdate( _properties )
	{
		_properties.IsAffectedByRain = false;
		_properties.Initiative += 4;
	}
});
