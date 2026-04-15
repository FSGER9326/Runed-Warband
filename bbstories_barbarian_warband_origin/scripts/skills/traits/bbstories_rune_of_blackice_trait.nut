this.bbstories_rune_of_blackice_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_of_blackice";
		this.m.Name = "Rune of Black Ice";
		this.m.Icon = "skills/status_effect_68.png";
		this.m.Description = "A cold rune of dread and stillness that makes the bearer stand like lake ice before a doomed charge.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}

	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/bravery.png", text = "[color=%positive%]+5[/color] Resolve" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/melee_defense.png", text = "[color=%positive%]+3[/color] Melee Defense" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/special.png", text = "Greatly increases [color=%positive%]Threat[/color] and grants immunity to harsh weather debuffs" });
		return ret;
	}

	function onUpdate( _properties )
	{
		_properties.Bravery += 5;
		_properties.MeleeDefense += 3;
		_properties.Threat += 10;
		_properties.IsAffectedByRain = false;
	}
});
