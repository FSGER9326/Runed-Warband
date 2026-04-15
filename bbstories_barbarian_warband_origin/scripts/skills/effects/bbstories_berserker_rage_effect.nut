this.bbstories_berserker_rage_effect <- this.inherit("scripts/skills/skill", {
	m = {
		Rage = 0
	},

	function create()
	{
		this.m.ID = "effects.bbstories_berserker_rage";
		this.m.Name = "Ruin-Rage";
		this.m.Description = "The berserker is building toward a killing storm. Once enough rage is gathered, it can be spent in a burst of alternating axe blows.";
		this.m.Icon = "ui/perks/berserker_rage_circle.png";
		this.m.IconMini = "status_effect_34_mini";
		this.m.Overlay = "status_effect_34";
		this.m.Type = this.Const.SkillType.StatusEffect;
		this.m.Order = this.Const.SkillOrder.Any;
		this.m.IsActive = false;
		this.m.IsStacking = false;
		this.m.IsRemovedAfterBattle = false;
	}

	function getName()
	{
		return this.m.Rage <= 1 ? this.m.Name : this.m.Name + " (x" + this.m.Rage + ")";
	}

	function getTooltip()
	{
		return [
			{ id = 1, type = "title", text = this.getName() },
			{ id = 2, type = "description", text = this.getDescription() },
			{ id = 10, type = "text", icon = "ui/icons/damage_dealt.png", text = "Gain [color=%positive%]+" + this.m.Rage + "%[/color] Damage" },
			{ id = 11, type = "text", icon = "ui/icons/melee_skill.png", text = "Gain [color=%positive%]+" + this.Math.min(6, this.m.Rage) + "[/color] Melee Skill" },
			{ id = 12, type = "text", icon = "ui/icons/special.png", text = "At [color=%positive%]6[/color] Rage, [color=%positive%]Flurry of Red Snow[/color] becomes usable" }
		];
	}

	function getRage()
	{
		return this.m.Rage;
	}

	function addRage( _amount )
	{
		if (_amount <= 0)
		{
			return;
		}

		this.m.Rage = this.Math.min(6, this.m.Rage + _amount);
	}

	function consumeRage()
	{
		this.m.Rage = 0;
	}

	function isValidMeleeAttack( _skill )
	{
		if (_skill == null || !_skill.isAttack() || !_skill.isType(this.Const.SkillType.Active))
		{
			return false;
		}

		local item = _skill.getItem();
		return item != null && item.isItemType(this.Const.Items.ItemType.MeleeWeapon);
	}

	function onUpdate( _properties )
	{
		this.m.IsHidden = this.m.Rage == 0;
		_properties.DamageTotalMult *= 1.0 + this.m.Rage * 0.01;
		_properties.MeleeSkill += this.Math.min(6, this.m.Rage);
	}

	function onTargetHit( _skill, _targetEntity, _bodyPart, _damageInflictedHitpoints, _damageInflictedArmor )
	{
		if (!this.isValidMeleeAttack(_skill))
		{
			return;
		}

		if (_damageInflictedHitpoints <= 0 && _damageInflictedArmor <= 0)
		{
			return;
		}

		this.addRage(1);
	}

	function onTargetKilled( _targetEntity, _skill )
	{
		if (!this.isValidMeleeAttack(_skill))
		{
			return;
		}

		this.addRage(2);
	}

	function onCombatStarted()
	{
		this.m.Rage = 0;
	}

	function onCombatFinished()
	{
		this.m.Rage = 0;
	}
});
