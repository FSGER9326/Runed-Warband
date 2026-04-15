this.bbstories_berserker_flurry_skill <- this.inherit("scripts/skills/skill", {
	m = {},

	function create()
	{
		this.m.ID = "actives.bbstories_berserker_flurry";
		this.m.Name = "Flurry of Red Snow";
		this.m.Description = "Spend accumulated rage to batter one adjacent target under a three-stroke storm of alternating axes.";
		this.m.Icon = "skills/legend_double_swing.png";
		this.m.IconDisabled = "skills/legend_double_swing_sw.png";
		this.m.Overlay = "legend_double_swing";
		this.m.SoundOnUse = [
			"sounds/combat/swing_01.wav",
			"sounds/combat/swing_02.wav",
			"sounds/combat/swing_03.wav"
		];
		this.m.Type = this.Const.SkillType.Active;
		this.m.Order = this.Const.SkillOrder.BeforeLast;
		this.m.IsSerialized = false;
		this.m.IsActive = true;
		this.m.IsTargeted = true;
		this.m.IsStacking = false;
		this.m.IsAttack = true;
		this.m.IsWeaponSkill = false;
		this.m.ActionPointCost = 4;
		this.m.FatigueCost = 25;
		this.m.MinRange = 1;
		this.m.MaxRange = 1;
		this.m.DirectDamageMult = 0.2;
	}

	function hasDualAxes()
	{
		local actor = this.getContainer() == null ? null : this.getContainer().getActor();
		if (actor == null)
		{
			return false;
		}

		local items = actor.getItems();
		local mh = items.getItemAtSlot(this.Const.ItemSlot.Mainhand);
		local oh = items.getItemAtSlot(this.Const.ItemSlot.Offhand);
		return mh != null && oh != null
			&& mh.isItemType(this.Const.Items.ItemType.Weapon)
			&& oh.isItemType(this.Const.Items.ItemType.Weapon)
			&& mh.isWeaponType(this.Const.Items.WeaponType.Axe)
			&& oh.isWeaponType(this.Const.Items.WeaponType.Axe);
	}

	function getRageEffect()
	{
		return this.getContainer() != null ? this.getContainer().getSkillByID("effects.bbstories_berserker_rage") : null;
	}

	function isUsable()
	{
		if (!this.skill.isUsable() || !this.hasDualAxes())
		{
			return false;
		}

		local rage = this.getRageEffect();
		return rage != null && rage.getRage() >= 6;
	}

	function getTooltip()
	{
		local ret = this.skill.getDefaultUtilityTooltip();
		ret.push({ id = 7, type = "text", icon = "ui/icons/action_points.png", text = this.getCostString() });
		ret.push({ id = 8, type = "text", icon = "ui/icons/special.png", text = "Requires dual-wielded axes and [color=%positive%]6[/color] Rage" });
		ret.push({ id = 9, type = "text", icon = "ui/icons/special.png", text = "Delivers [color=%positive%]3[/color] alternating axe strikes against one adjacent target and consumes all Rage" });
		return ret;
	}

	function onUse( _user, _targetTile )
	{
		if (!_targetTile.IsOccupiedByActor)
		{
			return false;
		}

		local target = _targetTile.getEntity();
		if (target == null || !target.isAttackable())
		{
			return false;
		}

		local items = _user.getItems();
		local mh = items.getItemAtSlot(this.Const.ItemSlot.Mainhand);
		local oh = items.getItemAtSlot(this.Const.ItemSlot.Offhand);
		local mhSkill = ::Legends.Weapons.findPrimaryAttackSkill(_user, mh);
		local ohSkill = ::Legends.Weapons.findPrimaryAttackSkill(_user, oh);
		if (mhSkill == null || ohSkill == null)
		{
			return false;
		}

		local dualWield = _user.getSkills().getSkillByID(::Legends.Effects.getID(::Legends.Effect.LegendDualWield));
		if (dualWield != null && "IsExecutingOffhand" in dualWield.m)
		{
			dualWield.m.IsExecutingOffhand = true;
		}

		this.spawnAttackEffect(_targetTile, this.Const.Tactical.AttackEffectSwing);
		local success = false;
		local sequence = [mhSkill, ohSkill, mhSkill];
		foreach (skill in sequence)
		{
			if (::Legends.S.isEntityNullOrDead(_user, target))
			{
				break;
			}
			success = skill.attackEntity(_user, target) || success;
		}

		if (dualWield != null && "IsExecutingOffhand" in dualWield.m)
		{
			dualWield.m.IsExecutingOffhand = false;
		}

		local rage = this.getRageEffect();
		if (rage != null)
		{
			rage.consumeRage();
		}

		return success;
	}
});
