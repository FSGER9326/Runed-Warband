this.bbstories_rune_stormcrow_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_stormcrow";
		this.m.Name = "Rune of the Stormcrow";
		this.m.Icon = "rune_sigils/rune_stone_6.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_stormcrow_trait";
		this.m.TooltipLines = [
			"Gain [color=%positive%]+6[/color] Ranged Skill.",
			"Gain [color=%positive%]+8[/color] Initiative.",
			"Throwing skills qualify for [color=%positive%]+1[/color] maximum range.",
			"That range bonus does [color=%negative%]not[/color] stack past [color=%positive%]+1[/color] with Far-Toss."
		];
	}
});
