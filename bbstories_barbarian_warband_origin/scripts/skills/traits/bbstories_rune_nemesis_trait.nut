this.bbstories_rune_nemesis_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_nemesis";
		this.m.Name = "Nemesis Rune";
		this.m.Icon = "rune_sigils/rune_stone_4.png";
		this.m.Description = "A hunter's mark that sharpens the bearer whenever a worthy enemy stands close enough to matter.";
		this.m.Order = this.Const.SkillOrder.Trait - 2;
	}

	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/special.png", text = "While engaged in melee, gain [color=%positive%]+5[/color] Resolve and [color=%positive%]+5[/color] Melee Skill.\nIf enemy champions or minibosses are present, gain another [color=%positive%]+15[/color] Resolve." });
		return ret;
	}

	function onUpdate( _properties )
	{
		local actor = this.getContainer().getActor();
		local engaged = false;
		if (actor.isPlacedOnMap())
		{
			for (local i = 0; i < 6; ++i)
			{
				if (!actor.getTile().hasNextTile(i)) continue;
				local tile = actor.getTile().getNextTile(i);
				if (!tile.IsOccupiedByActor) continue;
				local other = tile.getEntity();
				if (other != null && other.isAlive() && other.getFaction() != actor.getFaction())
				{
					engaged = true;
					break;
				}
			}
		}
		if (engaged)
		{
			_properties.Bravery += 5;
			_properties.MeleeSkill += 5;
		}
		if (actor.isPlacedOnMap())
		{
			local enemies = this.Tactical.Entities.getInstancesOfFaction(this.Const.Faction.Enemy);
			foreach (e in enemies)
			{
				if (e != null && e.isAlive() && e.isPlacedOnMap() && e.getSprite("miniboss") != null && e.getSprite("miniboss").Visible)
				{
					_properties.Bravery += 15;
					break;
				}
			}
		}
	}
});
