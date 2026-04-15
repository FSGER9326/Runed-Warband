::BBStoriesBWRP.HooksMod.hook("scripts/skills/actives/throw_javelin", function(q) {
	q.bbstories_getThrowBonusState <- function()
	{
		local container = this.getContainer();
		local hasFarToss = container != null && container.hasSkill("trait.bbstories_far_toss");
		local hasStormcrow = container != null && container.hasSkill("trait.bbstories_rune_stormcrow");

		return {
			HasFarToss = hasFarToss,
			HasStormcrow = hasStormcrow,
			BonusRange = hasFarToss || hasStormcrow ? 1 : 0
		};
	}

	q.bbstories_applyThrowBonuses <- function(_properties)
	{
		local state = this.bbstories_getThrowBonusState();
		if (this.m.Item != null && "getRangeMax" in this.m.Item)
		{
			this.m.MaxRange = this.m.Item.getRangeMax() + state.BonusRange;
		}

		if (!("BBStoriesBaseFatigueCost" in this.m))
		{
			this.m.BBStoriesBaseFatigueCost <- this.getFatigueCostRaw();
		}

		local fatigueCost = this.m.BBStoriesBaseFatigueCost - (state.HasFarToss ? 2 : 0);
		this.setFatigueCost(this.Math.max(8, fatigueCost));
	}

	q.getTooltip = @(__original) function()
	{
		local tooltip = __original();
		local state = this.bbstories_getThrowBonusState();

		if (state.BonusRange > 0)
		{
			local text = state.HasFarToss && state.HasStormcrow
				? "Maximum range increased by [color=%positive%]+1[/color]. Far-Toss and Stormcrow do not stack past that."
				: "Maximum range increased by [color=%positive%]+1[/color].";
			tooltip.push({ id = 70, type = "text", icon = "ui/icons/vision.png", text = text });
		}

		if (state.HasFarToss)
		{
			tooltip.push({ id = 71, type = "text", icon = "ui/icons/fatigue.png", text = "Far-Toss lowers Fatigue cost by [color=%positive%]2[/color]." });
		}

		return tooltip;
	}

	q.onAfterUpdate = @(__original) function(_properties)
	{
		__original(_properties);
		this.bbstories_applyThrowBonuses(_properties);
	}
});
