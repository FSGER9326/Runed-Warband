this.bbstories_northern_storm_wind_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {
		FreeStepsSpent = 0,
		LastX = -999,
		LastY = -999
	},

	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_northern_storm_wind";
		this.m.Name = "Northern Storm-Wind";
		this.m.Icon = "ui/traits/trait_icon_63.png";
		this.m.Description = "This raider knows how to hit the first doorway in a line before the enemy has properly decided where the real danger is.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}

	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/initiative.png", text = "[color=%positive%]+6[/color] Initiative" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/special.png", text = "On the first round, the first [color=%positive%]3[/color] tiles moved cost no Action Points or Fatigue" });
		return ret;
	}

	function resetStormWind()
	{
		this.m.FreeStepsSpent = 0;
		this.m.LastX = -999;
		this.m.LastY = -999;
	}

	function onAdded()
	{
		this.resetStormWind();
	}

	function onCombatStarted()
	{
		this.resetStormWind();
	}

	function onCombatFinished()
	{
		this.resetStormWind();
	}

	function onNewRound()
	{
		if (this.Time.getRound() > 1)
		{
			this.m.FreeStepsSpent = 3;
		}
	}

	function onUpdate( _properties )
	{
		_properties.Initiative += 6;

		local actor = this.getContainer() != null ? this.getContainer().getActor() : null;
		if (actor == null || this.Time.getRound() != 1 || this.m.FreeStepsSpent >= 3 || !actor.m.IsMoving)
		{
			return;
		}

		local tile = actor.getTile();
		if (tile == null)
		{
			return;
		}

		if (tile.SquareCoords.X == this.m.LastX && tile.SquareCoords.Y == this.m.LastY)
		{
			return;
		}

		this.m.LastX = tile.SquareCoords.X;
		this.m.LastY = tile.SquareCoords.Y;
		++this.m.FreeStepsSpent;

		local apRefund = this.Math.max(0, this.Math.floor(actor.getActionPointCosts()[tile.Type] * _properties.MovementAPCostMult));
		local fatRefund = this.Math.max(0, this.Math.floor(actor.getFatigueCosts()[tile.Type] * _properties.MovementFatigueCostMult));
		actor.setActionPoints(this.Math.min(actor.getActionPointsMax(), actor.getActionPoints() + apRefund));
		actor.setFatigue(this.Math.max(0, actor.getFatigue() - fatRefund));
	}
});
