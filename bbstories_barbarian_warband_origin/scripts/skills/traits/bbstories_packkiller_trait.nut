this.bbstories_packkiller_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {},
	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_packkiller";
		this.m.Name = "Pack-Alpha";
		this.m.Icon = "ui/traits/trait_icon_07.png";
		this.m.Description = "This character has spent years running with hunters, dogs and wolves until pursuit itself became a craft.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}

	function hasPackAnimal()
	{
		local actor = this.getContainer() != null ? this.getContainer().getActor() : null;
		if (actor == null)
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
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/melee_skill.png", text = "[color=%positive%]+5[/color] Melee Skill" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/initiative.png", text = "[color=%positive%]+10[/color] Initiative" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/bravery.png", text = "While handling a hound or wolf gain [color=%positive%]+6[/color] Resolve and [color=%positive%]+4[/color] Melee Defense" });
		ret.push({ id = 13, type = "text", icon = "ui/icons/special.png", text = "Dog-handling training adds another [color=%positive%]+2[/color] Melee Skill" });
		return ret;
	}
	function onUpdate( _properties )
	{
		_properties.MeleeSkill += 5;
		_properties.Initiative += 10;

		local actor = this.getContainer() != null ? this.getContainer().getActor() : null;
		if (actor != null && actor.getSkills().hasPerk(::Legends.Perk.LegendDogHandling))
		{
			_properties.MeleeSkill += 2;
		}

		if (this.hasPackAnimal())
		{
			_properties.Bravery += 6;
			_properties.MeleeDefense += 4;
		}
	}
});
