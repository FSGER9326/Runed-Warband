this.bbstories_avatar_of_ruin_trait <- this.inherit("scripts/skills/traits/character_trait", {
	m = {
		DuelBonus = 0,
		MobBonus = 0
	},

	function create()
	{
		this.character_trait.create();
		this.m.ID = "trait.bbstories_avatar_of_ruin";
		this.m.Name = "Rune-Scarred Tyrant";
		this.m.Icon = "ui/traits/trait_invictus.png";
		this.m.Description = "This war-chief carries the poise of an arena idol and the appetite of a barbarian king. Lone challengers are broken. Crowds are butchered.";
		this.m.Order = this.Const.SkillOrder.Trait - 1;
	}

	function getAdjacentEnemies()
	{
		local actor = this.getContainer() != null ? this.getContainer().getActor() : null;
		if (actor == null || !actor.isPlacedOnMap() || !("Entities" in this.Tactical) || this.Tactical.Entities == null)
		{
			return 0;
		}

		return ::Tactical.Entities.getHostileActors(actor.getFaction(), actor.getTile(), 1, true).len();
	}

	function getTooltip()
	{
		local adjacent = this.getAdjacentEnemies();
		local ret = this.character_trait.getTooltip();
		ret.push({ id = 10, type = "text", icon = "ui/icons/bravery.png", text = "[color=%positive%]+18[/color] Resolve" });
		ret.push({ id = 11, type = "text", icon = "ui/icons/health.png", text = "[color=%positive%]+12[/color] Hitpoints and [color=%positive%]+10[/color] Fatigue" });
		ret.push({ id = 12, type = "text", icon = "ui/icons/melee_skill.png", text = "[color=%positive%]+8[/color] Melee Skill and [color=%positive%]+6[/color] Melee Defense" });
		ret.push({ id = 13, type = "text", icon = "ui/icons/damage_dealt.png", text = "[color=%positive%]+5%[/color] Damage and a much higher chance to survive being struck down" });
		ret.push({ id = 14, type = "text", icon = "ui/icons/special.png", text = "Against exactly one adjacent enemy gain [color=%positive%]+6[/color] Melee Skill and [color=%positive%]+6[/color] Melee Defense" });
		ret.push({ id = 15, type = "text", icon = "ui/icons/special.png", text = "Against two or more adjacent enemies gain [color=%positive%]+10[/color] Resolve and [color=%positive%]+10%[/color] Damage" });

		if (adjacent == 1)
		{
			ret.push({ id = 16, type = "text", icon = "ui/icons/melee_defense.png", text = "Currently dueling one foe and gaining [color=%positive%]+6[/color] Melee Skill and [color=%positive%]+6[/color] Melee Defense" });
		}
		else if (adjacent >= 2)
		{
			ret.push({ id = 16, type = "text", icon = "ui/icons/damage_dealt.png", text = "Currently surrounded enough to gain [color=%positive%]+10[/color] Resolve and [color=%positive%]+10%[/color] Damage" });
		}

		return ret;
	}

	function onUpdate( _properties )
	{
		_properties.Hitpoints += 12;
		_properties.Stamina += 10;
		_properties.Bravery += 18;
		_properties.MeleeSkill += 8;
		_properties.MeleeDefense += 6;
		_properties.DamageTotalMult *= 1.05;
		_properties.SurviveWithInjuryChanceMult *= 1.75;
		_properties.Threat += 10;

		local adjacent = this.getAdjacentEnemies();
		this.m.DuelBonus = adjacent == 1 ? 6 : 0;
		this.m.MobBonus = adjacent >= 2 ? 10 : 0;

		if (this.m.DuelBonus > 0)
		{
			_properties.MeleeSkill += this.m.DuelBonus;
			_properties.MeleeDefense += this.m.DuelBonus;
		}

		if (this.m.MobBonus > 0)
		{
			_properties.Bravery += this.m.MobBonus;
			_properties.DamageTotalMult *= 1.10;
		}
	}
});
