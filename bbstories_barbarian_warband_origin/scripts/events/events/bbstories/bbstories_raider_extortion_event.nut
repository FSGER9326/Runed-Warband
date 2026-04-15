this.bbstories_raider_extortion_event <- this.inherit("scripts/events/event", {
	m = { Settlement = null },
	function create()
	{
		this.m.ID = "event.bbstories_raider_extortion";
		this.m.Title = "On the March";
		this.m.Cooldown = 80.0 * this.World.getTime().SecondsPerDay;
		this.m.Screens.push({
			ID = "A",
			Text = "%nearsettlement% lies close enough that your scouts have already found the outlying huts and the frightened folk working them. A few of the men suggest a quick terror-tithe: no siege, no drawn-out fight, just enough brutality to shake loose food, coin and whatever trinkets the peasants hide for hard winters. Others say a patient hand may keep the road open for later. The warband waits on your word.",
			Image = "",
			List = [],
			Characters = [],
			Options = [
				{ Text = "Take what fear will give us.", function getResult( _event ) { return "B"; } },
				{ Text = "Not today. March on.", function getResult( _event ) { return 0; } }
			]
		});
		this.m.Screens.push({
			ID = "B",
			Text = "It does not take long. A torch in the right thatch. A screaming man dragged in front of the others. A child returned unharmed only after the sacks start filling. By the time the sun has moved a hand's width, the peasants are shoving furs, salted food and thin purses into the hands of your grinning killers. No grand massacre. Just a lesson. The sort that travels.",
			Image = "",
			List = [],
			Characters = [],
			Options = [ { Text = "Good.", function getResult( _event ) { return 0; } } ],
			function start( _event )
			{
				this.World.Assets.addMoney(this.Math.rand(120, 260));
				this.World.Assets.addMoralReputation(-4.0);
				this.World.Assets.getStash().add(this.new("scripts/items/trade/furs_item"));
				this.World.Assets.getStash().add(this.new("scripts/items/supplies/cured_venison_item"));
			}
		});
	}
	function onUpdateScore()
	{
		if (!this.World.Flags.get("BBStoriesBarbarianWarbandOrigin")) return;
		if (this.World.Assets.getMoralReputation() > 75) return;
		if (this.World.Contracts.getActiveContract() != null) return;
		local settlements = this.World.EntityManager.getSettlements();
		local playerTile = this.World.State.getPlayer().getTile();
		foreach (s in settlements)
		{
			if (s.isMilitary()) continue;
			local d = s.getTile().getDistanceTo(playerTile);
			if (d >= 3 && d <= 8)
			{
				this.m.Settlement = s;
				this.m.Score = 12;
				return;
			}
		}
	}
	function onPrepareVariables( _vars )
	{
		_vars.push(["nearsettlement", this.m.Settlement != null ? this.m.Settlement.getName() : "a nearby village"]);
	}
	function onClear() { this.m.Settlement = null; }
});
