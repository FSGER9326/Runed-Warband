this.bbstories_stone_sinew_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_stone_sinew";
		this.m.Name = "Stone-Sinew";
		this.m.Icon = "ui/traits/trait_icon_42.png";
		this.m.Description = "This character has been hammered into hardness by cold, labor and too many battles survived standing.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}
	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/health.png", text = "[color=%positive%]+10[/color] Hitpoints" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/fatigue.png", text = "[color=%positive%]+10[/color] Fatigue" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/melee_defense.png", text = "[color=%positive%]+3[/color] Melee Defense" });
		return ret;
	}
	function onUpdate( _properties )
	{
		_properties.Hitpoints += 10;
		_properties.Stamina += 10;
		_properties.MeleeDefense += 3;
	}
});
