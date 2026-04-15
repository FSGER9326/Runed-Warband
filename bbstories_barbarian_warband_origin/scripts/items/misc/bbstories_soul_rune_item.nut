this.bbstories_soul_rune_item <- this.inherit("scripts/items/item", {
	m = {
		EffectScript = "",
		TooltipLines = []
	},
	function create()
	{
		this.item.create();
		this.m.ID = "misc.bbstories_soul_rune";
		this.m.Name = "Soul Rune";
		this.m.Description = "A warrior meets his end without truly leaving his mark on this plane, and so some of his soul may yet be given to another through this rune.";
		this.m.SlotType = this.Const.ItemSlot.None;
		this.m.ItemType = this.Const.Items.ItemType.Usable;
		this.m.IsDroppedAsLoot = true;
		this.m.IsUsable = true;
		this.m.Value = 1600;
	}

	function playInventorySound( _eventType )
	{
		::Sound.play("sounds/inventory/armor_upgrade_use_01.wav", ::Const.Sound.Volume.Inventory);
	}

	function getTooltip()
	{
		local result = [
			{ id = 1, type = "title", text = this.getName() },
			{ id = 2, type = "description", text = this.getDescription() },
			{ id = 66, type = "text", text = this.getValueString() },
			{ id = 3, type = "image", image = this.getIcon() },
			{ id = 65, type = "hint", icon = "ui/icons/mouse_right_button.png", text = "Right-click or drag onto the currently selected character to etch the rune into their soul. This item will be consumed." }
		];
		local id = 70;
		foreach (line in this.m.TooltipLines)
		{
			result.push({ id = id, type = "text", icon = "ui/icons/special.png", text = line });
			++id;
		}
		return result;
	}

	function onUse( _actor, _item = null, _playSound = true )
	{
		if (_actor == null || this.m.EffectScript == "") return false;
		local effect = ::new(this.m.EffectScript);
		if (_actor.getSkills().hasSkill(effect.getID())) return false;
		_actor.getSkills().add(effect);
		_actor.getSkills().update();
		this.removeSelf();
		if (_playSound)
		{
			this.playInventorySound(this.Const.Items.InventoryEventType.None);
		}
		return true;
	}
});
