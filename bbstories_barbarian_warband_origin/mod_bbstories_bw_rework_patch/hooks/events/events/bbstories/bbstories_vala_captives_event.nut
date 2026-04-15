::BBStoriesBWRP.HooksMod.hook("scripts/events/events/bbstories/bbstories_vala_captives_event", function(q) {
	q.onUpdateScore = @(__original) function()
	{
		if (this.World.Flags.get("BBStoriesDarkValaStarter"))
		{
			return;
		}

		__original();
	}
});
