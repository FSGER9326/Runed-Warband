this.bbstories_rune_threshold_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_threshold";
		this.m.Name = "Rune of the Threshold";
		this.m.Icon = "rune_sigils/rune_stone_1.png";
		this.m.Description = "Stand in the threshold between death and the next kill, and refuse the first hand that tries to drag you through.";
		this.m.Order = this.Const.SkillOrder.Trait - 2;
	}

	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/health.png", text = "[color=%positive%]+8[/color] Hitpoints" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/special.png", text = "Greatly increases the chance to survive being struck down" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/melee_defense.png", text = "While below half hitpoints gain [color=%positive%]+5[/color] Melee Defense, [color=%positive%]+5[/color] Ranged Defense and [color=%positive%]+6[/color] Resolve" });
		return ret;
	}

	function onUpdate( _properties )
	{
		local actor = this.getContainer() != null ? this.getContainer().getActor() : null;
		_properties.Hitpoints += 8;
		_properties.SurviveWithInjuryChanceMult *= 1.50;

		if (actor != null && actor.getHitpoints() * 2 <= actor.getHitpointsMax())
		{
			_properties.MeleeDefense += 5;
			_properties.RangedDefense += 5;
			_properties.Bravery += 6;
		}
	}
});
