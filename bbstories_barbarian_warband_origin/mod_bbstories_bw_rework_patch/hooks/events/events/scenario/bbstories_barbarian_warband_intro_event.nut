::BBStoriesBWRP.HooksMod.hook("scripts/events/events/scenario/bbstories_barbarian_warband_intro_event", function(q) {
	q.create = @(__original) function()
	{
		__original();
		if (this.m.Screens.len() == 0) return;
		this.m.Screens[0].Text = "[img]gfx/ui/events/event_135.png[/img]The village still spits sparks into the dark behind you. Wet timber hisses. Pigs scream where they burn. One roof caves in with a spray of embers, and none of your ten so much as glance back. They know a finished raid when they hear it.\n\nYou look the warband over and see no desperate scrap-heaps living from one lucky fire to the next. You see a host in miniature: a rune-smith with black iron dust in the creases of his hands, a naked berserker still grinning through split lips, shield-raiders built for sleet and broken ground, hound-runners, scouts, crushers and hard front-rank killers in horn, hide and hammered plate. Among them walks the dark vala you spared from the burning hall, ash still in her furs and murder still in her eyes.\n\nAt the center stands your war-chief, old enough to know what lasts and brutal enough not to soften with age. The runes cut into his gear are not charms, but verdicts. Southward lie caravans, manor stores, mercenary contracts, frightened peasants, named trophies, slave markets and the long hard discipline of keeping ten killers fed, rich and moving in the same direction.\n\nYou did not come south to scrape by. You came to carve a road through it and leave a reputation that will outlive every corpse on the roadside.";
	}
});
