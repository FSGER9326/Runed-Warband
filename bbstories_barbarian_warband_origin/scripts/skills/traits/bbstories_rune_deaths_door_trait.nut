this.bbstories_rune_deaths_door_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_deaths_door";
		this.m.Name = "Death's Door Rune";
		this.m.Icon = "rune_sigils/rune_stone_3.png";
		this.m.Description = "A threshold rune for killers who only grow clearer once blood loss and pain strip the last caution away.";
		this.m.Order = this.Const.SkillOrder.Trait - 2;
	}

	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/special.png", text = "Deal [color=%positive%]+15%[/color] damage if below [color=%positive%]75%[/color] hitpoints.\nWhile wounded, gain [color=%positive%]+4[/color] Resolve and [color=%positive%]+6[/color] Initiative." });
		return ret;
	}

	function onUpdate( _properties )
	{
		local actor = this.getContainer().getActor();
		if (actor.getHitpoints() < actor.getHitpointsMax())
		{
			_properties.Bravery += 4;
			_properties.Initiative += 6;
		}
		if (actor.getHitpoints() * 4 <= actor.getHitpointsMax() * 3)
		{
			_properties.DamageTotalMult *= 1.15;
		}
	}
});
