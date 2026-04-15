this.bbstories_winter_reaver_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {
		Fresh = false
	},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_winter_reaver";
		this.m.Name = "Winter-Reaver";
		this.m.Icon = "ui/traits/trait_icon_80.png";
		this.m.Description = "This character fights like a raider hitting the first open doorway: fast, cruel and eager to widen the first panic.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}
	function getTooltip()
	{
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/bravery.png", text = "[color=%positive%]+5[/color] Resolve" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/initiative.png", text = "[color=%positive%]+12[/color] Initiative" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/special.png", text = "On the first round gain [color=%positive%]+4[/color] Melee Skill and [color=%positive%]+10%[/color] Damage" });
		return ret;
	}

	function onCombatStarted()
	{
		this.m.Fresh = true;
		local actor = this.getContainer() != null ? this.getContainer().getActor() : null;
		if (actor != null)
		{
			actor.getFlags().set("BBStoriesWinterReaverFresh", true);
		}
	}

	function onTurnEnd()
	{
		this.m.Fresh = false;
		local actor = this.getContainer() != null ? this.getContainer().getActor() : null;
		if (actor != null)
		{
			actor.getFlags().remove("BBStoriesWinterReaverFresh");
		}
	}

	function onUpdate( _properties )
	{
		_properties.Bravery += 5;
		_properties.Initiative += 12;

		local actor = this.getContainer() != null ? this.getContainer().getActor() : null;
		if (actor != null && actor.getFlags().has("BBStoriesWinterReaverFresh"))
		{
			_properties.MeleeSkill += 4;
			_properties.DamageTotalMult *= 1.10;
		}
	}
});
