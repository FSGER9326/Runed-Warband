::BBStoriesBWRP.HooksMod.hook("scripts/scenarios/world/bbstories_barbarian_warband_scenario", function(q) {
	q.create = @(__original) function()
	{
		__original();
		this.m.Description = "[p=c][img]gfx/ui/events/event_135.png[/img][/p][p]You do not come south as a half-starved splinter of raiders. You come with a real warband: ten northern killers hardened by winter trails, feud killings, rune-cut iron and the long discipline of surviving together. At its head stands an old war-chief marked as the company avatar, behind him a shifting host of berserkers, shield-raiders, scouts, hound-runners, crushers, a rune-smith and a dark vala taken alive from the ashes of a burning village.\n\n[color=#bcad8c]Terrifying Host:[/color] Start with a full ten-body barbarian warband: the Avatar, a male berserker, a female dark vala and seven elite flex starters rolled from themed archetype pools.\n[color=#bcad8c]No Opening Chores:[/color] Starting brothers begin with their levels already resolved. No attribute points are left unspent.\n[color=#bcad8c]Rune-Cut Wargear:[/color] Begin with the built-in BBStories soul-rune family, named starting gear and real attachable Legends inscription runes in your stash.\n[color=#bcad8c]Storm-Hardened:[/color] Your starting men are resistant to harsh weather and built to keep moving when bad ground and worse skies slow everyone else.\n[color=#bcad8c]Savage Draw:[/color] Barbarians, wildmen, slave barbarians, berserkers and rune-smiths are far more likely to appear for hire and are cheaper to recruit.\n[color=#bcad8c]Outlaws:[/color] Nearby nobles despise you from the start. If your war-chief dies, the campaign ends.[/p]";
		this.m.StartingRosterTier = this.Const.Roster.getTierForSize(10);
	}

	q.onSpawnAssets = @(__original) function()
	{
		local roster = this.World.getPlayerRoster();
		for (local i = 0; i < 10; ++i)
		{
			local bro = roster.create("scripts/entity/tactical/player");
			bro.m.HireTime = this.Time.getVirtualTimeF();
		}

		local bros = roster.getAll();
		this.bbstories_rpSetupAvatarStarter(bros[0], 4);
		this.bbstories_rpSetupBerserkerStarter(bros[1], 5);
		this.bbstories_rpSetupDarkValaStarter(bros[2], 10);

		local flexPicks = this.bbstories_rpPickFlexArchetypes();
		local frontPositions = [1, 2, 3, 13];
		local shockPositions = [0, 6, 7, 8];
		local specialistPositions = [9, 11, 12];

		for (local i = 0; i < flexPicks.len(); ++i)
		{
			local pick = flexPicks[i];
			local formation = 8;
			if (pick.Category == "frontliner")
			{
				formation = frontPositions[0];
				frontPositions.remove(0);
			}
			else if (pick.Category == "shock")
			{
				formation = shockPositions[0];
				shockPositions.remove(0);
			}
			else
			{
				formation = specialistPositions[0];
				specialistPositions.remove(0);
			}

			this.bbstories_rpSetupFlexStarter(bros[i + 3], pick, this.Math.rand(0, 1), formation);
		}

		foreach (bro in bros)
		{
			this.bbstories_finalizeBro(bro);
		}

		this.World.Assets.addBusinessReputation(this.m.StartingBusinessReputation);
		this.World.Assets.addMoralReputation(-55.0);
		this.World.Assets.m.Money += 700;
		this.World.Assets.m.ArmorParts += 120;
		this.World.Assets.m.Medicine += 70;
		this.World.Assets.m.Ammo += 100;
		this.World.Assets.getStash().add(this.new("scripts/items/supplies/smoked_ham_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/supplies/cured_venison_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/supplies/ground_grains_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/trade/furs_item"));
		this.World.Assets.getStash().add(this.new("scripts/items/trade/furs_item"));
		foreach (script in [
			"scripts/items/misc/bbstories_rune_threshold_item",
			"scripts/items/misc/bbstories_rune_unpassage_item",
			"scripts/items/misc/bbstories_rune_warrior_king_item",
			"scripts/items/misc/bbstories_rune_old_god_item",
			"scripts/items/misc/bbstories_rune_deaths_door_item",
			"scripts/items/misc/bbstories_rune_nemesis_item",
			"scripts/items/misc/bbstories_rune_berserker_item",
			"scripts/items/misc/bbstories_rune_stormcrow_item",
			"scripts/items/misc/bbstories_rune_winterpath_item",
			"scripts/items/misc/bbstories_rune_bloodwake_item",
			"scripts/items/misc/bbstories_rune_iceblood_item",
			"scripts/items/misc/bbstories_rune_ironvein_item",
			"scripts/items/misc/bbstories_rune_of_blackice_item",
			"scripts/items/misc/bbstories_rune_of_reaping_item"
		])
		{
			this.World.Assets.getStash().add(this.new(script));
		}
		this.bbstories_rpAddStarterGearRunes();
		this.World.Flags.set("BBStoriesValaResolved", true);
		this.World.Flags.set("BBStoriesDarkValaStarter", true);
		this.World.Flags.set("BBStoriesValaOathDone", false);
		this.World.Flags.set("HasLegendCampHunting", true);
		this.World.Flags.set("HasLegendCampGathering", true);
		this.World.Flags.set("HasLegendCampScouting", true);
		this.World.Flags.set("HasLegendCampCrafting", true);
		this.World.Flags.set("HasLegendCampTraining", true);
	}

	q.onInit = @(__original) function()
	{
		__original();
		this.World.Flags.set("BBStoriesDarkValaStarter", false);
	}
});
