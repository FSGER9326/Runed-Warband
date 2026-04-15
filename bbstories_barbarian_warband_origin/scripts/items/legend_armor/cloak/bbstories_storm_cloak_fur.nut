this.bbstories_storm_cloak_fur <- this.inherit("scripts/items/legend_armor/cloak/legend_direwolf_pelt_cloak", {
	m = {},
	function create()
	{
		this.legend_direwolf_pelt_cloak.create();
		this.m.ID = "legend_armor_upgrade.cloak.bbstories_storm_fur";
		this.m.Name = "Stormcrow Pelt Mantle";
		this.m.Description = "A light direwolf mantle cut down for skirmishers who want foul weather, loose ground and circling footwork to work in their favor.";
		this.m.ArmorDescription = "Includes a light direwolf mantle cut for fast-moving skirmishers.";
		this.m.Value = 1400;
		this.m.Condition = 12;
		this.m.ConditionMax = 12;
		this.m.StaminaModifier = 0;
		this.m.ThreatModifier = 4;
	}

	function getTooltip()
	{
		local result = this.legend_direwolf_pelt_cloak.getTooltip();
		result.push({ id = 81, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs." });
		result.push({ id = 82, type = "text", icon = "ui/icons/initiative.png", text = "Gain [color=%positive%]+8[/color] Initiative." });
		result.push({ id = 83, type = "text", icon = "ui/icons/ranged_defense.png", text = "Gain [color=%positive%]+3[/color] Ranged Defense." });
		result.push({ id = 84, type = "text", icon = "ui/icons/ranged_skill.png", text = "Gain [color=%positive%]+4[/color] Ranged Skill while specialized in throwing." });
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({ id = 81, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs." });
		_result.push({ id = 82, type = "text", icon = "ui/icons/initiative.png", text = "[color=%positive%]+8[/color] Initiative" });
		_result.push({ id = 83, type = "text", icon = "ui/icons/ranged_defense.png", text = "[color=%positive%]+3[/color] Ranged Defense" });
		_result.push({ id = 84, type = "text", icon = "ui/icons/ranged_skill.png", text = "[color=%positive%]+4[/color] Ranged Skill when specialized in throwing" });
	}

	function onUpdateProperties( _properties )
	{
		this.legend_direwolf_pelt_cloak.onUpdateProperties(_properties);
		_properties.IsAffectedByRain = false;
		_properties.Initiative += 8;
		_properties.RangedDefense += 3;
		if (_properties.IsSpecializedInThrowing)
		{
			_properties.RangedSkill += 4;
		}
	}
});
