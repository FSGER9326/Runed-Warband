this.bbstories_warchief_whitewolf_mantle <- this.inherit("scripts/items/legend_armor/cloak/legend_armor_white_wolf_pelt_cloak", {
	m = {},

	function create()
	{
		this.legend_armor_white_wolf_pelt_cloak.create();
		this.m.ID = "legend_armor.body.bbstories_warchief_whitewolf_mantle";
		this.m.Name = "Mantle of the Pale Howl";
		this.m.Description = "A heavy white-wolf mantle cut for a war-chief who wants every survivor to remember who led the slaughter.";
		this.m.ArmorDescription = "Includes a named mantle sewn from the hide of a great white wolf.";
		this.m.Value = 7800;
		this.m.Condition = 24;
		this.m.ConditionMax = 24;
		this.m.StaminaModifier = -1;
		this.m.ThreatModifier = 20;
	}

	function getTooltip()
	{
		local result = this.legend_armor_white_wolf_pelt_cloak.getTooltip();
		result.push({ id = 81, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs." });
		result.push({ id = 82, type = "text", icon = "ui/icons/bravery.png", text = "Gain [color=%positive%]+8[/color] Resolve." });
		result.push({ id = 83, type = "text", icon = "ui/icons/melee_defense.png", text = "Gain [color=%positive%]+4[/color] Melee Defense." });
		result.push({ id = 84, type = "text", icon = "ui/icons/special.png", text = "If worn by a dread warchief or avatar, gain even more [color=%positive%]Threat[/color] and [color=%positive%]+5%[/color] total damage." });
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({ id = 81, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs." });
		_result.push({ id = 82, type = "text", icon = "ui/icons/bravery.png", text = "[color=%positive%]+8[/color] Resolve" });
		_result.push({ id = 83, type = "text", icon = "ui/icons/melee_defense.png", text = "[color=%positive%]+4[/color] Melee Defense" });
		_result.push({ id = 84, type = "text", icon = "ui/icons/special.png", text = "Adds more Threat and [color=%positive%]+5%[/color] total damage for a dread warchief or avatar" });
	}

	function onUpdateProperties( _properties )
	{
		this.legend_armor_white_wolf_pelt_cloak.onUpdateProperties(_properties);
		_properties.IsAffectedByRain = false;
		_properties.Bravery += 8;
		_properties.MeleeDefense += 4;

		local actor = this.getContainer() == null ? null : this.getContainer().getActor();
		if (actor != null && !actor.isNull() && (actor.getSkills().hasSkill("trait.bbstories_dread_warchief") || actor.getSkills().hasSkill("trait.bbstories_avatar_of_ruin")))
		{
			_properties.Threat += 6;
			_properties.DamageTotalMult *= 1.05;
		}
	}
});
