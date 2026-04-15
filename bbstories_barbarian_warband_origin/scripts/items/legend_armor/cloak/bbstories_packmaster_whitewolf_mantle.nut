this.bbstories_packmaster_whitewolf_mantle <- this.inherit("scripts/items/legend_armor/cloak/legend_armor_white_wolf_pelt_cloak", {
	m = {},

	function create()
	{
		this.legend_armor_white_wolf_pelt_cloak.create();
		this.m.ID = "legend_armor.body.bbstories_packmaster_whitewolf_mantle";
		this.m.Name = "Packmaster Whitewolf Mantle";
		this.m.Description = "A white-wolf mantle cut for handlers who run close to the pack and let beastwork shape the whole fight.";
		this.m.ArmorDescription = "Includes a white-wolf mantle tailored for a beastmaster and pack runner.";
		this.m.Value = 5200;
		this.m.Condition = 22;
		this.m.ConditionMax = 22;
		this.m.StaminaModifier = -1;
		this.m.ThreatModifier = 13;
	}

	function hasPackAnimal()
	{
		local actor = this.getContainer() == null ? null : this.getContainer().getActor();
		if (actor == null || actor.isNull())
		{
			return false;
		}

		local acc = actor.getItems().getItemAtSlot(this.Const.ItemSlot.Accessory);
		if (acc == null)
		{
			return false;
		}

		local id = acc.getID();
		return id == "accessory.legend_warhound"
			|| id == "accessory.legend_warwolf"
			|| id == "accessory.legend_white_warwolf"
			|| id == "accessory.bbstories_packalpha_white_wolf";
	}

	function getTooltip()
	{
		local result = this.legend_armor_white_wolf_pelt_cloak.getTooltip();
		result.push({ id = 81, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs." });
		result.push({ id = 82, type = "text", icon = "ui/icons/initiative.png", text = "Gain [color=%positive%]+6[/color] Initiative." });
		result.push({ id = 83, type = "text", icon = "ui/icons/bravery.png", text = "Gain [color=%positive%]+4[/color] Resolve." });
		result.push({ id = 84, type = "text", icon = "ui/icons/special.png", text = "While handling a hound or wolf gain [color=%positive%]+3[/color] Melee Defense and [color=%positive%]+2[/color] Melee Skill." });
		return result;
	}

	function onArmorTooltip( _result )
	{
		_result.push({ id = 81, type = "text", icon = "ui/icons/special.png", text = "Immune to harsh weather debuffs." });
		_result.push({ id = 82, type = "text", icon = "ui/icons/initiative.png", text = "[color=%positive%]+6[/color] Initiative" });
		_result.push({ id = 83, type = "text", icon = "ui/icons/bravery.png", text = "[color=%positive%]+4[/color] Resolve" });
		_result.push({ id = 84, type = "text", icon = "ui/icons/special.png", text = "[color=%positive%]+3[/color] Melee Defense and [color=%positive%]+2[/color] Melee Skill while handling a hound or wolf" });
	}

	function onUpdateProperties( _properties )
	{
		this.legend_armor_white_wolf_pelt_cloak.onUpdateProperties(_properties);
		_properties.IsAffectedByRain = false;
		_properties.Initiative += 6;
		_properties.Bravery += 4;

		if (this.hasPackAnimal())
		{
			_properties.MeleeDefense += 3;
			_properties.MeleeSkill += 2;
		}
	}
});
