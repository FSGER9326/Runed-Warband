this.bbstories_rune_crafter_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_crafter";
		this.m.Name = "Rune-Cutter";
		this.m.Icon = "ui/traits/trait_icon_57.png";
		this.m.Description = "This character works iron and sigil with the same grim patience. Hammers in these hands find weak plate and split it wide.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}
	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/melee_skill.png", text = "[color=%positive%]+4[/color] Melee Skill when using hammers" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/regular_damage.png", text = "[color=%positive%]+10%[/color] Armor Damage" });
		return ret;
	}
	function onUpdate( _properties )
	{
		if (_properties.IsSpecializedInHammers) _properties.MeleeSkill += 4;
		_properties.DamageArmorMult += 0.1;
	}
});
