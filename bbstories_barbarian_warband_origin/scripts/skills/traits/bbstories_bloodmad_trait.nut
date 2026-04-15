this.bbstories_bloodmad_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_bloodmad";
		this.m.Name = "Blood-Mad";
		this.m.Icon = "ui/traits/trait_icon_12.png";
		this.m.Description = "This character hits the edge of frenzy faster than most men reach steady focus.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}
	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/melee_skill.png", text = "[color=%positive%]+6[/color] Melee Skill" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/initiative.png", text = "[color=%positive%]+10[/color] Initiative" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/ranged_defense.png", text = "[color=%negative%]-5[/color] Ranged Defense" });
		return ret;
	}
	function onUpdate( _properties )
	{
		_properties.MeleeSkill += 6;
		_properties.Initiative += 10;
		_properties.RangedDefense -= 5;
	}
});
