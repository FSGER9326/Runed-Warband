this.bbstories_rune_iceblood_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_iceblood";
		this.m.Name = "Rune of Iceblood";
		this.m.Icon = "skills/status_effect_68.png";
		this.m.Description = "The bearer keeps nerve and footing the way deep winter ice keeps its shape under weight and hammering.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}
	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/melee_defense.png", text = "[color=%positive%]+4[/color] Melee Defense" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/ranged_defense.png", text = "[color=%positive%]+4[/color] Ranged Defense" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/initiative.png", text = "[color=%positive%]+8[/color] Initiative" });
		ret.push({ id = 13, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs" });
		return ret;
	}
	function onUpdate( _properties )
	{
		_properties.MeleeDefense += 4;
		_properties.RangedDefense += 4;
		_properties.Initiative += 8;
		_properties.IsAffectedByRain = false;
	}
});
