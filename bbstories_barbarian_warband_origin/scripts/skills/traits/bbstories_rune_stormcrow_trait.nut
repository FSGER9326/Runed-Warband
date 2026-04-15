this.bbstories_rune_stormcrow_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_stormcrow";
		this.m.Name = "Rune of the Stormcrow";
		this.m.Icon = "rune_sigils/rune_stone_6.png";
		this.m.Description = "Thrown iron seems to ride the bad wind and find the panic-soft seam in a line.";
		this.m.Order = this.Const.SkillOrder.Trait - 2;
	}
	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/ranged_skill.png", text = "[color=%positive%]+6[/color] Ranged Skill" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/initiative.png", text = "[color=%positive%]+8[/color] Initiative" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/vision.png", text = "Qualifies throwing skills for [color=%positive%]+1[/color] maximum range" });
		ret.push({ id = 13, type = "text", icon = "ui/icons/special.png", text = "The range bonus does [color=%negative%]not[/color] stack past [color=%positive%]+1[/color] with Far-Toss" });
		return ret;
	}
	function onUpdate( _properties )
	{
		_properties.RangedSkill += 6;
		_properties.Initiative += 8;
	}
});
