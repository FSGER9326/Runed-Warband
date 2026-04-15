this.bbstories_rune_of_reaping_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_of_reaping";
		this.m.Name = "Rune of Reaping";
		this.m.Icon = "skills/status_effect_79.png";
		this.m.Description = "A killing-rune carved to keep broad strokes moving through flesh and armor without hesitation.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}

	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/damage_dealt.png", text = "[color=%positive%]+10%[/color] Damage" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/regular_damage.png", text = "[color=%positive%]+10%[/color] Armor Damage" });
		return ret;
	}

	function onUpdate( _properties )
	{
		_properties.DamageTotalMult *= 1.1;
		_properties.DamageArmorMult *= 1.1;
	}
});
