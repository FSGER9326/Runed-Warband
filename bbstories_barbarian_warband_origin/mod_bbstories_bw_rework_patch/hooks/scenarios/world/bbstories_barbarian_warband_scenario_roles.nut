::BBStoriesBWRP.HooksMod.hook("scripts/scenarios/world/bbstories_barbarian_warband_scenario", function(q) {
	q.bbstories_rpSetupAvatarStarter <- function(_bro, _formation = 4)
	{
		_bro.setStartValuesEx(["barbarian_background"], false, 0);
		this.bbstories_replaceBackground(_bro, "leader");
		this.bbstories_rollBarbarianIdentity(_bro, ["Rune-King", "Storm-Tyrant", "Skull-Tithe", "Crow-Father"]);
		_bro.getFlags().set("IsPlayerCharacter", true);
		_bro.setPlaceInFormation(_formation);
		_bro.getSprite("socket").setBrush("bust_base_wildmen_01");
		_bro.getSprite("miniboss").setBrush("bust_miniboss");
		this.bbstories_prepareActor(_bro, 20, 6);
		this.bbstories_prepareTalents(
			_bro,
			this.bbstories_rpRoll(2, 3),
			this.bbstories_rpRoll(2, 3),
			this.bbstories_rpRoll(2, 3),
			3,
			this.bbstories_rpRoll(2, 3),
			this.bbstories_rpRoll(0, 1),
			this.bbstories_rpRoll(0, 1),
			this.bbstories_rpRoll(1, 2)
		);
		_bro.m.LifetimeStats.Kills = this.bbstories_rpRoll(520, 700);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 46, 56);
		this.bbstories_addStat(p, "Bravery", 52, 62);
		this.bbstories_addStat(p, "Stamina", 44, 54);
		this.bbstories_addStat(p, "MeleeSkill", 34, 42);
		this.bbstories_addStat(p, "MeleeDefense", 20, 26);
		this.bbstories_addStat(p, "Initiative", 18, 24);
		this.bbstories_setSpecs(_bro, ["IsSpecializedInAxes", "IsSpecializedInMaces", "IsSpecializedInHammers", "IsSpecializedInPolearms", "IsSpecializedInThrowing", "IsSpecializedInSwords"]);
		foreach (trait in [::Legends.Trait.Player, ::Legends.Trait.Fearless, ::Legends.Trait.Strong, ::Legends.Trait.IronLungs, ::Legends.Trait.Brute, ::Legends.Trait.Huge, ::Legends.Trait.Determined, ::Legends.Trait.Survivor])
		{
			this.bbstories_rpGrantTraitConst(_bro, trait);
		}
		foreach (script in [
			"scripts/skills/traits/bbstories_avatar_of_ruin_trait",
			"scripts/skills/traits/bbstories_dread_warchief_trait",
			"scripts/skills/traits/bbstories_stone_sinew_trait",
			"scripts/skills/traits/bbstories_winter_reaver_trait",
			"scripts/skills/traits/bbstories_storm_hardened_trait"
		])
		{
			this.bbstories_rpAddScriptSkill(_bro, script);
		}
		this.bbstories_rpFillPerkFloor(_bro, [
			::Legends.Perk.Pathfinder,
			::Legends.Perk.QuickHands,
			::Legends.Perk.Recover,
			::Legends.Perk.Adrenaline,
			::Legends.Perk.HoldOut,
			::Legends.Perk.Brawny,
			::Legends.Perk.Berserk,
			::Legends.Perk.CripplingStrikes,
			::Legends.Perk.CoupDeGrace,
			::Legends.Perk.Underdog,
			::Legends.Perk.BattleForged,
			::Legends.Perk.Fearsome,
			::Legends.Perk.LegendMuscularity,
			::Legends.Perk.Gifted,
			::Legends.Perk.Colossus,
			::Legends.Perk.SteelBrow,
			::Legends.Perk.Rotation,
			::Legends.Perk.ReachAdvantage,
			::Legends.Perk.KillingFrenzy,
			::Legends.Perk.BattleFlow,
			::Legends.Perk.SpecAxe,
			::Legends.Perk.SpecPolearm,
			::Legends.Perk.HeadHunter,
			::Legends.Perk.LegendBerserkerRage
		], [
			::Legends.Perk.Relentless,
			::Legends.Perk.FastAdaption,
			::Legends.Perk.LegendSpecUnarmed,
			::Legends.Perk.LegendPugilist,
			::Legends.Perk.LegendPummelIntoSubmission,
			::Legends.Perk.SpecThrowing
		], 2, 4);
		::Legends.Actives.grant(_bro, ::Legends.Active.BarbarianFury);
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		items.equip(this.new("scripts/items/weapons/named/bbstories_runeking_runeaxe"));
		items.addToBag(this.bbstories_renameItem(this.new("scripts/items/weapons/named/legend_named_heavy_throwing_axe"), "Crow-Maw Axes", "Weighted throwing axes carried by the Rune-King for the ugly work of opening helmets and chasing runners.", 900));
		local body = this.bbstories_makeArmor("scripts/items/legend_armor/cloth/bbstories_runefather_mailcoat", [
			"scripts/items/legend_armor/plate/legend_armor_heavy_iron_armor",
			"scripts/items/legend_armor/armor_upgrades/legend_barbarian_horn_upgrade",
			"scripts/items/legend_armor/cloak/bbstories_warchief_whitewolf_mantle"
		]);
		this.bbstories_renameItem(body, "Mail of the Red King", "A runeforged wolf-lined harness layered in iron and hide for the tyrant who leads the host.");
		items.equip(body);
		local helmet = this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.heavy_horned_plate_helmet]]);
		this.bbstories_renameItem(helmet, "Crown of Black Ice", "A horned war-crown worn only by the man expected to survive the worst of the slaughter.");
		items.equip(helmet);
		foreach (rune in [
			"scripts/skills/traits/bbstories_rune_threshold_trait",
			"scripts/skills/traits/bbstories_rune_unpassage_trait",
			"scripts/skills/traits/bbstories_rune_warrior_king_trait",
			"scripts/skills/traits/bbstories_rune_old_god_trait",
			"scripts/skills/traits/bbstories_rune_deaths_door_trait",
			"scripts/skills/traits/bbstories_rune_nemesis_trait",
			"scripts/skills/traits/bbstories_rune_bloodwake_trait",
			"scripts/skills/traits/bbstories_rune_ironvein_trait"
		])
		{
			this.bbstories_applySoulRune(_bro, rune);
		}
		this.bbstories_rpAddScriptSkill(_bro, "scripts/skills/traits/bbstories_rune_of_reaping_trait");
		this.bbstories_rpAddScriptSkill(_bro, "scripts/skills/traits/bbstories_rune_of_blackice_trait");
		this.bbstories_autoSpendLevelUps(_bro, ["ms", "md", "fat", "hp", "res", "init", "rs", "rd"]);
	}

	q.bbstories_rpSetupBerserkerStarter <- function(_bro, _formation = 5)
	{
		_bro.setStartValuesEx(["legend_berserker_background"], false, 0);
		this.bbstories_replaceBackground(_bro, "berserker");
		this.bbstories_rollBarbarianIdentity(_bro, ["the Maddened", "the Red", "the Skinless", "the Howling"]);
		_bro.setPlaceInFormation(_formation);
		this.bbstories_prepareActor(_bro, this.bbstories_rpRoll(13, 14), 4);
		this.bbstories_prepareTalents(_bro, 3, this.bbstories_rpRoll(1, 2), this.bbstories_rpRoll(2, 3), this.bbstories_rpRoll(2, 3), this.bbstories_rpRoll(0, 1), 0, 0, this.bbstories_rpRoll(1, 2));
		_bro.m.LifetimeStats.Kills = this.bbstories_rpRoll(190, 280);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 26, 34);
		this.bbstories_addStat(p, "Bravery", 14, 22);
		this.bbstories_addStat(p, "Stamina", 26, 34);
		this.bbstories_addStat(p, "MeleeSkill", 22, 30);
		this.bbstories_addStat(p, "MeleeDefense", 8, 14);
		this.bbstories_addStat(p, "Initiative", 20, 28);
		this.bbstories_setSpecs(_bro, ["IsSpecializedInAxes", "IsSpecializedInFists"]);
		foreach (trait in [::Legends.Trait.Bloodthirsty, ::Legends.Trait.Huge, ::Legends.Trait.Mad, ::Legends.Trait.Brute, ::Legends.Trait.IronLungs, ::Legends.Trait.Drunkard])
		{
			this.bbstories_rpGrantTraitConst(_bro, trait);
		}
		if (this.Math.rand(1, 100) <= 45)
		{
			this.bbstories_rpGrantTraitConst(_bro, this.bbstories_pick([::Legends.Trait.Fat, ::Legends.Trait.Gluttonous]));
		}
		this.bbstories_rpAddScriptSkill(_bro, "scripts/skills/traits/bbstories_bloodmad_trait");
		this.bbstories_rpAddScriptSkill(_bro, "scripts/skills/traits/bbstories_storm_hardened_trait");
		this.bbstories_rpAddScriptSkill(_bro, "scripts/skills/perks/bbstories_berserker_flurry_perk");
		this.bbstories_rpFillPerkFloor(_bro, [
			::Legends.Perk.Pathfinder,
			::Legends.Perk.Recover,
			::Legends.Perk.Adrenaline,
			::Legends.Perk.HoldOut,
			::Legends.Perk.Berserk,
			::Legends.Perk.CripplingStrikes,
			::Legends.Perk.Nimble,
			::Legends.Perk.LegendUberNimble,
			::Legends.Perk.Colossus,
			::Legends.Perk.HeadHunter,
			::Legends.Perk.KillingFrenzy,
			::Legends.Perk.FastAdaption,
			::Legends.Perk.SpecAxe,
			::Legends.Perk.Underdog,
			::Legends.Perk.Fearsome,
			::Legends.Perk.LegendBerserkerRage,
			::Legends.Perk.LegendSpecDualWield,
			::Legends.Perk.LegendSpecUnarmed,
			::Legends.Perk.LegendPugilist,
			::Legends.Perk.LegendPummelIntoSubmission
		], [::Legends.Perk.Gifted, ::Legends.Perk.Dodge, ::Legends.Perk.Relentless, ::Legends.Perk.BattleFlow, ::Legends.Perk.FortifiedMind, ::Legends.Perk.CoupDeGrace], 1, 3);
		::Legends.Actives.grant(_bro, ::Legends.Active.BarbarianFury);
		::Legends.Actives.grant(_bro, ::Legends.Active.LegendKick);
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		items.equip(this.new("scripts/items/weapons/named/bbstories_berserker_main_axe"));
		items.equip(this.new("scripts/items/weapons/named/bbstories_berserker_offhand_axe"));
		this.bbstories_rpApplySoulRunePool(_bro, [
			"scripts/skills/traits/bbstories_rune_deaths_door_trait",
			"scripts/skills/traits/bbstories_rune_old_god_trait",
			"scripts/skills/traits/bbstories_rune_berserker_trait",
			"scripts/skills/traits/bbstories_rune_bloodwake_trait"
		], 4);
		this.bbstories_rpAddScriptSkill(_bro, "scripts/skills/traits/bbstories_rune_of_reaping_trait");
		this.bbstories_autoSpendLevelUps(_bro, ["ms", "hp", "fat", "init", "res", "md", "rs", "rd"]);
	}

	q.bbstories_rpSetupDarkValaStarter <- function(_bro, _formation = 10)
	{
		_bro.setStartValuesEx(["bbstories_vala_background"], false, 1);
		this.bbstories_replaceBackground(_bro, "vala");
		this.bbstories_rollBarbarianIdentity(_bro, ["Ash-Vala", "Oath-Seer", "Frost-Hex", "Cinder-Sibyl"], ["Ash-Vala", "Oath-Seer", "Frost-Hex", "Cinder-Sibyl"]);
		_bro.setPlaceInFormation(_formation);
		this.bbstories_prepareActor(_bro, this.bbstories_rpRoll(12, 13), 4);
		this.bbstories_prepareTalents(_bro, 1, 3, 2, this.bbstories_rpRoll(0, 1), this.bbstories_rpRoll(0, 1), 0, this.bbstories_rpRoll(1, 2), 3);
		_bro.m.LifetimeStats.Kills = this.bbstories_rpRoll(40, 80);
		local p = _bro.getBaseProperties();
		this.bbstories_addStat(p, "Hitpoints", 12, 18);
		this.bbstories_addStat(p, "Bravery", 34, 42);
		this.bbstories_addStat(p, "Stamina", 22, 30);
		this.bbstories_addStat(p, "MeleeSkill", 6, 12);
		this.bbstories_addStat(p, "MeleeDefense", 4, 8);
		this.bbstories_addStat(p, "RangedDefense", 8, 14);
		this.bbstories_addStat(p, "Initiative", 28, 36);
		foreach (trait in [::Legends.Trait.Determined, ::Legends.Trait.Fearless, ::Legends.Trait.Bright])
		{
			this.bbstories_rpGrantTraitConst(_bro, trait);
		}
		this.bbstories_rpAddScriptSkill(_bro, "scripts/skills/traits/bbstories_storm_hardened_trait");
		this.bbstories_rpFillPerkFloor(_bro, [
			::Legends.Perk.Pathfinder,
			::Legends.Perk.Recover,
			::Legends.Perk.Dodge,
			::Legends.Perk.Footwork,
			::Legends.Perk.Gifted,
			::Legends.Perk.FortifiedMind,
			::Legends.Perk.LegendValaThreads,
			::Legends.Perk.LegendValaPremonition,
			::Legends.Perk.LegendValaChantFury,
			::Legends.Perk.LegendValaChantDisharmony,
			::Legends.Perk.LegendValaTranceMalevolent,
			::Legends.Perk.LegendValaWarden,
			::Legends.Perk.LegendValaSpiritualBond,
			::Legends.Perk.LegendValaChantMastery
		], [::Legends.Perk.LegendValaTranceMastery, ::Legends.Perk.LegendValaChantSenses, ::Legends.Perk.Anticipation, ::Legends.Perk.LegendStaffBlock, ::Legends.Perk.LegendSpecStaffStun, ::Legends.Perk.Rotation], 1, 2);
		this.bbstories_clearEquipment(_bro);
		local items = _bro.getItems();
		items.equip(this.new("scripts/items/weapons/named/bbstories_dark_vala_staff"));
		items.equip(this.bbstories_makeArmor("scripts/items/legend_armor/cloth/bbstories_dark_vala_armor", ["scripts/items/legend_armor/cloak/bbstories_dark_vala_mantle"]));
		items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.leather_headband]]));
		this.bbstories_autoSpendLevelUps(_bro, ["res", "init", "fat", "rd", "hp", "md", "ms", "rs"]);
	}

	q.bbstories_rpSetupFlexStarter <- function(_bro, _pick, _gender, _formation)
	{
		switch (_pick.ID)
		{
			case "smith":
			{
				_bro.setStartValuesEx(["legend_runesmith_background"], false, _gender);
				this.bbstories_replaceBackground(_bro, "smith");
				this.bbstories_rollBarbarianIdentity(_bro, _pick.Variant == 0 ? ["Stone-Singer", "Rune-Breaker", "Iron-Chanter", "Mark-Cutter"] : ["Ash-Anvil", "Frost-Hammer", "the Cutter", "Coal-Voice"], ["Stone-Singer", "Rune-Breaker", "Iron-Chanter", "Mark-Cutter"]);
				_bro.setPlaceInFormation(_formation);
				this.bbstories_prepareActor(_bro, this.bbstories_rpRoll(13, 14), 4);
				this.bbstories_prepareTalents(_bro, 2, 2, 3, this.bbstories_rpRoll(2, 3), this.bbstories_rpRoll(1, 2), 0, 0, this.bbstories_rpRoll(0, 1));
				_bro.m.LifetimeStats.Kills = this.bbstories_rpRoll(150, 230);
				local p = _bro.getBaseProperties();
				this.bbstories_addStat(p, "Hitpoints", 24, 30);
				this.bbstories_addStat(p, "Bravery", 22, 30);
				this.bbstories_addStat(p, "Stamina", 28, 34);
				this.bbstories_addStat(p, "MeleeSkill", 20, 26);
				this.bbstories_addStat(p, "MeleeDefense", 12, 18);
				this.bbstories_setSpecs(_bro, ["IsSpecializedInHammers"]);
				foreach (trait in [::Legends.Trait.Determined, ::Legends.Trait.Tough, ::Legends.Trait.Strong, ::Legends.Trait.Survivor]) this.bbstories_rpGrantTraitConst(_bro, trait);
				foreach (script in ["scripts/skills/traits/bbstories_rune_crafter_trait", "scripts/skills/traits/bbstories_stone_sinew_trait", "scripts/skills/traits/bbstories_storm_hardened_trait"]) this.bbstories_rpAddScriptSkill(_bro, script);
				this.bbstories_rpFillPerkFloor(_bro, [::Legends.Perk.Pathfinder, ::Legends.Perk.QuickHands, ::Legends.Perk.Recover, ::Legends.Perk.Adrenaline, ::Legends.Perk.Brawny, ::Legends.Perk.BattleForged, ::Legends.Perk.CripplingStrikes, ::Legends.Perk.Colossus, ::Legends.Perk.SteelBrow, ::Legends.Perk.Gifted, ::Legends.Perk.Rotation, ::Legends.Perk.SpecHammer, ::Legends.Perk.Underdog], [::Legends.Perk.Fearsome, ::Legends.Perk.HoldOut, ::Legends.Perk.BattleFlow, ::Legends.Perk.FortifiedMind, ::Legends.Perk.CoupDeGrace, ::Legends.Perk.KillingFrenzy, ::Legends.Perk.Relentless], 1, 2);
				this.bbstories_clearEquipment(_bro);
				local items = _bro.getItems();
				items.equip(this.bbstories_renameItem(this.new("scripts/items/weapons/barbarians/skull_hammer"), _pick.Variant == 0 ? "Stone-Voice" : "Coal-Cant", "A rune-smith's hammer carried for splitting armor, jawbone and bad iron alike.", 400));
				items.equip(this.bbstories_renameItem(this.new("scripts/items/shields/wooden_shield"), _pick.Variant == 0 ? "Forge-Round" : "Anvil-Lid", "A scarred round shield the smith braces behind while he worries open weak seams in armor and bone."));
				local armor = this.bbstories_makeArmor("scripts/items/legend_armor/cloth/bbstories_runefather_mailcoat", ["scripts/items/legend_armor/plate/bbstories_runefather_armor", "scripts/items/legend_armor/cloak/bbstories_storm_cloak_heavy"]);
				this.bbstories_renameItem(armor, _pick.Variant == 0 ? "Warfather's Harness" : "Hammer-Seer's Harness", "A named rune-smith harness of wolf-lined mail, rare barbarian plate and a heavy mantle cut for bad weather and worse work.");
				items.equip(armor);
				items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.crude_metal_helmet]]));
				this.bbstories_rpApplySoulRunePool(_bro, ["scripts/skills/traits/bbstories_rune_threshold_trait", "scripts/skills/traits/bbstories_rune_warrior_king_trait", "scripts/skills/traits/bbstories_rune_ironvein_trait"], 3);
				this.bbstories_autoSpendLevelUps(_bro, ["ms", "fat", "hp", "md", "res", "init", "rs", "rd"]);
				break;
			}

			case "thrower":
			case "icebite":
			{
				local isScout = _pick.ID == "icebite";
				_bro.setStartValuesEx([this.bbstories_pick(["barbarian_background", "wildman_background"])], false, _gender);
				this.bbstories_replaceBackground(_bro, "thrower");
				this.bbstories_rollBarbarianIdentity(_bro, isScout ? ["Icebite", "Grey-Flight", "Snow-Cast", "Rime-Eye"] : ["Raven-Eye", "Far-Toss", "the Hawk", "Quickarm"], isScout ? ["Icebite", "Grey-Flight", "Snow-Cast", "Rime-Eye"] : ["Raven-Eye", "Far-Toss", "the Hawk", "Quickarm"]);
				_bro.setPlaceInFormation(_formation);
				this.bbstories_prepareActor(_bro, isScout ? 12 : this.bbstories_rpRoll(12, 13), 4);
				this.bbstories_prepareTalents(_bro, 1, 1, 2, this.bbstories_rpRoll(0, 1), this.bbstories_rpRoll(0, 1), 3, 2, this.bbstories_rpRoll(2, 3));
				_bro.m.LifetimeStats.Kills = this.bbstories_rpRoll(80, 145);
				local p = _bro.getBaseProperties();
				this.bbstories_addStat(p, "Hitpoints", 10, 16);
				this.bbstories_addStat(p, "Bravery", 10, 16);
				this.bbstories_addStat(p, "Stamina", 18, 24);
				this.bbstories_addStat(p, "MeleeSkill", isScout ? 10 : 8, isScout ? 16 : 12);
				this.bbstories_addStat(p, "RangedSkill", 22, 28);
				this.bbstories_addStat(p, "RangedDefense", 8, 12);
				this.bbstories_addStat(p, "Initiative", 18, 24);
				this.bbstories_setSpecs(_bro, ["IsSpecializedInThrowing"]);
				foreach (trait in [::Legends.Trait.EagleEyes, ::Legends.Trait.Swift]) this.bbstories_rpGrantTraitConst(_bro, trait);
				foreach (script in ["scripts/skills/traits/bbstories_far_toss_trait", "scripts/skills/traits/bbstories_storm_hardened_trait", "scripts/skills/traits/bbstories_winter_reaver_trait"]) this.bbstories_rpAddScriptSkill(_bro, script);
				this.bbstories_rpFillPerkFloor(_bro, [::Legends.Perk.Pathfinder, ::Legends.Perk.QuickHands, ::Legends.Perk.Recover, ::Legends.Perk.Bullseye, ::Legends.Perk.Anticipation, ::Legends.Perk.Berserk, ::Legends.Perk.SpecThrowing, ::Legends.Perk.Overwhelm, ::Legends.Perk.Footwork, ::Legends.Perk.Gifted, ::Legends.Perk.FastAdaption, ::Legends.Perk.Dodge], [::Legends.Perk.KillingFrenzy, ::Legends.Perk.LegendPerfectFocus, ::Legends.Perk.LegendBallistics, ::Legends.Perk.Relentless, ::Legends.Perk.Rotation, ::Legends.Perk.Adrenaline], 1, 2);
				this.bbstories_clearEquipment(_bro);
				local items = _bro.getItems();
				items.equip(isScout ? this.bbstories_renameItem(this.new("scripts/items/weapons/barbarians/heavy_javelin"), "White-Sky Javelins", "A scout's heavy javelins carried for cold clean first blood.") : this.new("scripts/items/weapons/named/bbstories_bloodhail_javelins"));
				items.equip(this.bbstories_renameItem(this.new("scripts/items/shields/buckler_shield"), isScout ? "Sleet-Lid" : "Crow-Lid", "A light buckler kept only to buy the thrower one more heartbeat before a quick-hand draw."));
				items.addToBag(this.bbstories_renameItem(this.new("scripts/items/weapons/barbarians/crude_axe"), isScout ? "Ice-Edge" : "Cold-Edge Sidearm", "A one-handed axe carried for the ugly moments when the range collapses."));
				items.addToBag(this.bbstories_renameItem(this.new("scripts/items/weapons/named/legend_named_heavy_throwing_axe"), isScout ? "Frost-Fall Axes" : "Ravenfall Axes", "Heavy axes for breaking shields and finishing what the first cast started.", 450));
				local armor = this.bbstories_makeArmor(isScout ? "scripts/items/legend_armor/cloth/legend_armor_wanderers_coat" : "scripts/items/legend_armor/cloth/legend_armor_sackcloth", [isScout ? "scripts/items/legend_armor/plate/legend_armor_leather_lamellar" : "scripts/items/legend_armor/plate/legend_armor_animal_hide_armor_reinforced", "scripts/items/legend_armor/cloak/bbstories_storm_cloak_fur"]);
				this.bbstories_renameItem(armor, isScout ? "Icebite Lamellar" : "Stormcrow Harness", "A layered skirmisher harness capped with a light mantle, meant for circling throws in bad weather.");
				items.equip(armor);
				items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.leather_headband]]));
				this.bbstories_rpApplySoulRunePool(_bro, ["scripts/skills/traits/bbstories_rune_stormcrow_trait", "scripts/skills/traits/bbstories_rune_winterpath_trait", "scripts/skills/traits/bbstories_rune_bloodwake_trait"], isScout ? 2 : 3);
				this.bbstories_autoSpendLevelUps(_bro, ["rs", "fat", "init", "rd", "hp", "res", "ms", "md"]);
				break;
			}

			case "hound":
			{
				_bro.setStartValuesEx(["barbarian_background"], false, _gender);
				this.bbstories_replaceBackground(_bro, "hound");
				this.bbstories_rollBarbarianIdentity(_bro, ["Wolf-Blood", "Hound-Born", "the Runner", "the Snapjaw"], ["Wolf-Blood", "Hound-Born", "the Runner", "the Snapjaw"]);
				_bro.setPlaceInFormation(_formation);
				this.bbstories_prepareActor(_bro, this.bbstories_rpRoll(12, 13), 4);
				this.bbstories_prepareTalents(_bro, this.bbstories_rpRoll(1, 2), this.bbstories_rpRoll(1, 2), 2, 2, this.bbstories_rpRoll(1, 2), 0, 0, 3);
				_bro.m.LifetimeStats.Kills = this.bbstories_rpRoll(75, 120);
				local p = _bro.getBaseProperties();
				this.bbstories_addStat(p, "Hitpoints", 16, 22);
				this.bbstories_addStat(p, "Bravery", 12, 18);
				this.bbstories_addStat(p, "Stamina", 18, 24);
				this.bbstories_addStat(p, "MeleeSkill", 14, 20);
				this.bbstories_addStat(p, "MeleeDefense", 8, 12);
				this.bbstories_addStat(p, "Initiative", 18, 24);
				this.bbstories_setSpecs(_bro, ["IsSpecializedInAxes"]);
				foreach (trait in [::Legends.Trait.Fearless, ::Legends.Trait.Swift]) this.bbstories_rpGrantTraitConst(_bro, trait);
				foreach (script in ["scripts/skills/traits/bbstories_packkiller_trait", "scripts/skills/traits/bbstories_winter_reaver_trait", "scripts/skills/traits/bbstories_storm_hardened_trait"]) this.bbstories_rpAddScriptSkill(_bro, script);
				this.bbstories_rpFillPerkFloor(_bro, [::Legends.Perk.Pathfinder, ::Legends.Perk.QuickHands, ::Legends.Perk.Recover, ::Legends.Perk.Berserk, ::Legends.Perk.SpecAxe, ::Legends.Perk.FastAdaption, ::Legends.Perk.Overwhelm, ::Legends.Perk.Footwork, ::Legends.Perk.Dodge, ::Legends.Perk.Rotation, ::Legends.Perk.LegendDogHandling, ::Legends.Perk.LegendDogWhisperer, ::Legends.Perk.LegendDogMaster, ::Legends.Perk.LegendPackleader], [::Legends.Perk.Gifted, ::Legends.Perk.KillingFrenzy, ::Legends.Perk.Adrenaline, ::Legends.Perk.HoldOut, ::Legends.Perk.Relentless], 1, 2);
				this.bbstories_clearEquipment(_bro);
				local items = _bro.getItems();
				items.equip(this.new("scripts/items/accessory/bbstories_packalpha_white_wolf_item"));
				items.equip(this.bbstories_renameItem(this.new("scripts/items/weapons/barbarians/axehammer"), _pick.Variant == 0 ? "Frostbite" : "Pack-Render", "A one-handed axehammer built for a runner who finishes prey after the wolf drags it down.", 250));
				items.equip(this.bbstories_renameItem(this.new("scripts/items/shields/wooden_shield"), _pick.Variant == 0 ? "Hide-Round" : "Pale-Round", "A rough round shield for keeping the handler on his feet while the white wolf tears into the line."));
				local armor = this.bbstories_makeArmor("scripts/items/legend_armor/cloth/legend_armor_sackcloth_tattered", ["scripts/items/legend_armor/plate/legend_armor_thick_furs_armor", "scripts/items/legend_armor/cloak/bbstories_packmaster_whitewolf_mantle"]);
				this.bbstories_renameItem(armor, "Packmaster's Hide", "A fur-heavy beastmaster harness wrapped in pale wolf hide so handler and pack look cut from the same winter.");
				items.equip(armor);
				items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.beastmasters_headpiece]]));
				this.bbstories_rpApplySoulRunePool(_bro, ["scripts/skills/traits/bbstories_rune_winterpath_trait", "scripts/skills/traits/bbstories_rune_iceblood_trait"], 2);
				this.bbstories_autoSpendLevelUps(_bro, ["ms", "md", "fat", "init", "hp", "res", "rs", "rd"]);
				break;
			}

			case "heavy_axe":
			case "chain_hewer":
			{
				local isChainHewer = _pick.ID == "chain_hewer";
				_bro.setStartValuesEx(["barbarian_background"], false, _gender);
				this.bbstories_replaceBackground(_bro, isChainHewer ? "heavy_axe_alt" : "heavy_axe");
				this.bbstories_rollBarbarianIdentity(_bro, isChainHewer ? ["Chain-Hewer", "Rib-Hook", "Iron-Tide", "Split-Wrist"] : ["Bone-Breaker", "Helm-Splitter", "the Crusher", "the Bitter"], isChainHewer ? ["Chain-Hewer", "Rib-Hook", "Iron-Tide", "Split-Wrist"] : ["Bone-Breaker", "Helm-Splitter", "the Crusher", "the Bitter"]);
				_bro.setPlaceInFormation(_formation);
				this.bbstories_prepareActor(_bro, this.bbstories_rpRoll(12, 14), 4);
				this.bbstories_prepareTalents(_bro, this.bbstories_rpRoll(2, 3), this.bbstories_rpRoll(1, 2), 3, this.bbstories_rpRoll(2, 3), 2, 0, 0, this.bbstories_rpRoll(0, 1));
				_bro.m.LifetimeStats.Kills = this.bbstories_rpRoll(100, 165);
				local p = _bro.getBaseProperties();
				this.bbstories_addStat(p, "Hitpoints", 22, 30);
				this.bbstories_addStat(p, "Bravery", 12, 18);
				this.bbstories_addStat(p, "Stamina", 24, 32);
				this.bbstories_addStat(p, "MeleeSkill", 18, 24);
				this.bbstories_addStat(p, "MeleeDefense", 10, 16);
				this.bbstories_setSpecs(_bro, ["IsSpecializedInAxes"]);
				foreach (trait in [::Legends.Trait.Brute, ::Legends.Trait.Strong]) this.bbstories_rpGrantTraitConst(_bro, trait);
				foreach (script in ["scripts/skills/traits/bbstories_stone_sinew_trait", "scripts/skills/traits/bbstories_winter_reaver_trait", "scripts/skills/traits/bbstories_storm_hardened_trait"]) this.bbstories_rpAddScriptSkill(_bro, script);
				this.bbstories_rpFillPerkFloor(_bro, [::Legends.Perk.Pathfinder, ::Legends.Perk.Recover, ::Legends.Perk.Brawny, ::Legends.Perk.Underdog, ::Legends.Perk.BattleForged, ::Legends.Perk.Colossus, ::Legends.Perk.SteelBrow, ::Legends.Perk.Gifted, ::Legends.Perk.SpecAxe, ::Legends.Perk.ReachAdvantage, ::Legends.Perk.KillingFrenzy, ::Legends.Perk.Berserk, ::Legends.Perk.BattleFlow], [::Legends.Perk.Fearsome, ::Legends.Perk.HoldOut, ::Legends.Perk.Adrenaline, ::Legends.Perk.CripplingStrikes, ::Legends.Perk.CoupDeGrace, ::Legends.Perk.Rotation, ::Legends.Perk.FortifiedMind], 0, 2);
				this.bbstories_clearEquipment(_bro);
				local items = _bro.getItems();
				items.equip(this.bbstories_renameItem(this.new("scripts/items/weapons/barbarians/heavy_rusty_axe"), isChainHewer ? "Chain-Hewer" : "Bone-Harvest", isChainHewer ? "A brutal long-hafted axe carried by the man expected to hook armor apart and drag the line open." : "A heavy barbarian axe kept sharp enough to open helms with the first committed stroke.", 300));
				local armor = this.bbstories_makeArmor(isChainHewer ? "scripts/items/legend_armor/cloth/legend_armor_wanderers_coat" : "scripts/items/legend_armor/cloth/legend_armor_sackcloth_patched", [isChainHewer ? "scripts/items/legend_armor/plate/legend_armor_scale_coat" : "scripts/items/legend_armor/plate/legend_armor_thick_plated_barbarian_armor", "scripts/items/legend_armor/armor_upgrades/legend_barbarian_horn_upgrade"]);
				this.bbstories_renameItem(armor, isChainHewer ? "Chain-Hewer Harness" : "Horn-Skinned Plate", "A savage front-rank harness built for men who solve fights with committed charges.");
				items.equip(armor);
				items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.crude_faceguard_helmet]]));
				this.bbstories_rpApplySoulRunePool(_bro, ["scripts/skills/traits/bbstories_rune_ironvein_trait", "scripts/skills/traits/bbstories_rune_threshold_trait", "scripts/skills/traits/bbstories_rune_of_reaping_trait"], isChainHewer ? 2 : 1);
				this.bbstories_autoSpendLevelUps(_bro, ["ms", "md", "fat", "hp", "res", "init", "rs", "rd"]);
				break;
			}

			case "heavy_hammer":
			case "skull_taker":
			{
				local isSkullTaker = _pick.ID == "skull_taker";
				_bro.setStartValuesEx(["slave_barbarian_background"], false, _gender);
				this.bbstories_replaceBackground(_bro, "hammer");
				this.bbstories_rollBarbarianIdentity(_bro, isSkullTaker ? ["Skull-Taker", "Chain-Biter", "Ash-Ribs", "the Bound"] : ["the Unbroken", "Chain-Biter", "Iron-Ribs", "the Bound"], isSkullTaker ? ["Skull-Taker", "Chain-Biter", "Ash-Ribs", "the Bound"] : ["the Unbroken", "Chain-Biter", "Iron-Ribs", "the Bound"]);
				_bro.setPlaceInFormation(_formation);
				this.bbstories_prepareActor(_bro, this.bbstories_rpRoll(12, 14), 4);
				this.bbstories_prepareTalents(_bro, this.bbstories_rpRoll(2, 3), this.bbstories_rpRoll(1, 2), 3, this.bbstories_rpRoll(2, 3), 2, 0, 0, this.bbstories_rpRoll(0, 1));
				_bro.m.LifetimeStats.Kills = this.bbstories_rpRoll(90, 155);
				local p = _bro.getBaseProperties();
				this.bbstories_addStat(p, "Hitpoints", 22, 30);
				this.bbstories_addStat(p, "Bravery", 10, 16);
				this.bbstories_addStat(p, "Stamina", 24, 32);
				this.bbstories_addStat(p, "MeleeSkill", 16, 22);
				this.bbstories_addStat(p, "MeleeDefense", 10, 16);
				this.bbstories_setSpecs(_bro, ["IsSpecializedInHammers"]);
				foreach (trait in [::Legends.Trait.Deathwish, ::Legends.Trait.Tough]) this.bbstories_rpGrantTraitConst(_bro, trait);
				foreach (script in ["scripts/skills/traits/bbstories_stone_sinew_trait", "scripts/skills/traits/bbstories_storm_hardened_trait"]) this.bbstories_rpAddScriptSkill(_bro, script);
				this.bbstories_rpFillPerkFloor(_bro, [::Legends.Perk.Pathfinder, ::Legends.Perk.Recover, ::Legends.Perk.Brawny, ::Legends.Perk.BattleForged, ::Legends.Perk.Underdog, ::Legends.Perk.CripplingStrikes, ::Legends.Perk.Colossus, ::Legends.Perk.SteelBrow, ::Legends.Perk.Gifted, ::Legends.Perk.SpecHammer, ::Legends.Perk.KillingFrenzy, ::Legends.Perk.Berserk, ::Legends.Perk.BattleFlow], [::Legends.Perk.Fearsome, ::Legends.Perk.HoldOut, ::Legends.Perk.Adrenaline, ::Legends.Perk.CoupDeGrace, ::Legends.Perk.FortifiedMind, ::Legends.Perk.Rotation, ::Legends.Perk.Relentless], 0, 2);
				this.bbstories_clearEquipment(_bro);
				local items = _bro.getItems();
				local hammer = this.new(isSkullTaker ? "scripts/items/weapons/barbarians/two_handed_spiked_mace" : "scripts/items/weapons/barbarians/skull_hammer");
				this.bbstories_renameItem(hammer, isSkullTaker ? "Oath-Crusher" : "Thrall-Breaker", isSkullTaker ? "A spiked mace reserved for enemies who thought armor or rank would save them." : "A skull hammer used for breaking shields, chains and the men hiding behind both.", 300);
				items.equip(hammer);
				local armor = this.bbstories_makeArmor("scripts/items/legend_armor/cloth/legend_armor_sackcloth", ["scripts/items/legend_armor/plate/legend_armor_heavy_iron_armor", "scripts/items/legend_armor/cloak/bbstories_trophy_straps"]);
				this.bbstories_renameItem(armor, isSkullTaker ? "Skull-Caller Harness" : "Chain-Ripper Harness", "Heavy iron armor wrapped in a trophy mantle so the hammerman arrives looking like the lesson before the first blow lands.");
				items.equip(armor);
				items.equip(this.Const.World.Common.pickHelmet([[1, ::Legends.Helmet.Barbarian.closed_scrap_metal_helmet]]));
				this.bbstories_rpApplySoulRunePool(_bro, ["scripts/skills/traits/bbstories_rune_unpassage_trait", "scripts/skills/traits/bbstories_rune_ironvein_trait", "scripts/skills/traits/bbstories_rune_threshold_trait"], 2);
				this.bbstories_autoSpendLevelUps(_bro, ["ms", "md", "fat", "hp", "res", "init", "rs", "rd"]);
				break;
			}

			case "shock_reaver":
			case "gate_reaver":
			case "lean_reaver":
			case "stormboard":
			{
				local archetype = _pick.ID;
				_bro.setStartValuesEx([this.bbstories_pick(["barbarian_background", "wildman_background", "slave_barbarian_background"])], false, _gender);
				this.bbstories_replaceBackground(_bro, archetype == "gate_reaver" ? "heavy_axe_alt" : (archetype == "lean_reaver" ? "reaver_alt" : "reaver"));
				local titles = archetype == "gate_reaver" ? ["Gate-Reaver", "Palisade-Cutter", "Split-Oath", "the Reach"] : archetype == "lean_reaver" ? ["Ash-Runner", "Lean-Hand", "Rook-Eye", "the Forked"] : archetype == "stormboard" ? ["Stormboard", "Sleet-Rush", "Board-Sprinter", "the White Gust"] : ["the Reaver", "the Lean", "the Eager", "the Raider"];
				this.bbstories_rollBarbarianIdentity(_bro, titles, titles);
				_bro.setPlaceInFormation(_formation);
				this.bbstories_prepareActor(_bro, this.bbstories_rpRoll(12, 14), 4);
				this.bbstories_prepareTalents(_bro, this.bbstories_rpRoll(1, 2), this.bbstories_rpRoll(1, 2), 2, this.bbstories_rpRoll(2, 3), this.bbstories_rpRoll(1, 2), 0, this.bbstories_rpRoll(0, 1), this.bbstories_rpRoll(2, 3));
				_bro.m.LifetimeStats.Kills = this.bbstories_rpRoll(85, 140);
				local p = _bro.getBaseProperties();
				this.bbstories_addStat(p, "Hitpoints", 16, 24);
				this.bbstories_addStat(p, "Bravery", 12, 18);
				this.bbstories_addStat(p, "Stamina", 20, 28);
				this.bbstories_addStat(p, "MeleeSkill", 18, 24);
				this.bbstories_addStat(p, "MeleeDefense", 14, 20);
				this.bbstories_addStat(p, "Initiative", 22, 30);
				this.bbstories_setSpecs(_bro, ["IsSpecializedInAxes"]);
				this.bbstories_rpGrantTraitPool(_bro, [::Legends.Trait.Swift, ::Legends.Trait.Brute, ::Legends.Trait.Determined, ::Legends.Trait.Fearless, ::Legends.Trait.Tough], 2);
				foreach (script in ["scripts/skills/traits/bbstories_winter_reaver_trait", "scripts/skills/traits/bbstories_northern_storm_wind_trait", "scripts/skills/traits/bbstories_storm_hardened_trait"]) this.bbstories_rpAddScriptSkill(_bro, script);
				this.bbstories_rpFillPerkFloor(_bro, [::Legends.Perk.Pathfinder, ::Legends.Perk.QuickHands, ::Legends.Perk.Recover, ::Legends.Perk.Dodge, ::Legends.Perk.Footwork, ::Legends.Perk.Rotation, ::Legends.Perk.Adrenaline, ::Legends.Perk.Berserk, ::Legends.Perk.KillingFrenzy, ::Legends.Perk.Overwhelm, ::Legends.Perk.Gifted, ::Legends.Perk.SpecAxe], [::Legends.Perk.FastAdaption, ::Legends.Perk.Relentless, ::Legends.Perk.Anticipation, ::Legends.Perk.HoldOut, ::Legends.Perk.CoupDeGrace, ::Legends.Perk.Fearsome, ::Legends.Perk.NineLives], 0, 2);
				this.bbstories_clearEquipment(_bro);
				local items = _bro.getItems();
				local useAxehammer = archetype == "gate_reaver" || archetype == "stormboard";
				items.equip(this.bbstories_renameItem(this.new(useAxehammer ? "scripts/items/weapons/barbarians/axehammer" : "scripts/items/weapons/barbarians/crude_axe"), archetype == "gate_reaver" ? "Gate-Biter" : (archetype == "lean_reaver" ? "Edge-Runner" : (archetype == "stormboard" ? "Storm-Tooth" : "Raid-Taker")), "A one-handed raider's weapon chosen for fast ugly work in the crush.", 300));
				items.equip(this.bbstories_renameItem(this.new("scripts/items/shields/wooden_shield"), archetype == "gate_reaver" ? "Palisade-Round" : (archetype == "lean_reaver" ? "Ash-Board" : (archetype == "stormboard" ? "Storm-Board" : "Board-Biter")), "A scarred round shield built to crash forward until the shock-raider can start cutting."));
				local armor = null;
				if (archetype == "gate_reaver")
				{
					armor = this.bbstories_makeArmor("scripts/items/legend_armor/cloth/legend_armor_wanderers_coat", ["scripts/items/legend_armor/plate/legend_armor_scale_coat", "scripts/items/legend_armor/armor_upgrades/legend_barbarian_horn_upgrade"]);
					this.bbstories_renameItem(armor, "Gate-Warden Harness", "A broad-shouldered scale harness for the raider expected to hold the breach once it opens.");
				}
				else if (archetype == "lean_reaver")
				{
					armor = this.bbstories_makeArmor("scripts/items/legend_armor/cloth/legend_armor_wanderers_coat", ["scripts/items/legend_armor/plate/legend_armor_leather_lamellar", "scripts/items/legend_armor/cloak/bbstories_storm_cloak_fur"]);
					this.bbstories_renameItem(armor, "Lean-Wolf Lamellar", "Lean lamellar and a light wolf mantle for a raider who expects the fight to stay in motion.");
				}
				else if (archetype == "stormboard")
				{
					armor = this.bbstories_makeArmor("scripts/items/legend_armor/cloth/legend_armor_sackcloth", ["scripts/items/legend_armor/plate/legend_armor_animal_hide_armor_reinforced", "scripts/items/legend_armor/cloak/bbstories_storm_cloak_fur"]);
					this.bbstories_renameItem(armor, "Stormboard Harness", "A light layered harness and skirmish mantle for a raider who wants the first rush before the enemy sets itself.");
				}
				else
				{
					armor = this.bbstories_makeArmor("scripts/items/legend_armor/cloth/legend_armor_sackcloth_tattered", ["scripts/items/legend_armor/plate/legend_armor_hide_and_bone_armor", "scripts/items/legend_armor/cloak/legend_direwolf_pelt_cloak"]);
					this.bbstories_renameItem(armor, "Raid-Fur Harness", "Hide, bone and direwolf pelt layered for a shield-raider who expects to start ugly and stay there.");
				}
				items.equip(armor);
				items.equip(this.Const.World.Common.pickHelmet([[1, archetype == "stormboard" ? ::Legends.Helmet.Barbarian.leather_headband : (archetype == "gate_reaver" ? ::Legends.Helmet.Barbarian.barbarian_ritual_helmet : ::Legends.Helmet.Barbarian.bear_headpiece)]]));
				this.bbstories_rpApplySoulRunePool(_bro, ["scripts/skills/traits/bbstories_rune_winterpath_trait", "scripts/skills/traits/bbstories_rune_iceblood_trait", "scripts/skills/traits/bbstories_rune_bloodwake_trait"], 2);
				this.bbstories_autoSpendLevelUps(_bro, ["ms", "md", "fat", "init", "hp", "res", "rs", "rd"]);
				break;
			}
		}
	}
});
