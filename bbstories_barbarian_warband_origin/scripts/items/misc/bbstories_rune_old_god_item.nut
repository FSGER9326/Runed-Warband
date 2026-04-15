this.bbstories_rune_old_god_item <- this.inherit("scripts/items/misc/bbstories_soul_rune_item", {
	m = {},
	function create()
	{
		this.bbstories_soul_rune_item.create();
		this.m.ID = "misc.bbstories_rune_old_god";
		this.m.Name = "Rune of the Old God";
		this.m.Icon = "rune_sigils/rune_stone_2.png";
		this.m.IconLarge = this.m.Icon;
		this.m.EffectScript = "scripts/skills/traits/bbstories_rune_old_god_trait";
		this.m.TooltipLines = [
			"[color=%positive%]+3[/color] Fatigue recovery per turn.",
			"Suppresses several morale checks.",
		];
	}
});
