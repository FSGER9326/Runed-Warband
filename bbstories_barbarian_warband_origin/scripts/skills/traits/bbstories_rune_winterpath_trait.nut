this.bbstories_rune_winterpath_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_winterpath";
		this.m.Name = "Rune of the Winter Path";
		this.m.Icon = "rune_sigils/rune_stone_7.png";
		this.m.Description = "The marked one moves through sleet, muck and bad ground with the calm of long practice.";
		this.m.Order = this.Const.SkillOrder.Trait - 2;
	}
	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/initiative.png", text = "[color=%positive%]+10[/color] Initiative" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs and gains [color=%positive%]+10[/color] Melee Defense on the first round" });
		return ret;
	}
	function onCombatStarted()
	{
		this.getContainer().getActor().getFlags().set("BBStoriesWinterPathFresh", true);
	}
	function onTurnEnd()
	{
		this.getContainer().getActor().getFlags().remove("BBStoriesWinterPathFresh");
	}
	function onUpdate( _properties )
	{
		_properties.IsAffectedByRain = false;
		_properties.Initiative += 10;
		if (this.getContainer().getActor().getFlags().has("BBStoriesWinterPathFresh"))
		{
			_properties.MeleeDefense += 10;
		}
	}
});
