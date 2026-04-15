::BBStoriesBWRP.HooksMod.hook("scripts/scenarios/world/bbstories_barbarian_warband_scenario", function(q) {
	q.bbstories_rpRoll <- function(_min, _max)
	{
		return _max <= _min ? _min : this.Math.rand(_min, _max);
	}

	q.bbstories_rpCopyArray <- function(_arr)
	{
		local ret = [];
		foreach (entry in _arr)
		{
			ret.push(entry);
		}
		return ret;
	}

	q.bbstories_rpTakeRandom <- function(_arr)
	{
		local idx = this.Math.rand(0, _arr.len() - 1);
		local ret = _arr[idx];
		_arr.remove(idx);
		return ret;
	}

	q.bbstories_rpCountGrantedPerks <- function(_bro)
	{
		local count = 0;
		foreach (skill in _bro.getSkills().m.Skills)
		{
			if (skill != null && skill.isType(this.Const.SkillType.Perk) && !skill.isHidden())
			{
				++count;
			}
		}
		return count;
	}

	q.bbstories_rpGrantTraitConst <- function(_bro, _trait)
	{
		if (!::Legends.Traits.has(_bro, _trait))
		{
			::Legends.Traits.grant(_bro, _trait);
		}
	}

	q.bbstories_rpGrantTraitPool <- function(_bro, _pool, _count)
	{
		local choices = this.bbstories_rpCopyArray(_pool);
		while (_count > 0 && choices.len() != 0)
		{
			this.bbstories_rpGrantTraitConst(_bro, this.bbstories_rpTakeRandom(choices));
			--_count;
		}
	}

	q.bbstories_rpAddScriptSkill <- function(_bro, _script)
	{
		local skill = ::new(_script);
		if (!_bro.getSkills().hasSkill(skill.getID()))
		{
			_bro.getSkills().add(skill);
		}
	}

	q.bbstories_rpGrantPerk <- function(_bro, _perk)
	{
		if (::Legends.Perks.has(_bro, _perk))
		{
			return false;
		}

		::Legends.Perks.grant(_bro, _perk);
		_bro.m.PerkPointsSpent = this.Math.max(_bro.m.PerkPointsSpent, this.bbstories_rpCountGrantedPerks(_bro));
		return true;
	}

	q.bbstories_rpGrantPerkPool <- function(_bro, _perks)
	{
		foreach (perk in _perks)
		{
			this.bbstories_rpGrantPerk(_bro, perk);
		}
	}

	q.bbstories_rpFillPerkFloor <- function(_bro, _corePerks, _optionalPerks, _bonusMin = 0, _bonusMax = 0)
	{
		local target = _bro.getLevel() + this.bbstories_rpRoll(_bonusMin, _bonusMax);
		this.bbstories_rpGrantPerkPool(_bro, _corePerks);
		local pool = this.bbstories_rpCopyArray(_optionalPerks);

		while (this.bbstories_rpCountGrantedPerks(_bro) < target && pool.len() != 0)
		{
			this.bbstories_rpGrantPerk(_bro, this.bbstories_rpTakeRandom(pool));
		}

		_bro.m.PerkPointsSpent = this.Math.max(_bro.m.PerkPointsSpent, this.bbstories_rpCountGrantedPerks(_bro));
		_bro.m.PerkPoints = 0;
	}

	q.bbstories_rpApplySoulRunePool <- function(_bro, _pool, _count)
	{
		local choices = this.bbstories_rpCopyArray(_pool);
		while (_count > 0 && choices.len() != 0)
		{
			this.bbstories_applySoulRune(_bro, this.bbstories_rpTakeRandom(choices));
			--_count;
		}
	}

	q.bbstories_rpMakeRuneToken <- function(_variant, _useBonus = false)
	{
		local token = this.new("scripts/items/rune_sigils/legend_vala_inscription_token");
		token.setRuneVariant(_variant);
		token.setRuneBonus(_useBonus);
		token.updateRuneSigilToken();
		return token;
	}

	q.bbstories_rpAddStarterGearRunes <- function()
	{
		local stash = this.World.Assets.getStash();
		local runes = [
			::Legends.Rune.LegendRswPower,
			::Legends.Rune.LegendRswAccuracy,
			::Legends.Rune.LegendRswBleeding,
			::Legends.Rune.LegendRsaSafety,
			::Legends.Rune.LegendRsaEndurance,
			::Legends.Rune.LegendRshBravery,
			::Legends.Rune.LegendRshPatience,
			::Legends.Rune.LegendRssDefense,
			::Legends.Rune.LegendRssRadiance,
			::Legends.Rune.LegendRssDurability
		];

		foreach (rune in runes)
		{
			stash.add(this.bbstories_rpMakeRuneToken(rune));
		}
	}

	q.bbstories_rpPickFlexArchetypes <- function()
	{
		local defs = [
			{ ID = "smith", Category = "specialist", Cap = 1 },
			{ ID = "thrower", Category = "specialist", Cap = 1 },
			{ ID = "hound", Category = "specialist", Cap = 1 },
			{ ID = "icebite", Category = "specialist", Cap = 1 },
			{ ID = "heavy_axe", Category = "frontliner", Cap = 2 },
			{ ID = "heavy_hammer", Category = "frontliner", Cap = 1 },
			{ ID = "chain_hewer", Category = "frontliner", Cap = 2 },
			{ ID = "skull_taker", Category = "frontliner", Cap = 2 },
			{ ID = "shock_reaver", Category = "shock", Cap = 2 },
			{ ID = "gate_reaver", Category = "shock", Cap = 2 },
			{ ID = "lean_reaver", Category = "shock", Cap = 2 },
			{ ID = "stormboard", Category = "shock", Cap = 2 }
		];
		local counts = {};
		local picks = [];
		local required = ["frontliner", "frontliner", "shock", "shock", "specialist"];

		foreach (category in required)
		{
			local options = [];
			foreach (def in defs)
			{
				local current = (def.ID in counts) ? counts[def.ID] : 0;
				if (def.Category == category && current < def.Cap)
				{
					options.push(def);
				}
			}

			local picked = this.bbstories_rpTakeRandom(options);
			local current = (picked.ID in counts) ? counts[picked.ID] : 0;
			picks.push({ ID = picked.ID, Category = picked.Category, Variant = current });
			counts[picked.ID] <- current + 1;
		}

		for (local i = 0; i < 2; ++i)
		{
			local options = [];
			foreach (def in defs)
			{
				local current = (def.ID in counts) ? counts[def.ID] : 0;
				if (current < def.Cap)
				{
					options.push(def);
				}
			}

			local picked = this.bbstories_rpTakeRandom(options);
			local current = (picked.ID in counts) ? counts[picked.ID] : 0;
			picks.push({ ID = picked.ID, Category = picked.Category, Variant = current });
			counts[picked.ID] <- current + 1;
		}

		return picks;
	}
});
