this.bbstories_vala_oath_event <- this.inherit("scripts/events/event", {
	m = {
		Vala = null
	},

	function create()
	{
		this.m.ID = "event.bbstories_vala_oath";
		this.m.Title = "An Oath in Ash";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_135.png[/img]The first hard night after the raid, the warband gathers around a low, ugly fire. The rune-smith heats black iron until it glows the color of old blood. No one laughs. No one needs to be told this is more than camp ritual.\n\n%vala% steps into the light with soot in %her% hair and ash on %her% cheeks. Rather than plead, %she% cuts %her% own palm and lets blood strike the iron. %SPEECH_ON%I will not ask for kindness. I offer usefulness. Spare my breath, and I will make the south profitable. Spare my life, and I will carry your omens, darken your roads, and bind my mark to yours until one of us is ash.%SPEECH_OFF%\n\nThe smith presses the first line into %her% flesh. The second goes into the staff. The smell is wet iron, burnt fur and something colder than either. When it is done, the Vala sways once, lifts the staff, and looks south as if the road had always been waiting.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "Bind her to the host and march.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
				local roster = this.World.getPlayerRoster().getAll();
				foreach (bro in roster)
				{
					if (bro.getBackground() != null && bro.getBackground().getID() == "background.bbstories_vala")
					{
						_event.m.Vala = bro;
						break;
					}
				}

				if (_event.m.Vala == null)
				{
					return;
				}

				_event.m.Vala.setTitle("the Oath-Ash");
				if (!_event.m.Vala.getSkills().hasSkill("trait.bbstories_rune_of_blackice"))
				{
					_event.m.Vala.getSkills().add(this.new("scripts/skills/traits/bbstories_rune_of_blackice_trait"));
				}
				if (!_event.m.Vala.getSkills().hasSkill("trait.bbstories_rune_bloodwake"))
				{
					_event.m.Vala.getSkills().add(this.new("scripts/skills/traits/bbstories_rune_bloodwake_trait"));
				}
				_event.m.Vala.getSkills().update();

				foreach (variant in [::Legends.Rune.LegendRswBleeding, ::Legends.Rune.LegendRsaEndurance, ::Legends.Rune.LegendRshPatience])
				{
					local rune = this.new("scripts/items/rune_sigils/legend_vala_inscription_token");
					rune.setRuneVariant(variant);
					rune.updateRuneSigilToken();
					this.World.Assets.getStash().add(rune);
				}

				this.World.Flags.set("BBStoriesValaOathDone", true);
				this.List.push({ id = 10, icon = "ui/icons/special.png", text = _event.m.Vala.getName() + " is marked with [color=%positive%]Black Ice[/color] and [color=%positive%]Bloodwake[/color]." });
				this.List.push({ id = 11, icon = "ui/items/rune_sigils/legend_vala_rune_sigil_01.png", text = "Dark inscribed gear-runes were added to the stash." });
			}
		});
	}

	function onUpdateScore()
	{
		if (!this.World.Flags.get("BBStoriesBarbarianWarbandOrigin")) return;
		if (!this.World.Flags.get("BBStoriesDarkValaStarter")) return;
		if (this.World.Flags.get("BBStoriesValaOathDone")) return;
		if (this.World.getTime().Days > 2) return;
		this.m.Score = 2500;
	}

	function onPrepareVariables( _vars )
	{
		if (this.m.Vala == null)
		{
			local roster = this.World.getPlayerRoster().getAll();
			foreach (bro in roster)
			{
				if (bro.getBackground() != null && bro.getBackground().getID() == "background.bbstories_vala")
				{
					this.m.Vala = bro;
					break;
				}
			}
		}
		if (this.m.Vala == null) return;
		_vars.push(["vala", this.m.Vala.getName()]);
		_vars.push(["her", this.m.Vala.getGender() == 0 ? "his" : "her"]);
		_vars.push(["she", this.m.Vala.getGender() == 0 ? "he" : "she"]);
	}

	function onClear()
	{
		this.m.Vala = null;
	}
});
