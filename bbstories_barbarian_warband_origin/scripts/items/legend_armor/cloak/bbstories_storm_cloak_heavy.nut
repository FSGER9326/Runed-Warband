this.bbstories_storm_cloak_heavy <- this.inherit("scripts/items/legend_armor/cloak/legend_armor_white_wolf_pelt_cloak", {
	m = {},
	function create()
	{
		this.legend_armor_white_wolf_pelt_cloak.create();
		this.m.ID = "legend_armor_upgrade.cloak.bbstories_storm_heavy";
		this.m.Name = "Ironhowl Rune Mantle";
		this.m.Description = "A heavy white-wolf mantle studded with iron rings and rune-cut bone, meant for front-rank killers who refuse to bend to rotten weather or fear.";
		this.m.ArmorDescription = "Includes a rune-cut white-wolf mantle built for hard northern frontliners.";
		this.m.Value = 4200;
		this.m.Condition = 20;
		this.m.ConditionMax = 20;
		this.m.StaminaModifier = -2;
		this.m.ThreatModifier = 10;
	}

	function getTooltip()
	{
		local result = this.legend_armor_white_wolf_pelt_cloak.getTooltip();
		result.push({ id = 81, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs." });
		result.push({ id = 82, type = "text", icon = "ui/icons/bravery.png", text = "Gain [color=%positive%]+6[/color] Resolve." });
		result.push({ id = 83, type = "text", icon = "ui/icons/fatigue.png", text = "Gain [color=%positive%]+6[/color] Fatigue." });
		result.push({ id = 84, type = "text", icon = "ui/icons/regular_damage.png", text = "Axes and hammers gain [color=%positive%]+10%[/color] Armor Damage." });
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({ id = 81, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs." });
		_result.push({ id = 82, type = "text", icon = "ui/icons/bravery.png", text = "[color=%positive%]+6[/color] Resolve" });
		_result.push({ id = 83, type = "text", icon = "ui/icons/fatigue.png", text = "[color=%positive%]+6[/color] Fatigue" });
		_result.push({ id = 84, type = "text", icon = "ui/icons/regular_damage.png", text = "[color=%positive%]+10%[/color] Armor Damage with axes and hammers" });
	}

	function onUpdateProperties( _properties )
	{
		this.legend_armor_white_wolf_pelt_cloak.onUpdateProperties(_properties);
		_properties.IsAffectedByRain = false;
		_properties.Bravery += 6;
		_properties.Stamina += 6;
		if (_properties.IsSpecializedInAxes || _properties.IsSpecializedInHammers)
		{
			_properties.DamageArmorMult *= 1.10;
		}
	}
});
