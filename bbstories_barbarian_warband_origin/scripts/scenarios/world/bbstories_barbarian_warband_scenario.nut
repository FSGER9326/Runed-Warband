this.bbstories_barbarian_warband_scenario <- this.inherit("scripts/scenarios/world/starting_scenario", {
	m = {},

	function create()
	{
		this.m.ID = "scenario.bbstories_barbarian_warband";
		this.m.Name = "Rune-Scarred Warband";
		this.m.Description = "[p=c][img]gfx/ui/events/event_135.png[/img][/p][p]You do not come south as a half-starved splinter of raiders. You come with a real warband: nine northern killers hardened by winter trails, feud killings, rune-cut iron and the long discipline of surviving together. At its head stands an old war-chief marked as the company avatar, behind him a shifting mix of chosen, berserkers, scouts, hound-runners, thralls and a rune-smith whose hammer serves equally well at the forge and in a man’s ribcage.\n\n[color=#bcad8c]Terrifying Host:[/color] Start with a full nine-man barbarian warband built from themed role templates. The leader is overpowered, the rest are strong, specialized and slightly randomized between campaigns.\n[color=#bcad8c]No Opening Chores:[/color] Starting brothers begin with their levels already resolved. No attribute points are left unspent.\n[color=#bcad8c]Rune-Cut Wargear:[/color] Begin with OFF+ runeknight runes and the real barbarian runeblade when those scripts are present in your load order, otherwise fall back to the built-in reconstruction shipped with this origin.\n[color=#bcad8c]Storm-Hardened:[/color] Your starting men are resistant to harsh weather and move like northmen over broken ground.\n[color=#bcad8c]Savage Draw:[/color] Barbarians, wildmen, slave barbarians, berserkers and rune-smiths are far more likely to appear for hire and are cheaper to recruit.\n[color=#bcad8c]Outlaws:[/color] Nearby nobles despise you from the start. If your war-chief dies, the campaign ends.[/p]";
		this.m.Description = "[p=c][img]gfx/ui/events/event_135.png[/img][/p][p]You do not come south as a half-starved splinter of raiders. You come with a real warband: nine northern killers hardened by winter trails, feud killings, rune-cut iron and the long discipline of surviving together. At its head stands an old war-chief marked as the company avatar, behind him a shifting mix of chosen, berserkers, scouts, hound-runners, thralls and a rune-smith whose hammer serves equally well at the forge and in a man's ribcage.\n\n[color=#bcad8c]Terrifying Host:[/color] Start with a full nine-man barbarian warband built from themed role templates. The leader is overpowered, the rest are strong, specialized and slightly randomized between campaigns.\n[color=#bcad8c]No Opening Chores:[/color] Starting brothers begin with their levels already resolved. No attribute points are left unspent.\n[color=#bcad8c]Rune-Cut Wargear:[/color] Begin with the built-in BBStories rune family, named starting gear and a stash of usable warband runes instead of relying on an external runeknight fallback.\n[color=#bcad8c]Storm-Hardened:[/color] Your starting men are resistant to harsh weather and built to keep moving when bad ground and worse skies slow everyone else.\n[color=#bcad8c]Savage Draw:[/color] Barbarians, wildmen, slave barbarians, berserkers and rune-smiths are far more likely to appear for hire and are cheaper to recruit.\n[color=#bcad8c]Outlaws:[/color] Nearby nobles despise you from the start. If your war-chief dies, the campaign ends.[/p]";
		this.m.Difficulty = 3;
		this.m.Order = 181;
		this.m.IsFixedLook = false;
		this.m.StartingBusinessReputation = -90;
		this.m.StartingRosterTier = this.Const.Roster.getTierForSize(9);
		this.m.RosterTierMax = this.Const.Roster.getTierForSize(27);
		this.m.RosterTierMaxCombat = this.Const.Roster.getTierForSize(27);
		this.setRosterReputationTiers(this.Const.Roster.createReputationTiers(this.m.StartingBusinessReputation));
	}

	function bbstories_isFavoredBackground( _bro )
	{
		local bg = _bro.getBackground();
		if (bg == null) return false;
		local id = bg.getID();
		return id == "background.barbarian"
			|| id == "background.legend_berserker"
			|| id == "background.wildman"
			|| id == "background.killer_on_the_run"
			|| id == "background.slave_barbarian"
			|| id == "background.legend_runesmith";
	}

	function bbstories_pick( _arr )
	{
		return _arr[this.Math.rand(0, _arr.len() - 1)];
	}
	function bbstories_hasOFFPRuneknights()
	{
		foreach (file in ::IO.enumerateFiles("scripts/items/misc/runeknights"))
		{
			if (file.find("rune_01_item") != null)
			{
				return true;
			}
		}
		return false;
	}

	function bbstories_applyPreferredRune( _bro, _offpScript, _fallbackScript )
	{
		local script = this.bbstories_hasOFFPRuneknights() ? _offpScript : _fallbackScript;
		if (!_bro.getSkills().hasSkill((::new(script)).getID()))
		{
			_bro.getSkills().add(::new(script));
		}
	}

	function bbstories_addPreferredRuneItem( _scriptOffp, _scriptFallback )
	{
		this.World.Assets.getStash().add(this.new(this.bbstories_hasOFFPRuneknights() ? _scriptOffp : _scriptFallback));
	}

	function bbstories_makeLeaderWeapon()
	{
		return this.new("scripts/items/weapons/named/bbstories_runeking_runeaxe");
	}

	function bbstories_isFemale( _bro )
	{
		return _bro != null && _bro.getGender() == 1;
	}

	function bbstories_pickBarbarianName( _bro )
	{
		if (this.bbstories_isFemale(_bro))
		{
			local names = ("CharacterNamesFemaleNorse" in this.Const.Strings) ? this.Const.Strings.CharacterNamesFemaleNorse : this.Const.Strings.CharacterNamesFemale;
			return names[this.Math.rand(0, names.len() - 1)];
		}

		return this.Const.Strings.BarbarianNames[this.Math.rand(0, this.Const.Strings.BarbarianNames.len() - 1)];
	}

	function bbstories_replaceBackground( _bro, _role )
	{
		// BBForge hooks can choke on runtime background replacement during scenario spawn.
		// Keep the verified vanilla/Legends background instance and rewrite its display data instead.
		local bg = _bro.getBackground();
		if (bg == null) return;

		local newName = bg.m.Name;
		local raws = [bg.m.RawDescription != null ? bg.m.RawDescription : ""];
		local bgDescs = [("BackgroundDescription" in bg.m) ? bg.m.BackgroundDescription : ""];

		switch (_role)
		{
			case "leader":
				newName = "Warchief";
				raws = [
					"%name% does not bargain, plead, or ask. Warbands were broken, survivors were beaten into the line, and the road south is only the next long theft in a life built on taking.",
					"%name% crossed the north by leaving burned halls, tribute pits and oaths that lasted only as long as fear. The south is not a refuge. It is a larger harvest."
				];
				bgDescs = ["A proven barbarian war-chief who leads by terror, appetite and the promise of plunder."];
				break;
			case "smith":
				newName = "Rune-Forged Smith";
				raws = [
					"%name% reads iron the way other killers read weather. Bone, hide and steel all take marks under the same patient hand, and every mark is meant to survive the next hard raid.",
					"%name% keeps the forge like a shrine and the hammer like a sentence. Men bring broken mail and split skulls to the same fire and trust both to come back changed."
				];
				bgDescs = ["A barbarian forge-master who cuts runes into wargear and into the men standing too close."];
				break;
			case "berserker":
				newName = "Skinwolf";
				raws = [
					"%name% learned long ago that armor only delays the first real feeling of a fight. Scars, frost-bitten hide and ritual cuts serve well enough once the screaming starts.",
					"%name% runs half bare through sleet and arrowfall alike, laughing hardest when the enemy finally realizes the charge was not bluff, madness or theatre, but hunger."
				];
				bgDescs = ["A near-naked berserker who trusts frenzy, scars and momentum more than armor."];
				break;
			case "thrower":
				newName = "Far-Toss";
				raws = [
					"%name% can put iron where other raiders barely manage threats. Scouts, birds and fleeing men die at distances that feel rude even by barbarian standards.",
					"%name% starts fights before sane people think they have begun. A shield rings, a neck opens, and only then do the men in front realize the cast already landed."
				];
				bgDescs = ["A long-armed barbarian skirmisher known for savage throwing work and mean-weather hunting."];
				break;
			case "hound":
				newName = "Hound-Born";
				raws = [
					"%name% sleeps lightly, eats little, and trusts the white wolf more than most people. Tracks do not stay lost long when beast and handler decide the hunt is still on.",
					"%name% treats raids like moving hunts. Wounded prey, broken lines and dark tree cover all become useful once the pack is loosed and the runner starts circling."
				];
				bgDescs = ["A raider scout and beast-runner used to turning pursuit into slaughter."];
				break;
			case "heavy_axe":
				newName = "Horn-Breaker";
				raws = [
					"%name% does not waste time on clever work. The task is to hit the line where it sounds weakest, split it open, and keep swinging until discipline becomes meat.",
					"%name% built a name on committed charges, heavy iron and the kind of axe-work that leaves shields half gone and the men behind them wishing they were."
				];
				bgDescs = ["A horn-armored frontliner built to tear open the first rank with brutal axe work."];
				break;
			case "heavy_axe_alt":
				newName = "Gate-Reaver";
				raws = [
					"%name% spent years breaking into palisades, wagon circles and half-barricaded halls. Doors, shields and kneecaps all answer to the same patient ugly pressure.",
					"%name% prefers the kind of fighting where a bad gap appears, a long weapon reaches through it, and panic does the rest of the labor."
				];
				bgDescs = ["A veteran axe reaver built for ugly breaches, long reaches and relentless pressure."];
				break;
			case "hammer":
				newName = "Thrall-Breaker";
				raws = [
					"%name% spent years disciplining captives, smashing shield walls and teaching obedience with hammer blows. In battle the same craft applies: break structure first, then break the bodies hiding behind it.",
					"%name% looks like the sort of problem that arrives after negotiations fail. Iron, chain and weighted trophies all hang from the same answer: hit harder until the line caves."
				];
				bgDescs = ["A heavy barbarian hammer-fighter used to cracking armor, shields and nerve."];
				break;
			case "reaver":
				newName = "Reaver";
				raws = [
					"%name% is one of the hard hands that turns panic into corpses. A reaver does not need glory, only an opening and the will to force it wider.",
					"%name% learned the profitable part of raiding early: strike fast, stay cruel, and leave the clean work to people who plan on living somewhere permanent."
				];
				bgDescs = ["A seasoned barbarian raider built for mobile shield work, pursuit and fast ugly kills."];
				break;
			case "reaver_alt":
				newName = "Lean Reaver";
				raws = [
					"%name% runs lean, hits fast and prefers a fight that keeps moving. The first throw opens the fear, the shield catches the answer, and the axe takes the debt.",
					"%name% does not linger where the line has already stiffened. Better to circle, cast, stab, and peel another scared face off the edge of the fight."
				];
				bgDescs = ["A fast raider skirmisher used to peeling exposed men off the edge of a broken line."];
				break;
			case "vala":
				newName = "Dark Vala";
				raws = [
					"%name% came south with the warband not from loyalty, but from the clear understanding that dead seers advise no one. Ash, omen and ugly necessity all travel in the same satchel."
				];
				bgDescs = ["A northern seer taken into the host under grim terms."];
				break;
		}

		bg.m.Name = newName;
		bg.m.RawDescription = this.bbstories_pick(raws);
		if ("BackgroundDescription" in bg.m)
		{
			bg.m.BackgroundDescription = this.bbstories_pick(bgDescs);
		}

		try { bg.buildDescription(true); } catch (e) {}
	}

		function bbstories_prepareActor( _bro, _level, _veteranPerks = 2 )
	{
		_bro.setVeteranPerks(_veteranPerks);
		_bro.m.XP = this.Const.LevelXP[_level - 1];
		_bro.updateLevel();
	}

	function bbstories_prepareTalents( _bro, _hp, _resolve, _fatigue, _ms, _md, _rs, _rd, _init )
	{
		_bro.m.Talents = [];
		local talents = _bro.getTalents();
		talents.resize(this.Const.Attributes.COUNT, 0);
		talents[this.Const.Attributes.Hitpoints] = _hp;
		talents[this.Const.Attributes.Bravery] = _resolve;
		talents[this.Const.Attributes.Fatigue] = _fatigue;
		talents[this.Const.Attributes.MeleeSkill] = _ms;
		talents[this.Const.Attributes.MeleeDefense] = _md;
		talents[this.Const.Attributes.RangedSkill] = _rs;
		talents[this.Const.Attributes.RangedDefense] = _rd;
		talents[this.Const.Attributes.Initiative] = _init;
	}


	function bbstories_attrValue( _rolled, _token )
	{
		switch (_token)
		{
		case "hp": return _rolled.hitpointsIncrease;
		case "res": return _rolled.braveryIncrease;
		case "fat": return _rolled.fatigueIncrease;
		case "init": return _rolled.initiativeIncrease;
		case "ms": return _rolled.meleeSkillIncrease;
		case "rs": return _rolled.rangeSkillIncrease;
		case "md": return _rolled.meleeDefenseIncrease;
		case "rd": return _rolled.rangeDefenseIncrease;
		}
		return 0;
	}

	function bbstories_autoSpendLevelUps( _bro, _priorities )
	{
		while (_bro.m.LevelUps > 0)
		{
			local rolled = _bro.getAttributeLevelUpValues();
			local spend = {
				hitpointsIncrease = 0,
				braveryIncrease = 0,
				maxFatigueIncrease = 0,
				initiativeIncrease = 0,
				meleeSkillIncrease = 0,
				rangeSkillIncrease = 0,
				meleeDefenseIncrease = 0,
				rangeDefenseIncrease = 0
			};
			local picks = 0;
			foreach (token in _priorities)
			{
				if (picks >= 3) break;
				local value = this.bbstories_attrValue(rolled, token);
				if (value <= 0) continue;
				switch (token)
				{
				case "hp": spend.hitpointsIncrease = value; break;
				case "res": spend.braveryIncrease = value; break;
				case "fat": spend.maxFatigueIncrease = value; break;
				case "init": spend.initiativeIncrease = value; break;
				case "ms": spend.meleeSkillIncrease = value; break;
				case "rs": spend.rangeSkillIncrease = value; break;
				case "md": spend.meleeDefenseIncrease = value; break;
				case "rd": spend.rangeDefenseIncrease = value; break;
				}
				++picks;
			}
			_bro.setAttributeLevelUpValues(spend);
		}
		_bro.m.PerkPoints = 0;
	}

	function bbstories_rollBarbarianIdentity( _bro, _titles = null, _femaleTitles = null )
	{
		_bro.setName(this.bbstories_pickBarbarianName(_bro));
		local titles = _titles == null ? this.Const.Strings.BarbarianTitles : _titles;
		if (this.bbstories_isFemale(_bro) && _femaleTitles != null && _femaleTitles.len() != 0)
		{
			titles = _femaleTitles;
		}
		_bro.setTitle(titles[this.Math.rand(0, titles.len() - 1)]);
	}

	function bbstories_addStat( _p, _field, _min, _max )
	{
		_p[_field] += this.Math.rand(_min, _max);
	}

	function bbstories_renameItem( _item, _name, _description = null, _valueBonus = 0 )
	{
		if (_item == null)
		{
			return null;
		}

		_item.m.Name = _name;
		if (_description != null)
		{
			_item.m.Description = _description;
		}

		_item.m.Value += _valueBonus;
		return _item;
	}

	function bbstories_setSpecs( _bro, _specs )
	{
		local p = _bro.getBaseProperties();
		foreach (s in _specs)
		{
			p[s] = true;
		}
	}

	function bbstories_applySoulRune( _bro, _script )
	{
		if (!_bro.getSkills().hasSkill((::new(_script)).getID()))
		{
			_bro.getSkills().add(::new(_script));
		}
	}

	function bbstories_addCommonRaiderPerks( _bro )
	{
		::Legends.Perks.grant(_bro, ::Legends.Perk.Pathfinder);
		::Legends.Perks.grant(_bro, ::Legends.Perk.QuickHands);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Recover);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Survivor);
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_storm_hardened_trait"));
	}

	function bbstories_makeArmor( _baseScript, _upgradeScripts = null )
	{
		local armor = this.new(_baseScript);
		if (_upgradeScripts != null)
		{
			foreach (u in _upgradeScripts)
			{
				armor.setUpgrade(this.new(u));
			}
		}
		return armor;
	}

	function bbstories_clearEquipment( _bro )
	{
		local items = _bro.getItems();
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Body));
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Head));
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Mainhand));
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Offhand));
		items.unequip(items.getItemAtSlot(this.Const.ItemSlot.Accessory));
		foreach (item in items.getAllItemsAtSlot(this.Const.ItemSlot.Bag))
		{
			items.removeFromBag(item);
		}
	}

	function bbstories_finalizeBro( _bro )
	{
		_bro.improveMood(1.5, "Marched south with a terrifying warband");
		_bro.getSkills().update();
	}

	function bbstories_setupLeader( _bro )
	{
		_bro.setStartValuesEx(["barbarian_background"]);
		this.bbstories_replaceBackground(_bro, "leader");
		this.bbstories_rollBarbarianIdentity(_bro, ["Rune-King", "Skull-Tithe", "Crow-Father", "Storm-Tyrant"], ["Rune-Queen", "Skull-Tithe", "Crow-Mother", "Storm-Tyrant"]);
		_bro.getFlags().set("IsPlayerCharacter", true);
		_bro.setPlaceInFormation(4);
		_bro.getSprite("socket").setBrush("bust_base_wildmen_01");
		_bro.getSprite("miniboss").setBrush("bust_miniboss");
		this.bbstories_prepareActor(_bro, 20, 6);
		this.bbstories_prepareTalents(_bro, 3, 3, 3, 3, 3, 0, 0, 2);
		_bro.m.LifetimeStats.Kills = this.Math.rand(480, 650);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 40, 50);
		this.bbstories_addStat(p, "Bravery", 48, 58);
		this.bbstories_addStat(p, "Stamina", 40, 50);
		this.bbstories_addStat(p, "MeleeSkill", 32, 40);
		this.bbstories_addStat(p, "MeleeDefense", 18, 24);
		this.bbstories_addStat(p, "Initiative", 14, 20);
		this.bbstories_setSpecs(_bro, [
			"IsSpecializedInAxes",
			"IsSpecializedInMaces",
			"IsSpecializedInHammers",
			"IsSpecializedInPolearms",
			"IsSpecializedInThrowing",
			"IsSpecializedInSwords"
		]);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Player);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Fearless);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Strong);
		::Legends.Traits.grant(_bro, ::Legends.Trait.IronLungs);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Brute);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Huge);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Determined);
		this.bbstories_addCommonRaiderPerks(_bro);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Adrenaline);
		::Legends.Perks.grant(_bro, ::Legends.Perk.HoldOut);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Brawny);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Berserk);
		::Legends.Perks.grant(_bro, ::Legends.Perk.CripplingStrikes);
		::Legends.Perks.grant(_bro, ::Legends.Perk.CoupDeGrace);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Underdog);
		::Legends.Perks.grant(_bro, ::Legends.Perk.BattleForged);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Fearsome);
		::Legends.Perks.grant(_bro, ::Legends.Perk.LegendMuscularity);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Gifted);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Colossus);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SteelBrow);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Rotation);
		::Legends.Perks.grant(_bro, ::Legends.Perk.ReachAdvantage);
		::Legends.Perks.grant(_bro, ::Legends.Perk.KillingFrenzy);
		::Legends.Perks.grant(_bro, ::Legends.Perk.BattleFlow);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecAxe);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecPolearm);
		::Legends.Perks.grant(_bro, ::Legends.Perk.HeadHunter);
		::Legends.Perks.grant(_bro, ::Legends.Perk.LegendBerserkerRage);
		::Legends.Actives.grant(_bro, ::Legends.Active.BarbarianFury);
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_avatar_of_ruin_trait"));
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_dread_warchief_trait"));
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_stone_sinew_trait"));
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_winter_reaver_trait"));
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		local runeaxe = this.bbstories_makeLeaderWeapon();
		items.equip(runeaxe);
		items.addToBag(this.bbstories_renameItem(
			this.new("scripts/items/weapons/named/legend_named_heavy_throwing_axe"),
			"Crow-Maw Axes",
			"Weighted throwing axes carried by the Rune-King for the ugly work of opening helmets and chasing runners.",
			900
		));
		local body = this.bbstories_makeArmor(
			"scripts/items/legend_armor/cloth/bbstories_runefather_mailcoat",
			[
				"scripts/items/legend_armor/plate/legend_armor_heavy_iron_armor",
				"scripts/items/legend_armor/armor_upgrades/legend_barbarian_horn_upgrade",
				"scripts/items/legend_armor/cloak/bbstories_warchief_whitewolf_mantle"
			]
		);
		this.bbstories_renameItem(body, "Mail of the Red King", "A runeforged wolf-lined harness layered in iron and hide for the tyrant who leads the host.");
		items.equip(body);
		local helmet = this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.heavy_horned_plate_helmet]]);
		this.bbstories_renameItem(helmet, "Crown of Black Ice", "A horned war-crown worn only by the man expected to survive the worst of the slaughter.");
		items.equip(helmet);
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_threshold_trait");
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_unpassage_trait");
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_warrior_king_trait");
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_old_god_trait");
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_deaths_door_trait");
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_nemesis_trait");
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_rune_of_reaping_trait"));
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_rune_of_blackice_trait"));
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_bloodwake_trait");
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_ironvein_trait");
		this.bbstories_autoSpendLevelUps(_bro, ["ms", "md", "fat", "hp", "res", "init", "rs", "rd"]);
	}

	function bbstories_setupRuneSmith( _bro )
	{
		_bro.setStartValuesEx(["legend_runesmith_background"]);
		this.bbstories_replaceBackground(_bro, "smith");
		this.bbstories_rollBarbarianIdentity(_bro, ["Stone-Singer", "Rune-Breaker", "Iron-Chanter", "Mark-Cutter"]);
		_bro.setPlaceInFormation(3);
		this.bbstories_prepareActor(_bro, 13, 4);
		this.bbstories_prepareTalents(_bro, 2, 2, 3, 3, 1, 0, 0, 1);
		_bro.m.LifetimeStats.Kills = this.Math.rand(150, 220);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 24, 30);
		this.bbstories_addStat(p, "Bravery", 20, 26);
		this.bbstories_addStat(p, "Stamina", 24, 32);
		this.bbstories_addStat(p, "MeleeSkill", 18, 24);
		this.bbstories_addStat(p, "MeleeDefense", 10, 14);
		this.bbstories_setSpecs(_bro, ["IsSpecializedInHammers"]);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Determined);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Tough);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Strong);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Fearless);
		this.bbstories_addCommonRaiderPerks(_bro);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Adrenaline);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Brawny);
		::Legends.Perks.grant(_bro, ::Legends.Perk.BattleForged);
		::Legends.Perks.grant(_bro, ::Legends.Perk.CripplingStrikes);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Colossus);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SteelBrow);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Gifted);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Rotation);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecHammer);
		::Legends.Perks.grant(_bro, ::Legends.Perk.BattleFlow);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Underdog);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Fearsome);
		::Legends.Perks.grant(_bro, ::Legends.Perk.HoldOut);
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_rune_crafter_trait"));
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_stone_sinew_trait"));
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		items.equip(this.bbstories_renameItem(
			this.new("scripts/items/weapons/barbarians/skull_hammer"),
			"Stone-Voice",
			"A rune-smith's skull hammer, blackened by campfires and the work of breaking men and mail alike.",
			400
		));
		items.equip(this.bbstories_renameItem(
			this.new("scripts/items/shields/wooden_shield"),
			"Forge-Round",
			"A scarred round shield the rune-smith braces behind while picking weak seams in armor and bone."
		));
		local armor = this.bbstories_makeArmor(
			"scripts/items/legend_armor/cloth/bbstories_runefather_mailcoat",
			[
				"scripts/items/legend_armor/plate/bbstories_runefather_armor",
				"scripts/items/legend_armor/cloak/bbstories_storm_cloak_heavy"
			]
		);
		this.bbstories_renameItem(armor, "Warfather's Harness", "A named rune-smith harness of wolf-lined mail, rare barbarian plate and a heavy mantle cut to weather long marches and harder fights.");
		items.equip(armor);
		items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.crude_metal_helmet]]));
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_threshold_trait");
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_warrior_king_trait");
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_ironvein_trait");
		this.bbstories_autoSpendLevelUps(_bro, ["ms", "fat", "hp", "md", "res", "init", "rs", "rd"]);
	}

	function bbstories_setupNakedBerserker( _bro )
	{
		_bro.setStartValuesEx(["legend_berserker_background"]);
		this.bbstories_replaceBackground(_bro, "berserker");
		this.bbstories_rollBarbarianIdentity(_bro, ["the Maddened", "the Red", "the Skinless", "the Howling"]);
		_bro.setPlaceInFormation(5);
		this.bbstories_prepareActor(_bro, 13, 4);
		this.bbstories_prepareTalents(_bro, 3, 1, 3, 3, 1, 0, 0, 2);
		_bro.m.LifetimeStats.Kills = this.Math.rand(170, 250);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 22, 28);
		this.bbstories_addStat(p, "Bravery", 12, 18);
		this.bbstories_addStat(p, "Stamina", 20, 28);
		this.bbstories_addStat(p, "MeleeSkill", 16, 22);
		this.bbstories_addStat(p, "MeleeDefense", 6, 10);
		this.bbstories_addStat(p, "Initiative", 14, 20);
		this.bbstories_setSpecs(_bro, ["IsSpecializedInMaces", "IsSpecializedInAxes"]);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Bloodthirsty);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Huge);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Mad);
		this.bbstories_addCommonRaiderPerks(_bro);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Adrenaline);
		::Legends.Perks.grant(_bro, ::Legends.Perk.HoldOut);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Berserk);
		::Legends.Perks.grant(_bro, ::Legends.Perk.CripplingStrikes);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Nimble);
		::Legends.Perks.grant(_bro, ::Legends.Perk.LegendUberNimble);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Colossus);
		::Legends.Perks.grant(_bro, ::Legends.Perk.HeadHunter);
		::Legends.Perks.grant(_bro, ::Legends.Perk.KillingFrenzy);
		::Legends.Perks.grant(_bro, ::Legends.Perk.FastAdaption);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecAxe);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecMace);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Underdog);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Fearsome);
		::Legends.Perks.grant(_bro, ::Legends.Perk.LegendBerserkerRage);
		::Legends.Actives.grant(_bro, ::Legends.Active.BarbarianFury);
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_bloodmad_trait"));
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		local berserkerWeapon = this.new(this.bbstories_pick([
			"scripts/items/weapons/barbarians/two_handed_spiked_mace",
			"scripts/items/weapons/barbarians/heavy_rusty_axe"
		]));
		if (berserkerWeapon.getID() == "weapon.two_handed_spiked_mace")
		{
			this.bbstories_renameItem(berserkerWeapon, "Skull-Splitter", "A blood-greased spiked mace favored by a berserker who has forgotten any cleaner form of worship.");
		}
		else
		{
			this.bbstories_renameItem(berserkerWeapon, "Red Hunger", "A brutal two-handed axe carried by a berserker who trusts frenzy more than armor.");
		}
		items.equip(berserkerWeapon);
		items.addToBag(this.new("scripts/items/weapons/barbarians/heavy_throwing_axe"));
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_deaths_door_trait");
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_old_god_trait");
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_berserker_trait");
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_rune_of_reaping_trait"));
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_bloodwake_trait");
		this.bbstories_autoSpendLevelUps(_bro, ["ms", "hp", "fat", "init", "res", "md", "rs", "rd"]);
	}

	function bbstories_setupThrower( _bro )
	{
		_bro.setStartValuesEx(["barbarian_background"]);
		this.bbstories_replaceBackground(_bro, "thrower");
		this.bbstories_rollBarbarianIdentity(_bro, ["Raven-Eye", "Far-Toss", "the Hawk", "Quickarm"]);
		_bro.setPlaceInFormation(6);
		this.bbstories_prepareActor(_bro, 12, 4);
		this.bbstories_prepareTalents(_bro, 1, 1, 2, 2, 0, 3, 1, 2);
		_bro.m.LifetimeStats.Kills = this.Math.rand(80, 130);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 10, 14);
		this.bbstories_addStat(p, "Bravery", 10, 14);
		this.bbstories_addStat(p, "Stamina", 16, 22);
		this.bbstories_addStat(p, "MeleeSkill", 8, 12);
		this.bbstories_addStat(p, "RangedSkill", 20, 26);
		this.bbstories_addStat(p, "RangedDefense", 6, 10);
		this.bbstories_addStat(p, "Initiative", 14, 20);
		this.bbstories_setSpecs(_bro, ["IsSpecializedInThrowing"]);
		::Legends.Traits.grant(_bro, ::Legends.Trait.EagleEyes);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Swift);
		this.bbstories_addCommonRaiderPerks(_bro);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Bullseye);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Anticipation);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Berserk);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecThrowing);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Overwhelm);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Footwork);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Gifted);
		::Legends.Perks.grant(_bro, ::Legends.Perk.FastAdaption);
		::Legends.Perks.grant(_bro, ::Legends.Perk.KillingFrenzy);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Dodge);
		::Legends.Perks.grant(_bro, ::Legends.Perk.LegendPerfectFocus);
		::Legends.Perks.grant(_bro, ::Legends.Perk.LegendBallistics);
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_far_toss_trait"));
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_winter_reaver_trait"));
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		items.equip(this.new("scripts/items/weapons/named/bbstories_bloodhail_javelins"));
		items.equip(this.bbstories_renameItem(
			this.new("scripts/items/shields/buckler_shield"),
			"Crow-Lid",
			"A light buckler kept only to buy the thrower one more heartbeat before a quick-hand draw."
		));
		items.addToBag(this.bbstories_renameItem(
			this.new("scripts/items/weapons/named/legend_named_heavy_throwing_axe"),
			"Ravenfall Axes",
			"Heavy axes for breaking shields and finishing what the javelins started.",
			450
		));
		items.addToBag(this.bbstories_renameItem(
			this.new("scripts/items/weapons/barbarians/crude_axe"),
			"Cold-Edge Sidearm",
			"A one-handed axe carried for the ugly moments when the range collapses."
		));
		local armor = this.bbstories_makeArmor(
			"scripts/items/legend_armor/cloth/legend_armor_sackcloth",
			[
				"scripts/items/legend_armor/plate/legend_armor_animal_hide_armor_reinforced",
				"scripts/items/legend_armor/cloak/bbstories_storm_cloak_fur"
			]
		);
		this.bbstories_renameItem(armor, "Stormcrow Harness", "A layered skirmisher harness capped with a light stormcrow pelt mantle, meant for circling throws in bad weather.");
		items.equip(armor);
		items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.leather_headband]]));
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_stormcrow_trait");
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_winterpath_trait");
		this.bbstories_autoSpendLevelUps(_bro, ["rs", "fat", "init", "rd", "hp", "res", "ms", "md"]);
	}

	function bbstories_setupHoundRunner( _bro )
	{
		_bro.setStartValuesEx(["barbarian_background"]);
		this.bbstories_replaceBackground(_bro, "hound");
		this.bbstories_rollBarbarianIdentity(_bro, ["Wolf-Blood", "Hound-Born", "the Runner", "the Snapjaw"]);
		_bro.setPlaceInFormation(7);
		this.bbstories_prepareActor(_bro, 12, 4);
		this.bbstories_prepareTalents(_bro, 2, 1, 2, 2, 1, 0, 0, 2);
		_bro.m.LifetimeStats.Kills = this.Math.rand(70, 110);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 14, 18);
		this.bbstories_addStat(p, "Bravery", 10, 14);
		this.bbstories_addStat(p, "Stamina", 16, 22);
		this.bbstories_addStat(p, "MeleeSkill", 10, 16);
		this.bbstories_addStat(p, "MeleeDefense", 6, 10);
		this.bbstories_addStat(p, "Initiative", 16, 22);
		this.bbstories_setSpecs(_bro, ["IsSpecializedInAxes"]);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Fearless);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Swift);
		this.bbstories_addCommonRaiderPerks(_bro);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Berserk);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecAxe);
		::Legends.Perks.grant(_bro, ::Legends.Perk.FastAdaption);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Overwhelm);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Footwork);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Dodge);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Rotation);
		::Legends.Perks.grant(_bro, ::Legends.Perk.LegendDogHandling);
		::Legends.Perks.grant(_bro, ::Legends.Perk.LegendDogWhisperer);
		::Legends.Perks.grant(_bro, ::Legends.Perk.LegendDogMaster);
		::Legends.Perks.grant(_bro, ::Legends.Perk.LegendPackleader);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Gifted);
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_packkiller_trait"));
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_winter_reaver_trait"));
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		items.equip(this.new("scripts/items/accessory/bbstories_packalpha_white_wolf_item"));
		items.equip(this.bbstories_renameItem(
			this.new("scripts/items/weapons/barbarians/axehammer"),
			"Frostbite",
			"A one-handed axehammer built for a runner who finishes prey after the wolf drags it down.",
			250
		));
		items.equip(this.bbstories_renameItem(
			this.new("scripts/items/shields/wooden_shield"),
			"Hide-Round",
			"A rough round shield for keeping the handler on his feet while the white wolf tears into the line."
		));
		local armor = this.bbstories_makeArmor(
			"scripts/items/legend_armor/cloth/legend_armor_sackcloth_tattered",
			[
				"scripts/items/legend_armor/plate/legend_armor_thick_furs_armor",
				"scripts/items/legend_armor/cloak/bbstories_packmaster_whitewolf_mantle"
			]
		);
		this.bbstories_renameItem(armor, "Packmaster's Hide", "A fur-heavy beastmaster harness wrapped in pale wolf hide so handler and pack look cut from the same winter.");
		items.equip(armor);
		items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.beastmasters_headpiece]]));
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_winterpath_trait");
		this.bbstories_autoSpendLevelUps(_bro, ["ms", "md", "fat", "init", "hp", "res", "rs", "rd"]);
	}

	function bbstories_setupHeavyAxe( _bro )
	{
		_bro.setStartValuesEx(["barbarian_background"]);
		this.bbstories_replaceBackground(_bro, "heavy_axe");
		this.bbstories_rollBarbarianIdentity(_bro, ["Bone-Breaker", "Helm-Splitter", "the Crusher", "the Bitter"]);
		_bro.setPlaceInFormation(2);
		this.bbstories_prepareActor(_bro, 12, 4);
		this.bbstories_prepareTalents(_bro, 2, 1, 3, 3, 2, 0, 0, 0);
		_bro.m.LifetimeStats.Kills = this.Math.rand(100, 150);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 20, 26);
		this.bbstories_addStat(p, "Bravery", 10, 14);
		this.bbstories_addStat(p, "Stamina", 22, 28);
		this.bbstories_addStat(p, "MeleeSkill", 14, 18);
		this.bbstories_addStat(p, "MeleeDefense", 8, 12);
		this.bbstories_setSpecs(_bro, ["IsSpecializedInAxes"]);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Brute);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Strong);
		this.bbstories_addCommonRaiderPerks(_bro);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Brawny);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Underdog);
		::Legends.Perks.grant(_bro, ::Legends.Perk.BattleForged);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Colossus);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SteelBrow);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Gifted);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecAxe);
		::Legends.Perks.grant(_bro, ::Legends.Perk.ReachAdvantage);
		::Legends.Perks.grant(_bro, ::Legends.Perk.KillingFrenzy);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Berserk);
		::Legends.Perks.grant(_bro, ::Legends.Perk.BattleFlow);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Fearsome);
		::Legends.Perks.grant(_bro, ::Legends.Perk.HoldOut);
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_stone_sinew_trait"));
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_winter_reaver_trait"));
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		items.equip(this.bbstories_renameItem(
			this.new("scripts/items/weapons/barbarians/heavy_rusty_axe"),
			"Bone-Harvest",
			"A heavy barbarian axe kept sharp enough to open helms with the first committed stroke.",
			300
		));
		items.addToBag(this.bbstories_renameItem(
			this.new("scripts/items/weapons/barbarians/heavy_throwing_axe"),
			"Line-Breaker",
			"A reserve throwing axe for the first shield or the last fleeing back."
		));
		local armor = this.bbstories_makeArmor(
			"scripts/items/legend_armor/cloth/legend_armor_sackcloth_patched",
			[
				"scripts/items/legend_armor/plate/legend_armor_thick_plated_barbarian_armor",
				"scripts/items/legend_armor/armor_upgrades/legend_barbarian_horn_upgrade"
			]
		);
		this.bbstories_renameItem(armor, "Horn-Skinned Plate", "A horn-studded raider harness built for men who solve fights with committed charges.");
		items.equip(armor);
		items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.crude_faceguard_helmet]]));
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_ironvein_trait");
		this.bbstories_autoSpendLevelUps(_bro, ["ms", "md", "fat", "hp", "res", "init", "rs", "rd"]);
	}

	function bbstories_setupHeavyHammer( _bro )
	{
		_bro.setStartValuesEx(["slave_barbarian_background"]);
		this.bbstories_replaceBackground(_bro, "hammer");
		this.bbstories_rollBarbarianIdentity(_bro, ["the Unbroken", "Chain-Biter", "Iron-Ribs", "the Bound"]);
		_bro.setPlaceInFormation(1);
		this.bbstories_prepareActor(_bro, 12, 4);
		this.bbstories_prepareTalents(_bro, 3, 0, 3, 2, 2, 0, 0, 0);
		_bro.m.LifetimeStats.Kills = this.Math.rand(90, 140);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 20, 26);
		this.bbstories_addStat(p, "Bravery", 8, 12);
		this.bbstories_addStat(p, "Stamina", 22, 28);
		this.bbstories_addStat(p, "MeleeSkill", 12, 16);
		this.bbstories_addStat(p, "MeleeDefense", 8, 12);
		this.bbstories_setSpecs(_bro, ["IsSpecializedInHammers"]);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Deathwish);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Tough);
		this.bbstories_addCommonRaiderPerks(_bro);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Brawny);
		::Legends.Perks.grant(_bro, ::Legends.Perk.BattleForged);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Underdog);
		::Legends.Perks.grant(_bro, ::Legends.Perk.CripplingStrikes);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Colossus);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SteelBrow);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Gifted);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecHammer);
		::Legends.Perks.grant(_bro, ::Legends.Perk.KillingFrenzy);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Berserk);
		::Legends.Perks.grant(_bro, ::Legends.Perk.BattleFlow);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Fearsome);
		::Legends.Perks.grant(_bro, ::Legends.Perk.HoldOut);
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_stone_sinew_trait"));
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		local hammer = this.new(this.bbstories_pick([
			"scripts/items/weapons/barbarians/skull_hammer",
			"scripts/items/weapons/barbarians/two_handed_spiked_mace"
		]));
		if (hammer.getID() == "weapon.skull_hammer")
		{
			this.bbstories_renameItem(hammer, "Thrall-Breaker", "A skull hammer used for breaking shields, chains and the men hiding behind both.", 300);
		}
		else
		{
			this.bbstories_renameItem(hammer, "Oath-Crusher", "A spiked mace reserved for enemies who thought armor or rank would save them.", 300);
		}
		items.equip(hammer);
		items.addToBag(this.new("scripts/items/weapons/barbarians/heavy_throwing_axe"));
		local armor = this.bbstories_makeArmor(
			"scripts/items/legend_armor/cloth/legend_armor_sackcloth",
			[
				"scripts/items/legend_armor/plate/legend_armor_heavy_iron_armor",
				"scripts/items/legend_armor/cloak/bbstories_trophy_straps"
			]
		);
		this.bbstories_renameItem(armor, "Chain-Ripper Harness", "Heavy iron armor wrapped in a trophy mantle so the hammerman arrives looking like the lesson before the first blow lands.");
		items.equip(armor);
		items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.closed_scrap_metal_helmet]]));
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_unpassage_trait");
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_ironvein_trait");
		this.bbstories_autoSpendLevelUps(_bro, ["ms", "md", "fat", "hp", "res", "init", "rs", "rd"]);
	}

	function bbstories_setupReaver( _bro )
	{
		_bro.setStartValuesEx([this.bbstories_pick(["barbarian_background", "wildman_background"])]);
		this.bbstories_replaceBackground(_bro, "reaver");
		this.bbstories_rollBarbarianIdentity(_bro, ["the Reaver", "the Lean", "the Eager", "the Raider"]);
		_bro.setPlaceInFormation(0);
		this.bbstories_prepareActor(_bro, 12, 4);
		this.bbstories_prepareTalents(_bro, 2, 1, 2, 2, 1, 0, 0, 1);
		_bro.m.LifetimeStats.Kills = this.Math.rand(70, 115);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 14, 20);
		this.bbstories_addStat(p, "Bravery", 10, 14);
		this.bbstories_addStat(p, "Stamina", 18, 24);
		this.bbstories_addStat(p, "MeleeSkill", 12, 16);
		this.bbstories_addStat(p, "MeleeDefense", 6, 10);
		this.bbstories_addStat(p, "Initiative", 12, 18);
		this.bbstories_setSpecs(_bro, ["IsSpecializedInAxes", "IsSpecializedInThrowing"]);
		::Legends.Traits.grant(_bro, this.bbstories_pick([
			::Legends.Trait.Swift,
			::Legends.Trait.Brute,
			::Legends.Trait.Determined,
			::Legends.Trait.Fearless
		]));
		this.bbstories_addCommonRaiderPerks(_bro);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Berserk);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecAxe);
		::Legends.Perks.grant(_bro, ::Legends.Perk.FastAdaption);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Overwhelm);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Footwork);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Gifted);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Dodge);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Rotation);
		::Legends.Perks.grant(_bro, ::Legends.Perk.KillingFrenzy);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecThrowing);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Anticipation);
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_winter_reaver_trait"));
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		items.equip(this.bbstories_renameItem(
			this.new(this.bbstories_pick([
				"scripts/items/weapons/barbarians/axehammer",
				"scripts/items/weapons/barbarians/crude_axe"
			])),
			"Raid-Taker",
			"A one-handed raider's weapon chosen for fast ugly work in the crush."
		));
		items.equip(this.bbstories_renameItem(
			this.new("scripts/items/shields/wooden_shield"),
			"Board-Biter",
			"A scarred wooden round used to crash forward until the reaver can start cutting."
		));
		items.addToBag(this.bbstories_renameItem(
			this.new(this.bbstories_pick([
				"scripts/items/weapons/barbarians/heavy_throwing_axe",
				"scripts/items/weapons/barbarians/heavy_javelin"
			])),
			"First-Blood",
			"A reserve throwing weapon for opening a fight before the shield rush."
		));
		local armor = this.bbstories_makeArmor(
			"scripts/items/legend_armor/cloth/legend_armor_sackcloth_tattered",
			[
				"scripts/items/legend_armor/plate/legend_armor_hide_and_bone_armor",
				"scripts/items/legend_armor/cloak/legend_direwolf_pelt_cloak"
			]
		);
		this.bbstories_renameItem(armor, "Raid-Fur Harness", "Hide, bone and direwolf pelt layered for a shield-raider who expects to start ugly and stay there.");
		items.equip(armor);
		items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.bear_headpiece]]));
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_winterpath_trait");
		this.bbstories_autoSpendLevelUps(_bro, ["ms", "fat", "init", "md", "hp", "res", "rs", "rd"]);
	}

	function bbstories_setupHeavyAxeAlt( _bro )
	{
		_bro.setStartValuesEx(["barbarian_background"]);
		this.bbstories_replaceBackground(_bro, "heavy_axe_alt");
		this.bbstories_rollBarbarianIdentity(_bro, ["Gate-Reaver", "Palisade-Cutter", "Split-Oath", "the Reach"]);
		_bro.setPlaceInFormation(8);
		this.bbstories_prepareActor(_bro, 12, 4);
		this.bbstories_prepareTalents(_bro, 2, 1, 3, 2, 2, 0, 0, 1);
		_bro.m.LifetimeStats.Kills = this.Math.rand(90, 145);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 18, 24);
		this.bbstories_addStat(p, "Bravery", 12, 18);
		this.bbstories_addStat(p, "Stamina", 20, 26);
		this.bbstories_addStat(p, "MeleeSkill", 14, 18);
		this.bbstories_addStat(p, "MeleeDefense", 10, 14);
		this.bbstories_addStat(p, "Initiative", 8, 12);
		this.bbstories_setSpecs(_bro, ["IsSpecializedInAxes", "IsSpecializedInThrowing"]);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Determined);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Tough);
		this.bbstories_addCommonRaiderPerks(_bro);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Brawny);
		::Legends.Perks.grant(_bro, ::Legends.Perk.BattleForged);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Underdog);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Colossus);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SteelBrow);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Gifted);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Rotation);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecAxe);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecThrowing);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Fearsome);
		::Legends.Perks.grant(_bro, ::Legends.Perk.HoldOut);
		::Legends.Perks.grant(_bro, ::Legends.Perk.KillingFrenzy);
		::Legends.Perks.grant(_bro, ::Legends.Perk.BattleFlow);
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_stone_sinew_trait"));
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_winter_reaver_trait"));
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_rune_of_reaping_trait"));
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		items.equip(this.bbstories_renameItem(
			this.new("scripts/items/weapons/barbarians/axehammer"),
			"Gate-Biter",
			"A one-handed axehammer carried by the raider told to go first through palisades, doors and bad ideas.",
			300
		));
		items.equip(this.bbstories_renameItem(
			this.new("scripts/items/shields/wooden_shield"),
			"Palisade-Round",
			"A scarred round shield used to bully openings wide enough for the next killer."
		));
		items.addToBag(this.bbstories_renameItem(
			this.new("scripts/items/weapons/named/legend_named_heavy_throwing_axe"),
			"Breach-Call",
			"Heavy throwing axes used to announce the breach before the shield rush lands.",
			350
		));
		local armor = this.bbstories_makeArmor(
			"scripts/items/legend_armor/cloth/legend_armor_wanderers_coat",
			[
				"scripts/items/legend_armor/plate/legend_armor_scale_coat",
				"scripts/items/legend_armor/armor_upgrades/legend_barbarian_horn_upgrade"
			]
		);
		this.bbstories_renameItem(armor, "Gate-Warden Harness", "A broad-shouldered scale harness for the raider expected to hold the breach once it opens.");
		items.equip(armor);
		items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.barbarian_ritual_helmet]]));
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_threshold_trait");
		this.bbstories_autoSpendLevelUps(_bro, ["ms", "md", "fat", "hp", "res", "init", "rs", "rd"]);
	}

	function bbstories_setupReaverAlt( _bro )
	{
		_bro.setStartValuesEx([this.bbstories_pick(["barbarian_background", "wildman_background"])]);
		this.bbstories_replaceBackground(_bro, "reaver_alt");
		this.bbstories_rollBarbarianIdentity(_bro, ["Ash-Runner", "Lean-Hand", "Rook-Eye", "the Forked"]);
		_bro.setPlaceInFormation(8);
		this.bbstories_prepareActor(_bro, 12, 4);
		this.bbstories_prepareTalents(_bro, 2, 1, 2, 1, 1, 2, 0, 2);
		_bro.m.LifetimeStats.Kills = this.Math.rand(75, 120);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 14, 20);
		this.bbstories_addStat(p, "Bravery", 10, 14);
		this.bbstories_addStat(p, "Stamina", 18, 24);
		this.bbstories_addStat(p, "MeleeSkill", 10, 14);
		this.bbstories_addStat(p, "RangedSkill", 14, 20);
		this.bbstories_addStat(p, "MeleeDefense", 6, 10);
		this.bbstories_addStat(p, "Initiative", 16, 22);
		this.bbstories_setSpecs(_bro, ["IsSpecializedInAxes", "IsSpecializedInThrowing"]);
		::Legends.Traits.grant(_bro, ::Legends.Trait.Swift);
		::Legends.Traits.grant(_bro, ::Legends.Trait.EagleEyes);
		this.bbstories_addCommonRaiderPerks(_bro);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Bullseye);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Anticipation);
		::Legends.Perks.grant(_bro, ::Legends.Perk.FastAdaption);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Overwhelm);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Footwork);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Dodge);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecThrowing);
		::Legends.Perks.grant(_bro, ::Legends.Perk.SpecAxe);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Gifted);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Berserk);
		::Legends.Perks.grant(_bro, ::Legends.Perk.KillingFrenzy);
		::Legends.Perks.grant(_bro, ::Legends.Perk.Rotation);
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_winter_reaver_trait"));
		_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_far_toss_trait"));
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		items.equip(this.bbstories_renameItem(
			this.new("scripts/items/weapons/barbarians/crude_axe"),
			"Edge-Runner",
			"A light raider axe used once the javelins have already done their rude work."
		));
		items.equip(this.bbstories_renameItem(
			this.new("scripts/items/shields/wooden_shield"),
			"Ash-Board",
			"A rough shield meant to catch the answer after the first cast."
		));
		items.addToBag(this.bbstories_renameItem(
			this.new("scripts/items/weapons/barbarians/heavy_javelin"),
			"Grey-Sky Javelins",
			"A traveling set of javelins balanced for opening a fight from the flank."
		));
		items.addToBag(this.bbstories_renameItem(
			this.new("scripts/items/weapons/barbarians/heavy_throwing_axe"),
			"Trail-Cutters",
			"A second cast carried for shields, helmets and men foolish enough to keep running."
		));
		local armor = this.bbstories_makeArmor(
			"scripts/items/legend_armor/cloth/legend_armor_wanderers_coat",
			[
				"scripts/items/legend_armor/plate/legend_armor_leather_lamellar",
				"scripts/items/legend_armor/cloak/bbstories_storm_cloak_fur"
			]
		);
		this.bbstories_renameItem(armor, "Lean-Wolf Lamellar", "Lean lamellar and a light wolf mantle for a raider who expects the fight to stay in motion.");
		items.equip(armor);
		items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.leather_headband]]));
		this.bbstories_applySoulRune(_bro, "scripts/skills/traits/bbstories_rune_iceblood_trait");
		this.bbstories_autoSpendLevelUps(_bro, ["rs", "fat", "init", "md", "hp", "res", "ms", "rd"]);
	}

	function onSpawnAssets()
	{
		local roster = this.World.getPlayerRoster();
		for (local i = 0; i < 9; ++i)
		{
			local bro = roster.create("scripts/entity/tactical/player");
			bro.m.HireTime = this.Time.getVirtualTimeF();
		}

		local bros = roster.getAll();
		this.bbstories_setupLeader(bros[0]);
		this.bbstories_setupRuneSmith(bros[1]);
		this.bbstories_setupNakedBerserker(bros[2]);
		this.bbstories_setupHeavyAxe(bros[3]);
		this.bbstories_setupHeavyHammer(bros[4]);
		this.bbstories_setupThrower(bros[5]);
		this.bbstories_setupHoundRunner(bros[6]);
		this.bbstories_setupReaver(bros[7]);
		if (this.Math.rand(1, 100) <= 50)
		{
			this.bbstories_setupReaverAlt(bros[8]);
		}
		else
		{
			this.bbstories_setupHeavyAxeAlt(bros[8]);
		}

		foreach (bro in bros)
		{
			this.bbstories_finalizeBro(bro);
		}

		this.World.Assets.addBusinessReputation(this.m.StartingBusinessReputation);
		this.World.Assets.addMoralReputation(-55.0);
		this.World.Assets.m.Money += 600;
		this.World.Assets.m.ArmorParts += 110;
		this.World.Assets.m.Medicine += 65;
		this.World.Assets.m.Ammo += 90;
		this.World.Assets.getStash().add(this.new("scripts/items/supplies/smoked_ham_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/supplies/cured_venison_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/supplies/ground_grains_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/trade/furs_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/trade/furs_item"));
		this.bbstories_addPreferredRuneItem("scripts/items/misc/runeknights/rune_01_item", "scripts/items/misc/bbstories_rune_threshold_item");
		this.bbstories_addPreferredRuneItem("scripts/items/misc/runeknights/rune_02_item", "scripts/items/misc/bbstories_rune_unpassage_item");
		this.bbstories_addPreferredRuneItem("scripts/items/misc/runeknights/rune_03_item", "scripts/items/misc/bbstories_rune_warrior_king_item");
		this.bbstories_addPreferredRuneItem("scripts/items/misc/runeknights/rune_04_item", "scripts/items/misc/bbstories_rune_old_god_item");
		this.bbstories_addPreferredRuneItem("scripts/items/misc/runeknights/rune_05_item", "scripts/items/misc/bbstories_rune_deaths_door_item");
		this.bbstories_addPreferredRuneItem("scripts/items/misc/runeknights/rune_06_item", "scripts/items/misc/bbstories_rune_nemesis_item");
		this.bbstories_addPreferredRuneItem("scripts/items/misc/runeknights/rune_07_item", "scripts/items/misc/bbstories_rune_berserker_item");
		this.World.Assets.getStash().add(this.new("scripts/items/misc/bbstories_rune_stormcrow_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/misc/bbstories_rune_winterpath_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/misc/bbstories_rune_bloodwake_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/misc/bbstories_rune_iceblood_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/misc/bbstories_rune_ironvein_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/misc/bbstories_rune_of_blackice_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/misc/bbstories_rune_of_reaping_item"));
		this.World.Flags.set("HasLegendCampHunting", true);
		this.World.Flags.set("HasLegendCampGathering", true);
		this.World.Flags.set("HasLegendCampScouting", true);
		this.World.Flags.set("HasLegendCampCrafting", true);
		this.World.Flags.set("HasLegendCampTraining", true);
	}

	function onSpawnPlayer()
	{
		local randomVillage;
		local northernmostY = 0;

		for (local i = 0; i != this.World.EntityManager.getSettlements().len(); i = i)
		{
			local v = this.World.EntityManager.getSettlements()[i];

			if (v.getTile().SquareCoords.Y > northernmostY && !v.isMilitary() && !v.isIsolatedFromRoads() && v.getSize() <= 2)
			{
				northernmostY = v.getTile().SquareCoords.Y;
				randomVillage = v;
			}

			i = ++i;
		}

		randomVillage.setLastSpawnTimeToNow();
		local randomVillageTile = randomVillage.getTile();
		local navSettings = this.World.getNavigator().createSettings();
		navSettings.ActionPointCosts = this.Const.World.TerrainTypeNavCost_Flat;

		do
		{
			local x = this.Math.rand(this.Math.max(2, randomVillageTile.SquareCoords.X - 2), this.Math.min(this.Const.World.Settings.SizeX - 2, randomVillageTile.SquareCoords.X + 2));
			local y = this.Math.rand(this.Math.max(2, randomVillageTile.SquareCoords.Y - 2), this.Math.min(this.Const.World.Settings.SizeY - 2, randomVillageTile.SquareCoords.Y + 2));

			if (!this.World.isValidTileSquare(x, y))
			{
			}
			else
			{
				local tile = this.World.getTileSquare(x, y);

				if (tile.Type == this.Const.World.TerrainType.Ocean || tile.Type == this.Const.World.TerrainType.Shore || tile.IsOccupied)
				{
				}
				else if (tile.getDistanceTo(randomVillageTile) <= 1)
				{
				}
				else
				{
					local path = this.World.getNavigator().findPath(tile, randomVillageTile, navSettings, 0);

					if (!path.isEmpty())
					{
						randomVillageTile = tile;
						break;
					}
				}
			}
		}
		while (1);

		local attachedLocations = randomVillage.getAttachedLocations();
		local closest;
		local dist = 99999;

		foreach (a in attachedLocations)
		{
			if (a.getTile().getDistanceTo(randomVillageTile) < dist)
			{
				dist = a.getTile().getDistanceTo(randomVillageTile);
				closest = a;
			}
		}

		if (closest != null)
		{
			closest.setActive(false);
			closest.spawnFireAndSmoke();
		}

		local s = this.new("scripts/entity/world/settlements/situations/raided_situation");
		s.setValidForDays(6);
		randomVillage.addSituation(s);

		local nobles = this.World.FactionManager.getFactionsOfType(this.Const.FactionType.NobleHouse);
		local houses = [];

		foreach (n in nobles)
		{
			local nearest;
			local localDist = 9999;

			foreach (settlement in n.getSettlements())
			{
				local d = settlement.getTile().getDistanceTo(randomVillageTile);
				if (d < localDist)
				{
					localDist = d;
					nearest = settlement;
				}
			}

			houses.push({
				Faction = n,
				Dist = localDist
			});
		}

		houses.sort(function (_a, _b)
		{
			if (_a.Dist > _b.Dist) return 1;
			if (_a.Dist < _b.Dist) return -1;
			return 0;
		});

		for (local i = 0; i < 2; ++i)
		{
			houses[i].Faction.addPlayerRelation(-220.0, "You are considered murderous northern barbarians");
		}

		if (houses.len() > 2)
		{
			houses[2].Faction.addPlayerRelation(-60.0, "You are known as savage raiders");
		}

		this.World.State.m.Player = this.World.spawnEntity("scripts/entity/world/player_party", randomVillageTile.Coords.X, randomVillageTile.Coords.Y);
		this.World.Assets.updateLook(5);
		this.World.getCamera().setPos(this.World.State.m.Player.getPos());
		this.Time.scheduleEvent(this.TimeUnit.Real, 1000, function ( _tag )
		{
			this.Music.setTrackList(["music/barbarians_02.ogg"], this.Const.Music.CrossFadeTime);
			this.World.Events.fire("event.bbstories_barbarian_warband_intro");
		}, null);
	}

	function onInit()
	{
		this.starting_scenario.onInit();
		this.World.Flags.set("BBStoriesBarbarianWarbandOrigin", true);
	}

	function onCombatFinished()
	{
		local roster = this.World.getPlayerRoster().getAll();
		local avatarAlive = false;
		foreach (bro in roster)
		{
			if (bro == null || !bro.isAlive())
			{
				continue;
			}

			if (bro.getFlags().get("IsPlayerCharacter"))
			{
				avatarAlive = true;
			}

			if (bro.getSkills().hasSkill("trait.bbstories_rune_unpassage"))
			{
				bro.setHitpoints(this.Math.min(bro.getHitpointsMax(), bro.getHitpoints() + 10));
			}
		}
		return avatarAlive;
	}

	function onUpdateHiringRoster( _roster )
	{
		this.addBroToRoster(_roster, "barbarian_background", 60);
		this.addBroToRoster(_roster, "wildman_background", 34);
		this.addBroToRoster(_roster, "slave_barbarian_background", 24);
		this.addBroToRoster(_roster, "legend_berserker_background", 20);
		this.addBroToRoster(_roster, "killer_on_the_run_background", 14);
		this.addBroToRoster(_roster, "legend_runesmith_background", 10);
	}

	function onHiredByScenario( _bro )
	{
		if (this.bbstories_isFavoredBackground(_bro))
		{
			_bro.improveMood(1.5, "Thrilled to join a feared northman host");
		}
		else
		{
			_bro.worsenMood(1.5, "Distrusts the rune-scarred barbarians");
		}
	}

	function onGenerateBro( _bro )
	{
		if (this.bbstories_isFavoredBackground(_bro))
		{
			_bro.m.HiringCost = this.Math.floor(_bro.m.HiringCost * 0.65);
			_bro.getBaseProperties().DailyWageMult *= 0.75;
			if (this.Math.rand(1, 100) <= 35)
			{
				_bro.getSkills().add(this.new("scripts/skills/traits/bbstories_storm_hardened_trait"));
			}
		}
		else
		{
			_bro.m.HiringCost = this.Math.floor(_bro.m.HiringCost * 1.45);
			_bro.getBaseProperties().DailyWageMult *= 1.40;
		}
		_bro.getSkills().update();
	}

	function onBuildPerkTree( _background )
	{
		local id = _background.getID();
		local favored = id == "background.barbarian"
			|| id == "background.legend_berserker"
			|| id == "background.wildman"
			|| id == "background.killer_on_the_run"
			|| id == "background.slave_barbarian"
			|| id == "background.legend_runesmith";

		this.addScenarioPerk(_background, ::Const.Perks.PerkDefs.Pathfinder, 0, favored);
		this.addScenarioPerk(_background, ::Const.Perks.PerkDefs.Berserk, 0, favored);
	}
});
