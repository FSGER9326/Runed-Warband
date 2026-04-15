this.bbstories_packalpha_white_wolf_item <- this.inherit("scripts/items/accessory/legend_white_wolf_item", {
	m = {},

	function create()
	{
		this.legend_white_wolf_item.create();
		this.m.ID = "accessory.bbstories_packalpha_white_wolf";
		this.m.Name = "Skadi the Pack-Alpha";
		this.m.Description = "A towering white wolf that obeys only one handler and tears into prey with practiced confidence.";
		this.m.Value = 7500;
	}
});
