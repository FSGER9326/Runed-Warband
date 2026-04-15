this.bbstories_runesmith_forge_event <- this.inherit("scripts/events/event", {
	m = { RuneSmith = null },

	function getRuneRewards()
	{
		return [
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
		];
	}

	function create()
	{
		this.m.ID = "event.bbstories_runesmith_forge";
		this.m.Title = "At Camp";
		this.m.Cooldown = 90.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "%runesmith% sits by the crafting fire with a hammer head wrapped in strips of blood-dark cloth. Around %himher% lie chips of old stone, a few scraps of quality metal and a row of teeth taken from the dead. %SPEECH_ON%The south leaves better bones than the north,%SPEECH_OFF% %runesmith% mutters. %SPEECH_ON%Give me tools and time, and I will cut one of them into something worth carrying.%SPEECH_OFF%",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{ Text = "Give the rune-smith what %heshe% needs.", function getResult( _event ) { return "B"; } },
				{ Text = "Save the tools.", function getResult( _event ) { return 0; } }
			]
		});
		this.m.Screens.push({
			ID = "B",
			Text = "The hammer rings late into the night. When the work is finally done, %runesmith% places a fresh black rune-stone in your palm. The cut marks are deeper and crueler than the old knight sigils your warband has scavenged before. It is still warm. Looking at it for too long makes your eyes itch. This is no camp trinket, but a true war-mark cut for one of your killers.",
			Image = "",
			List = [],
			Characters = [],
			Options = [ { Text = "Another mark for the warband.", function getResult( _event ) { return 0; } } ],
			function start( _event )
			{
				this.World.Assets.m.ArmorParts = this.Math.max(0, this.World.Assets.m.ArmorParts - 20);
				_event.World.Assets.getStash().add(_event.new(_event.pick(_event.getRuneRewards())));
			}
		});
	}
	function pick(_arr) { return _arr[this.Math.rand(0, _arr.len() - 1)]; }
	function onUpdateScore()
	{
		if (!this.World.Flags.get("BBStoriesBarbarianWarbandOrigin")) return;
		if (this.World.Assets.m.ArmorParts < 20) return;
		local roster = this.World.getPlayerRoster().getAll();
		foreach (bro in roster)
		{
			if (bro.getBackground() != null && bro.getBackground().getID() == "background.legend_runesmith")
			{
				this.m.RuneSmith = bro;
				this.m.Score = 11;
				return;
			}
		}
	}
	function onPrepareVariables( _vars )
	{
		if (this.m.RuneSmith != null)
		{
			_vars.push(["runesmith", this.m.RuneSmith.getName()]);
			_vars.push(["himher", this.m.RuneSmith.getGender() == 0 ? "him" : "her"]);
			_vars.push(["heshe", this.m.RuneSmith.getGender() == 0 ? "he" : "she"]);
		}
	}
	function onClear() { this.m.RuneSmith = null; }
});
