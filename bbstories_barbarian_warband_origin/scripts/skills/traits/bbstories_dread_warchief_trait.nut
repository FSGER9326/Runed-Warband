this.bbstories_dread_warchief_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_dread_warchief";
		this.m.Name = "Dread of the North";
		this.m.Icon = "ui/traits/trait_icon_54.png";
		this.m.Description = "This character has led enough raids that fear reaches the enemy before the first impact does.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}
	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/bravery.png", text = "[color=%positive%]+12[/color] Resolve" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/special.png", text = "Greatly increases [color=%positive%]Threat[/color], sapping the Resolve of adjacent enemies" });
		return ret;
	}
	function onUpdate( _properties )
	{
		_properties.Bravery += 12;
		_properties.Threat += 8;
	}
});
