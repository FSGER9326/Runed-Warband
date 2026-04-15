this.bbstories_berserker_flurry_perk <- this.inherit("scripts/skills/skill", {
	m = {},

	function create()
	{
		this.m.ID = "perk.bbstories_berserker_flurry";
		this.m.Name = "Flurry of Red Snow";
		this.m.Description = "Rage can be spent in a sudden storm of alternating axe blows.";
		this.m.Icon = "ui/perks/perk_01.png";
		this.m.IconDisabled = "ui/perks/perk_01_sw.png";
		this.m.Type = this.Const.SkillType.Perk;
		this.m.Order = this.Const.SkillOrder.Perk;
		this.m.IsActive = false;
		this.m.IsSerialized = true;
	}

	function getTooltip()
	{
		return [
			{ id = 1, type = "title", text = this.getName() },
			{ id = 2, type = "description", text = this.getDescription() },
			{ id = 10, type = "text", icon = "ui/icons/special.png", text = "Grants [color=%skill%]Flurry of Red Snow[/color] while dual-wielding axes" }
		];
	}

	function onAdded()
	{
		if (!this.m.Container.hasSkill("effects.bbstories_berserker_rage"))
		{
			this.m.Container.add(this.new("scripts/skills/effects/bbstories_berserker_rage_effect"));
		}

		if (!this.m.Container.hasSkill("actives.bbstories_berserker_flurry"))
		{
			this.m.Container.add(this.new("scripts/skills/actives/bbstories_berserker_flurry_skill"));
		}
	}

	function onRemoved()
	{
		this.m.Container.removeByID("actives.bbstories_berserker_flurry");
		this.m.Container.removeByID("effects.bbstories_berserker_rage");
	}
});
