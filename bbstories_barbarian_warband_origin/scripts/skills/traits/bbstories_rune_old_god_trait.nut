this.bbstories_rune_old_god_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_old_god";
		this.m.Name = "Rune of the Old God";
		this.m.Icon = "rune_sigils/rune_stone_2.png";
		this.m.Description = "A blasphemous mark that deadens fear and keeps the bearer walking toward the next sacrifice without hesitation.";
		this.m.Order = this.Const.SkillOrder.Trait - 2;
	}

	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/special.png", text = "[color=%positive%]+3[/color] Fatigue recovery per turn.\nNo morale checks from losing hitpoints, allies fleeing or allies dying." });
		return ret;
	}

	function onUpdate( _properties )
	{
		_properties.FatigueRecoveryRate += 3;
		_properties.IsAffectedByLosingHitpoints = false;
		_properties.IsAffectedByFleeingAllies = false;
		_properties.IsAffectedByDyingAllies = false;
	}
});
