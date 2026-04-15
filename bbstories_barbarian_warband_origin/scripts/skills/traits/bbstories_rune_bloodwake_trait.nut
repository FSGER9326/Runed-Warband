this.bbstories_rune_bloodwake_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_bloodwake";
		this.m.Name = "Rune of Bloodwake";
		this.m.Icon = "skills/status_effect_79.png";
		this.m.Description = "The bearer seems to wake fully only when steel is already biting and the air tastes of opened flesh.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}
	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/melee_skill.png", text = "[color=%positive%]+4[/color] Melee Skill" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/bravery.png", text = "[color=%positive%]+6[/color] Resolve" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/health.png", text = "[color=%positive%]+6[/color] Hitpoints" });
		ret.push({ id = 13, type = "text", icon = "ui/icons/regular_damage.png", text = "[color=%positive%]+5%[/color] Direct Damage" });
		return ret;
	}
	function onUpdate( _properties )
	{
		_properties.MeleeSkill += 4;
		_properties.Bravery += 6;
		_properties.Hitpoints += 6;
		_properties.DamageDirectAdd += 0.05;
	}
});
