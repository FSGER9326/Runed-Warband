::BBStoriesBWRP.HooksMod.hook("scripts/scenarios/world/bbstories_barbarian_warband_scenario", function(q) {
	q.bbstories_bwPatchHasSkill <- function(_bro, _id)
	{
		return _bro != null && _bro.getSkills() != null && _bro.getSkills().hasSkill(_id);
	}

	q.bbstories_bwPatchLevelTo <- function(_bro, _targetLevel)
	{
		if (_bro == null || _bro.getLevel() >= _targetLevel)
		{
			return;
		}

		local targetXPIndex = this.Math.max(0, _targetLevel - 1);
		local xpNeeded = this.Const.LevelXP[targetXPIndex] - _bro.getXP();
		if (xpNeeded > 0)
		{
			_bro.addXP(xpNeeded);
			_bro.updateLevel();
		}
	}

	q.bbstories_bwPatchImproveAvatar <- function(_bro)
	{
		if (_bro == null)
		{
			return;
		}

		this.bbstories_bwPatchLevelTo(_bro, 18);
		_bro.setVeteranPerks(5);

		local b = _bro.getBaseProperties();
		b.Hitpoints += 12;
		b.Bravery += 10;
		b.Stamina += 10;
		b.MeleeSkill += 8;
		b.MeleeDefense += 6;
		b.Initiative += 6;

		::Legends.Perks.grant(_bro, ::Legends.Perk.Colossus);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Gifted);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SteelBrow);
		::Legends.Perks.grant(_bro, ::Legends.Perk.ReachAdvantage);
		::Legends.Perks.grant(_bro, ::Legends.Perk.KillingFrenzy);
		::Legends.Perks.grant(_bro, ::Legends.Perk.BattleFlow);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Berserk);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecAxe);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Fearsome);
		::Legends.Perks.grant(_bro, ::Legends.Perk.HeadHunter);

		if (!this.bbstories_bwPatchHasSkill(_bro, "trait.bbstories_avatar_of_ruin"))
		{
			_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_avatar_of_ruin_trait"));
		}
		if (!this.bbstories_bwPatchHasSkill(_bro, "trait.bbstories_rune_of_reaping"))
		{
			_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_rune_of_reaping_trait"));
		}
		if (!this.bbstories_bwPatchHasSkill(_bro, "trait.bbstories_rune_of_blackice"))
		{
			_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_rune_of_blackice_trait"));
		}

		local items = _bro.getItems();
		items.equip(this.Const.World.Common.pickHelmet([
			[1, ::Legends.Helmet.Barbarian.closed_scrap_metal_helmet],
			[1, ::Legends.Helmet.Barbarian.barbarian_ritual_helmet]
		]));
		_bro.getSkills().update();
	}

	q.onSpawnAssets = @(__original) function()
	{
		__original();

		local bros = this.World.getPlayerRoster().getAll();
		local avatar = null;
		foreach (bro in bros)
		{
			if (bro.getFlags().get("IsPlayerCharacter"))
			{
				avatar = bro;
				break;
			}
		}

		if (avatar == null)
		{
			foreach (bro in bros)
			{
				if (bro.getName().find("Rune-Father") != null)
				{
					avatar = bro;
					break;
				}
			}
		}

		this.bbstories_bwPatchImproveAvatar(avatar);
	}
});
