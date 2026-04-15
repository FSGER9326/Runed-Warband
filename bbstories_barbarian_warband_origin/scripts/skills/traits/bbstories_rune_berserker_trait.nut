this.bbstories_rune_berserker_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = { KillSpent = false },
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_rune_berserker";
		this.m.Name = "Rune of the Berserker";
		this.m.Icon = "rune_sigils/rune_stone_4.png";
		this.m.Description = "A ruinous war-rune that turns stacked marks and fresh slaughter into breath, blood and renewed frenzy.";
		this.m.Order = this.Const.SkillOrder.Trait - 2;
	}

	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/health.png", text = "Recover [color=%positive%]+1[/color] Hitpoints per turn for each active soul rune." });
		ret.push({ id = 11, type = "text", icon = "ui/icons/fatigue.png", text = "Once per turn, killing an opponent lowers current Fatigue by [color=%positive%]5[/color]." });
		ret.push({ id = 12, type = "text", icon = "ui/icons/special.png", text = "Threshold to receive injuries improved by [color=%positive%]20%[/color]." });
		return ret;
	}

	function onCombatStarted()
	{
		this.m.KillSpent = false;
	}

	function onTurnStart()
	{
		local actor = this.getContainer().getActor();
		local count = 0;
		foreach (s in this.getContainer().m.Skills)
		{
			if (s != null && s.getID().find("trait.bbstories_rune_") == 0)
			{
				++count;
			}
		}
		if (count > 0)
		{
			actor.setHitpoints(this.Math.min(actor.getHitpointsMax(), actor.getHitpoints() + count));
			actor.setDirty(true);
		}
		this.m.KillSpent = false;
	}

	function onTargetKilled( _targetEntity, _skill )
	{
		if (this.m.KillSpent) return;
		local actor = this.getContainer().getActor();
		actor.setFatigue(this.Math.max(0, actor.getFatigue() - 5));
		actor.setDirty(true);
		this.m.KillSpent = true;
	}

	function onUpdate( _properties )
	{
		_properties.ThresholdToReceiveInjuryMult *= 1.20;
	}
});
