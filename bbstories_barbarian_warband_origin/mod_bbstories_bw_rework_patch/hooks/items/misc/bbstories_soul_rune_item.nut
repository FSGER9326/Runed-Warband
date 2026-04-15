::BBStoriesBWRP.HooksMod.hook("scripts/items/misc/bbstories_soul_rune_item", function(q) {
	q.create = @(__original) function()
	{
		__original();
		this.m.IsAllowedInBag = true;
	}

	q.onUse = @(__original) function(_actor, _item = null, _playSound = true)
	{
		if (_actor == null || this.m.EffectScript == "")
		{
			return false;
		}

		local effect = ::new(this.m.EffectScript);
		if (_actor.getSkills().hasSkill(effect.getID()))
		{
			return false;
		}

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
