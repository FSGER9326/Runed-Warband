this.bbstories_dark_vala_mantle <- this.inherit("scripts/items/legend_armor/cloak/legend_armor_white_wolf_pelt_cloak", {
	m = {},

	function create()
	{
		this.legend_armor_white_wolf_pelt_cloak.create();
		this.m.ID = "legend_armor_upgrade.cloak.bbstories_dark_vala_mantle";
		this.m.Name = "Oathsmoke Mantle";
		this.m.Description = "A dark mantle of wolf fur and soot-black cords worn by a seer who has traded one doom for another.";
		this.m.ArmorDescription = "Includes a dark mantle that sharpens omen-work and hard-weather movement.";
		this.m.Value = 4800;
		this.m.Condition = 18;
		this.m.ConditionMax = 18;
		this.m.StaminaModifier = -1;
		this.m.ThreatModifier = 8;
	}

	function getTooltip()
	{
		local result = this.legend_armor_white_wolf_pelt_cloak.getTooltip();
		result.push({ id = 81, type = "text", icon = "ui/icons/bravery.png", text = "Gain [color=%positive%]+8[/color] Resolve." });
		result.push({ id = 82, type = "text", icon = "ui/icons/initiative.png", text = "Gain [color=%positive%]+10[/color] Initiative." });
		result.push({ id = 83, type = "text", icon = "ui/icons/fatigue.png", text = "Gain [color=%positive%]+6[/color] Fatigue." });
		result.push({ id = 84, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs." });
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({ id = 81, type = "text", icon = "ui/icons/bravery.png", text = "[color=%positive%]+8[/color] Resolve" });
		_result.push({ id = 82, type = "text", icon = "ui/icons/initiative.png", text = "[color=%positive%]+10[/color] Initiative" });
		_result.push({ id = 83, type = "text", icon = "ui/icons/fatigue.png", text = "[color=%positive%]+6[/color] Fatigue" });
		_result.push({ id = 84, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs" });
	}

	function onUpdateProperties( _properties )
	{
		this.legend_armor_white_wolf_pelt_cloak.onUpdateProperties(_properties);
		_properties.Bravery += 8;
		_properties.Initiative += 10;
		_properties.Stamina += 6;
		_properties.IsAffectedByRain = false;
	}
});
