this.bbstories_rune_unpassage_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_unpassage";
		this.m.Name = "Unpassage Rune";
		this.m.Icon = "rune_sigils/rune_stone_2.png";
		this.m.Description = "The mark bites deep and teaches a simple lesson: once the line closes, nothing should pass without paying in blood.";
		this.m.Order = this.Const.SkillOrder.Trait - 2;
	}

	function isEngaged()
	{
		local actor = this.getContainer() != null ? this.getContainer().getActor() : null;
		if (actor == null || !actor.isPlacedOnMap())
		{
			return false;
		}

		for (local i = 0; i < 6; ++i)
		{
			if (!actor.getTile().hasNextTile(i))
			{
				continue;
			}

			local tile = actor.getTile().getNextTile(i);
			if (!tile.IsOccupiedByActor)
			{
				continue;
			}

			local other = tile.getEntity();
			if (other != null && other.isAlive() && other.getFaction() != actor.getFaction())
			{
				return true;
			}
		}

		return false;
	}

	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/melee_defense.png", text = "[color=%positive%]+4[/color] Melee Defense" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/special.png", text = "Greatly increases [color=%positive%]Threat[/color], making the bearer harder to ignore in close quarters" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/bravery.png", text = "While adjacent to enemies gain [color=%positive%]+6[/color] Resolve" });
		ret.push({ id = 13, type = "text", icon = "ui/icons/health.png", text = "Recovers [color=%positive%]10[/color] Hitpoints after each battle" });
		return ret;
	}

	function onUpdate( _properties )
	{
		_properties.MeleeDefense += 4;
		_properties.Threat += 10;
		if (this.isEngaged())
		{
			_properties.Bravery += 6;
		}
	}
});
