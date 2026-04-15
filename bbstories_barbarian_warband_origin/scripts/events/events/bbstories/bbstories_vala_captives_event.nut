this.bbstories_vala_captives_event <- this.inherit("scripts/events/event", {
	m = { Vala = null },
	function create()
	{
		this.m.ID = "event.bbstories_vala_captives";
		this.m.Title = "At the Raid Fires";
		this.m.Cooldown = 9999.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "The last farm still spits smoke when a woman in dark furs is shoved before the fire. She does not plead like the others. She looks at the dead, then at your war-chief, and finally at the knot of captives taken from the burning hall. %SPEECH_ON%You kill me and gain one corpse. You spare me and gain a road south.%SPEECH_OFF% She says there are southern markets that pay well for northern flesh, and that she can guide the band through weather, omen and bad ground if you let her live. The men laugh at first. They stop laughing when the wind changes and every torch in camp gutters at once.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{ Text = "Spare the vala. Take the captives south and turn misery into silver.", function getResult(_event) { return "B"; } },
				{ Text = "Take the vala, but slit the captives and march on unburdened.", function getResult(_event) { return "C"; } },
				{ Text = "Kill her with the rest.", function getResult(_event) { this.World.Flags.set("BBStoriesValaResolved", true); return 0; } }
			],
			function start( _event )
			{
				local roster = this.World.getTemporaryRoster();
				local femaleNames = ("CharacterNamesFemaleNorse" in this.Const.Strings) ? this.Const.Strings.CharacterNamesFemaleNorse : this.Const.Strings.CharacterNamesFemale;
				_event.m.Vala = roster.create("scripts/entity/tactical/player");
				_event.m.Vala.setStartValuesEx(["bbstories_vala_background"]);
				_event.m.Vala.setName(femaleNames[this.Math.rand(0, femaleNames.len() - 1)]);
				_event.m.Vala.setTitle("Ash-Vala");
				_event.m.Vala.m.HireTime = this.Time.getVirtualTimeF();
				_event.m.Vala.m.XP = this.Const.LevelXP[8];
				_event.m.Vala.updateLevel();
				::Legends.Traits.grant(_event.m.Vala, ::Legends.Trait.Loyal);
				::Legends.Traits.grant(_event.m.Vala, ::Legends.Trait.Determined);
				_event.m.Vala.getBaseProperties().Bravery += 18;
				_event.m.Vala.getBaseProperties().Initiative += 12;
				_event.m.Vala.getBaseProperties().Hitpoints += 10;
				this.Characters.push(_event.m.Vala.getImagePath());
			}
		});
		this.m.Screens.push({
			ID = "B",
			Text = "The captives are bound. The vala is spared. South becomes more than a direction now; it becomes a market. The warband leaves the burning hall richer in purpose and poorer in whatever passed for conscience.",
			Image = "",
			List = [],
			Characters = [],
			Options = [{ Text = "March.", function getResult(_event) { return 0; } }],
			function start(_event)
			{
				this.World.getPlayerRoster().add(_event.m.Vala);
				this.World.getTemporaryRoster().clear();
				_event.m.Vala.onHired();
				this.World.Assets.addMoney(900);
				this.World.Assets.addMoralReputation(-20);
				this.World.Assets.addBusinessReputation(60);
				this.World.Flags.set("BBStoriesValaResolved", true);
			}
		});
		this.m.Screens.push({
			ID = "C",
			Text = "The captives die where they kneel. The vala watches without flinching, then takes her place beside the fire like she had always been there. The men mutter that someone this calm around slaughter is worth keeping.",
			Image = "",
			List = [],
			Characters = [],
			Options = [{ Text = "South, then.", function getResult(_event) { return 0; } }],
			function start(_event)
			{
				this.World.getPlayerRoster().add(_event.m.Vala);
				this.World.getTemporaryRoster().clear();
				_event.m.Vala.onHired();
				this.World.Assets.addMoralReputation(-8);
				this.World.Assets.addBusinessReputation(30);
				this.World.Flags.set("BBStoriesValaResolved", true);
			}
		});
	}
	function onUpdateScore()
	{
		if (!this.World.Flags.get("BBStoriesBarbarianWarbandOrigin")) return;
		if (this.World.Flags.get("BBStoriesValaResolved")) return;
		if (this.World.getTime().Days > 4) return;
		if (this.World.getPlayerRoster().getSize() >= this.World.Assets.getBrothersMax()) return;
		this.m.Score = 1000;
	}
	function onClear()
	{
		this.m.Vala = null;
	}
});
