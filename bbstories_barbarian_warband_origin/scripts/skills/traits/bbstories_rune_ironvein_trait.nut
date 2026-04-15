this.bbstories_rune_ironvein_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_ironvein";
		this.m.Name = "Rune of Ironvein";
		this.m.Icon = "skills/status_effect_83.png";
		this.m.Description = "This rune answers to hard labor and harder impacts, driving iron deep and making every hit feel heavier.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}
	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/fatigue.png", text = "[color=%positive%]+10[/color] Fatigue" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/melee_skill.png", text = "Gain [color=%positive%]+3[/color] Melee Skill when specialized in axes or hammers" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/special.png", text = "Deal [color=%positive%]+15%[/color] armor damage" });
		return ret;
	}
	function onUpdate( _properties )
	{
		_properties.Stamina += 10;
		if (_properties.IsSpecializedInAxes || _properties.IsSpecializedInHammers)
		{
			_properties.MeleeSkill += 3;
		}
		_properties.DamageArmorMult *= 1.15;
	}
});
