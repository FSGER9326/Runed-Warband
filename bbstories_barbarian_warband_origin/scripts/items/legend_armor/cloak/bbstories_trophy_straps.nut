this.bbstories_trophy_straps <- this.inherit("scripts/items/legend_armor/cloak/legend_direwolf_pelt_cloak", {
	m = {},
	function create()
	{
		this.legend_direwolf_pelt_cloak.create();
		this.m.ID = "legend_armor.body.bbstories_trophy_straps";
		this.m.Name = "Tyrant's Trophy Mantle";
		this.m.Description = "A direwolf pelt mantle weighted with fingers, teeth and oath-tokens taken from the dead so every man facing it remembers what sort of warband has arrived.";
		this.m.ArmorDescription = "Includes a direwolf mantle hung with grisly trophies that unnerve close foes.";
		this.m.Value = 3600;
		this.m.Condition = 18;
		this.m.ConditionMax = 18;
		this.m.StaminaModifier = -2;
		this.m.ThreatModifier = 18;
	}

	function getTooltip()
	{
		local result = this.legend_direwolf_pelt_cloak.getTooltip();
		result.push({ id = 81, type = "text", icon = "ui/icons/bravery.png", text = "Gain [color=%positive%]+4[/color] Resolve." });
		result.push({ id = 82, type = "text", icon = "ui/icons/special.png", text = "Greatly increases [color=%positive%]Threat[/color], sapping the Resolve of adjacent enemies." });
		result.push({ id = 83, type = "text", icon = "ui/icons/melee_skill.png", text = "Hammers and maces gain [color=%positive%]+4[/color] Melee Skill." });
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({ id = 81, type = "text", icon = "ui/icons/bravery.png", text = "[color=%positive%]+4[/color] Resolve" });
		_result.push({ id = 82, type = "text", icon = "ui/icons/special.png", text = "Greatly increases Threat against adjacent enemies" });
		_result.push({ id = 83, type = "text", icon = "ui/icons/melee_skill.png", text = "[color=%positive%]+4[/color] Melee Skill with hammers and maces" });
	}

	function onUpdateProperties( _properties )
	{
		this.legend_direwolf_pelt_cloak.onUpdateProperties(_properties);
		_properties.Bravery += 4;
		_properties.Threat += 8;
		if (_properties.IsSpecializedInHammers || _properties.IsSpecializedInMaces)
		{
			_properties.MeleeSkill += 4;
		}
	}
});
