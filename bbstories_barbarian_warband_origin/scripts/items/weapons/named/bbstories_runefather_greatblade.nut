this.bbstories_runefather_greatblade <- this.inherit("scripts/items/weapons/named/legend_named_rusty_greatsword", {
	m = {},
	function create()
	{
		this.legend_named_rusty_greatsword.create();
		this.m.ID = "weapon.named.bbstories_runefather_greatblade";
		this.m.Name = "Fate-Biter";
		this.m.Description = "A ruinously heavy barbarian greatblade worked over so many times that it seems less forged than accreted around its edge. Rune cuts pulse faintly through the rust.";
		this.m.Value += 2500;
	}
});
