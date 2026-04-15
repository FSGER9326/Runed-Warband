this.bbstories_runeking_resonance_effect <- this.inherit("scripts/skills/skill", {
	m = {
		Skills = [],
		SwingName = "Rune Sweep",
		HewName = "Rune Hew"
	},

	function create()
	{
		this.m.ID = "effects.bbstories_runeking_resonance";
		this.m.Name = "Rune-King's Resonance";
		this.m.Description = "The axe hums with a deeper rhythm. Its heavy cuts flow faster than they should, and each stroke bites harder than plain steel.";
		this.m.Icon = "skills/status_effect_83.png";
		this.m.IconMini = "status_effect_83_mini";
		this.m.Overlay = "status_effect_83_mini";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.Any;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsHidden = false;
		this.m.IsRemovedAfterBattle = false;
		this.m.Skills = [
			::Legends.Actives.getID(::Legends.Active.Chop),
			::Legends.Actives.getID(::Legends.Active.SplitMan),
			::Legends.Actives.getID(::Legends.Active.SplitShield),
			::Legends.Actives.getID(::Legends.Active.Swing)
		];
	}

	function getTooltip()
	{
		local ret = [
			{ id = 1, type = "title", text = this.getName() },
			{ id = 2, type = "description", text = this.getDescription() },
			{ id = 10, type = "text", icon = "ui/icons/action_points.png", text = "[color=%positive%]" + this.m.HewName + "[/color] costs [color=%positive%]4[/color] AP, [color=%positive%]Split Man[/color] and [color=%positive%]Split Shield[/color] cost [color=%positive%]5[/color] AP, and [color=%positive%]" + this.m.SwingName + "[/color] costs [color=%positive%]6[/color] AP" },
			{ id = 11, type = "text", icon = "ui/icons/fatigue.png", text = "The axe keeps a faster killing rhythm: [color=%positive%]" + this.m.HewName + "[/color] costs [color=%positive%]11[/color] Fatigue, [color=%positive%]Split Man[/color] costs [color=%positive%]15[/color], [color=%positive%]Split Shield[/color] costs [color=%positive%]12[/color], and [color=%positive%]" + this.m.SwingName + "[/color] costs [color=%positive%]18[/color]" },
			{ id = 12, type = "text", icon = "ui/icons/melee_skill.png", text = "Runeaxe attacks gain [color=%positive%]+3[/color] Melee Skill, or [color=%positive%]+6[/color] for the Rune-Scarred Tyrant" },
			{ id = 13, type = "text", icon = "ui/icons/special.png", text = "[color=%positive%]Bloodwake[/color] deepens direct damage, [color=%positive%]Ironvein[/color] deepens armor damage, and [color=%positive%]Reaping[/color] strengthens Split Man and " + this.m.SwingName }
		];
		return ret;
	}

	function applySkillRhythm( _skill, _apCost, _fatigueCost )
	{
		_skill.m.ActionPointCost = _apCost;
		_skill.setFatigueCost(_fatigueCost);
	}

	function onAfterUpdate( _properties )
	{
		local container = this.getContainer();
		if (container == null)
		{
			return;
		}

		local skills = container.getAllSkillsOfType(this.Const.SkillType.Active);
		foreach (skill in skills)
		{
			if (this.m.Skills.find(skill.getID()) == null)
			{
				continue;
			}

			if (skill.getID() == ::Legends.Actives.getID(::Legends.Active.Chop))
			{
				this.applySkillRhythm(skill, 4, 11);
			}
			else if (skill.getID() == ::Legends.Actives.getID(::Legends.Active.SplitShield))
			{
				this.applySkillRhythm(skill, 5, 12);
			}
			else if (skill.getID() == ::Legends.Actives.getID(::Legends.Active.Swing))
			{
				this.applySkillRhythm(skill, 6, 18);
			}
			else
			{
				this.applySkillRhythm(skill, 5, 15);
			}
		}
	}

	function onAnySkillUsed( _skill, _targetEntity, _properties )
	{
		if (_skill == null || this.m.Skills.find(_skill.getID()) == null)
		{
			return;
		}

		local actor = this.getContainer() != null ? this.getContainer().getActor() : null;
		_properties.MeleeSkill += actor != null && actor.getSkills().hasSkill("trait.bbstories_avatar_of_ruin") ? 6 : 3;

		if (actor != null && actor.getSkills().hasSkill("trait.bbstories_rune_bloodwake"))
		{
			_properties.DamageDirectAdd += 0.10;
		}

		if (actor != null && actor.getSkills().hasSkill("trait.bbstories_rune_ironvein"))
		{
			_properties.DamageArmorMult *= 1.10;
		}

		if (actor != null && actor.getSkills().hasSkill("trait.bbstories_rune_of_reaping")
			&& (_skill.getID() == ::Legends.Actives.getID(::Legends.Active.SplitMan) || _skill.getID() == ::Legends.Actives.getID(::Legends.Active.Swing)))
		{
			_properties.DamageTotalMult *= 1.08;
		}
	}
});
