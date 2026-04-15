this.bbstories_runefather_armor <- this.inherit("scripts/items/legend_armor/plate/legend_armor_thick_plated_barbarian_armor_named", {
	m = {},
	function create()
	{
		this.legend_armor_thick_plated_barbarian_armor_named.create();
		this.m.ID = "armor.body.bbstories_runefather_armor";
		this.m.Name = "Warfather's Harness";
		this.m.Description = "Horn, hide and blackened iron layered for a barbarian lord who has long since stopped expecting fair fights.";
		this.m.Value += 3000;
	}
});
