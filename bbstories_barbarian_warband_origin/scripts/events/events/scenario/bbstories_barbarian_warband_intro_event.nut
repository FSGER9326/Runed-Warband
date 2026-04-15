this.bbstories_barbarian_warband_intro_event <- this.inherit("scripts/events/event", {
	m = {},
	function create()
	{
		this.m.ID = "event.bbstories_barbarian_warband_intro";
		this.m.IsSpecial = true;
		this.m.Screens.push({
			ID = "A",
			Text = "[img]gfx/ui/events/event_135.png[/img]The village still spits sparks into the dark behind you. Wet timber hisses. Pigs scream where they burn. One roof caves in with a spray of embers, and none of your men so much as glance back. They know a finished raid when they hear it.\n\nYou look the warband over and see no desperate scrap-heaps living from one lucky fire to the next. You see a host in miniature: a rune-smith with black iron dust in the creases of his hands, a naked berserker still grinning through split lips, scouts built for sleet and broken ground, hound-runners, reavers and hard front-rank killers in horn, hide and hammered plate. Even the thralls that march with you have the look of men too stubborn to die cleanly.\n\nAt their center stands your war-chief, old enough to know what lasts and brutal enough not to soften with age. The runes cut into his gear are not charms, but verdicts. Southward lie caravans, manor stores, mercenary contracts, frightened peasants, named trophies and the long hard discipline of keeping nine killers fed, rich and moving in the same direction.\n\nYou did not come south to scrape by. You came to carve a road through it and leave a reputation that will outlive every corpse on the roadside.",
			Image = "",
			Banner = "",
			List = [],
			Characters = [],
			Options = [
				{
					Text = "March. Burn. Take.",
					function getResult( _event )
					{
						return 0;
					}
				}
			],
			function start( _event )
			{
			}
		});
	}

	function onUpdateScore() { return; }
	function onPrepare() { this.m.Title = "Rune-Scarred Warband"; }
	function onPrepareVariables( _vars ) {}
	function onClear() {}
});
