::BBStories_BarbarianWarband <- {
	ID = "mod_bbstories_barbarian_warband",
	Name = "BBStories Barbarian Warband Origin",
	Version = "0.6.0-combined"
};

::BBStories_BarbarianWarband.HooksMod <- ::Hooks.register(
	::BBStories_BarbarianWarband.ID,
	::BBStories_BarbarianWarband.Version,
	::BBStories_BarbarianWarband.Name
);

::BBStories_BarbarianWarband.HooksMod.require(
	"mod_legends >= 19.3.14",
	"mod_modern_hooks >= 0.4.1"
);

::BBStories_BarbarianWarband.HooksMod.queue(">mod_legends", function () {
	::logInfo("[BBStories Barbarian Warband] Loading v" + ::BBStories_BarbarianWarband.Version);

	local isOrigin = function()
	{
		return ("World" in this)
			&& this.World != null
			&& this.World.Assets != null
			&& this.World.Assets.getOrigin() != null
			&& this.World.Assets.getOrigin().getID() == "scenario.bbstories_barbarian_warband";
	}

	local applyTexts = function(_ambition, _texts)
	{
		foreach (key, value in _texts)
		{
			_ambition.m[key] = value;
		}
	}

	::mods_hookExactClass("ambitions/ambitions/visit_settlements_ambition", function(o)
	{
		local onUpdateScore = o.onUpdateScore;
		o.onUpdateScore = function()
		{
			if (isOrigin.call(this))
			{
				this.m.Score = 0;
				return;
			}
			onUpdateScore();
		}
	});

	::mods_hookExactClass("ambitions/ambitions/allied_civilians_ambition", function(o)
	{
		local onUpdateScore = o.onUpdateScore;
		o.onUpdateScore = function()
		{
			if (isOrigin.call(this))
			{
				this.m.Score = 0;
				return;
			}
			onUpdateScore();
		}
	});

	::mods_hookExactClass("ambitions/ambitions/allied_nobles_ambition", function(o)
	{
		local onUpdateScore = o.onUpdateScore;
		o.onUpdateScore = function()
		{
			if (isOrigin.call(this))
			{
				this.m.Score = 0;
				return;
			}
			onUpdateScore();
		}
	});

	::mods_hookExactClass("ambitions/ambitions/make_nobles_aware_ambition", function(o)
	{
		local onUpdateScore = o.onUpdateScore;
		o.onUpdateScore = function()
		{
			if (isOrigin.call(this))
			{
				applyTexts(this, {
					ButtonText = "The south already knows us as raiders. It is time they speak our name with real fear and mark our road with burned watchfires.",
					UIText = "Make the southern nobles fear your name",
					TooltipText = "Gain enough renown that the noble houses cannot dismiss you as another pack of northern cutthroats.",
					SuccessText = "[img]gfx/ui/events/event_27.png[/img]Word travels faster than any rider. First it was smoke on the horizon, then butchered patrols, then merchants speaking your name through broken teeth. By the time the heralds begin repeating it in proper halls, the damage is already done. The noble houses know the %companyname% now, not as mercenaries, but as a warband worth fearing.",
					SuccessButtonText = "Good. Let them keep watch at night."
				});
			}
			onUpdateScore();
		}
	});

	::mods_hookExactClass("ambitions/ambitions/have_armor_upgrades_ambition", function(o)
	{
		local onUpdateScore = o.onUpdateScore;
		o.onUpdateScore = function()
		{
			if (isOrigin.call(this))
			{
				applyTexts(this, {
					ButtonText = "Iron alone is not enough. Our wargear should carry horn, hide, trophies and all the hard work of men who intend to survive the next slaughter.",
					UIText = "Harden the warband's armor with upgrades",
					TooltipText = "Fit your warriors with upgraded armor so the warband looks and fights like a seasoned host of raiders.",
					SuccessText = "[img]gfx/ui/events/event_80.png[/img]Scrap is riveted down. Hides are cured and stitched. Horn, bone and iron now ride the shoulders of your killers. The warband no longer looks like hungry strays with axes, but like hardened predators built for a long road of murder and profit.",
					SuccessButtonText = "Now we look the part."
				});
			}
			onUpdateScore();
		}
	});

	::mods_hookExactClass("ambitions/ambitions/weapon_mastery_ambition", function(o)
	{
		local onUpdateScore = o.onUpdateScore;
		o.onUpdateScore = function()
		{
			if (isOrigin.call(this))
			{
				applyTexts(this, {
					ButtonText = "A warband grows sharper when its killers stop dabbling and commit themselves to a weapon until it becomes an extension of appetite.",
					UIText = "Raise weapon masters among the raiders",
					TooltipText = "Have enough brothers with weapon masteries that the band begins to feel like a veteran host instead of a raw mob.",
					SuccessText = "[img]gfx/ui/events/event_29.png[/img]Axes bite cleaner. Hammers fall with intent. Javelins leave hands that no longer guess. Around the fires the warband now speaks less of weapons in general and more of whose hands own which craft. That is how real killers are made.",
					SuccessButtonText = "Good. Keep drilling."
				});
			}
			onUpdateScore();
		}
	});

	::mods_hookExactClass("ambitions/ambitions/hammer_mastery_ambition", function(o)
	{
		local onUpdateScore = o.onUpdateScore;
		o.onUpdateScore = function()
		{
			if (isOrigin.call(this))
			{
				applyTexts(this, {
					ButtonText = "A proper northman hammer does more than crack bone. In the right hands it shapes iron, rune-stone and men. We should raise such a hand among us.",
					UIText = "Raise a rune-smith or hammer-master",
					TooltipText = "Develop a brother into a true hammer specialist worthy of standing at the crafting fire or in the shieldless front rank.",
					SuccessText = "[img]gfx/ui/events/event_80.png[/img]The ring of hammer on metal carries through camp long after dark. What was once raw force has become practiced craft. Helms split where they should. Rivets sit where they should. Even the rune-stones seem to answer more readily now.",
					SuccessButtonText = "Good. Keep the forge hot."
				});
			}
			onUpdateScore();
		}
	});

	::mods_hookExactClass("ambitions/ambitions/find_and_destroy_location_ambition", function(o)
	{
		local onUpdateScore = o.onUpdateScore;
		o.onUpdateScore = function()
		{
			if (isOrigin.call(this))
			{
				applyTexts(this, {
					ButtonText = "There are camps, lairs and holdfasts fat with loot all across this land. We should put one to the torch and remind the men what this life is for.",
					UIText = "Burn or break a hostile location",
					TooltipText = "Find and destroy a hostile location to gather plunder and harden the warband's reputation.",
					SuccessText = "[img]gfx/ui/events/event_76.png[/img]When the smoke finally thins, the men are grinning again. Hard work, hard killing, good plunder. That is the proper rhythm of the road. Whatever stood here before, it stands no longer, and the %companyname% move on heavier with spoils and lighter in spirit.",
					SuccessButtonText = "That is more like it."
				});
			}
			onUpdateScore();
		}
	});

	::mods_hookExactClass("ambitions/ambitions/named_item_set_ambition", function(o)
	{
		local onUpdateScore = o.onUpdateScore;
		o.onUpdateScore = function()
		{
			if (isOrigin.call(this))
			{
				applyTexts(this, {
					ButtonText = "A warband should carry trophies worth naming. Let lesser men haggle over plain iron. We will seize weapons and armor with stories already clinging to them.",
					UIText = "Seize named trophies of war",
					TooltipText = "Acquire enough named equipment that the band begins to look like a company of proven reavers and champions.",
					SuccessText = "[img]gfx/ui/events/event_32.png[/img]The loot pile is different now. Not just serviceable iron and patched mail, but pieces worth arguing over, admiring and naming. Every such trophy tells the men the same thing: the %companyname% take what matters and keep it.",
					SuccessButtonText = "Better. Much better."
				});
			}
			onUpdateScore();
		}
	});


	::mods_hookExactClass("ambitions/ambitions/have_all_provisions_ambition", function(o)
	{
		local onUpdateScore = o.onUpdateScore;
		o.onUpdateScore = function()
		{
			if (isOrigin.call(this))
			{
				applyTexts(this, {
					ButtonText = "A raiding host that goes hungry gets stupid. Keep meat, grain and drink stocked so the men can march hard the moment plunder shows itself.",
					UIText = "Keep the warband provisioned for the road",
					TooltipText = "Carry enough provisions that the warband can keep pressing south without soft delays.",
					SuccessText = "[img]gfx/ui/events/event_34.png[/img]The carts stink of smoked meat, sour drink and hard travel, which is exactly as they should. Fed men complain less, heal better and hit harder. More importantly, they do not start looking at each other like emergency provisions.",
					SuccessButtonText = "Good. Keep them fed."
				});
			}
			onUpdateScore();
		}
	});

	::mods_hookExactClass("ambitions/ambitions/cart_ambition", function(o)
	{
		local onUpdateScore = o.onUpdateScore;
		o.onUpdateScore = function()
		{
			if (isOrigin.call(this))
			{
				applyTexts(this, {
					ButtonText = "A band that plunders properly needs room to haul iron, furs, grain and trophies. Buy more carrying power and stop leaving wealth on the road.",
					UIText = "Expand your plunder capacity",
					TooltipText = "Acquire a cart upgrade so the warband can keep more loot, food and salvage moving with it.",
					SuccessText = "[img]gfx/ui/events/event_79.png[/img]More carrying room changes the mood of the host at once. Men who used to argue over what to leave behind now grin at the thought of bringing back everything worth taking.",
					SuccessButtonText = "Now we can haul it all."
				});
			}
			onUpdateScore();
		}
	});

	::mods_hookExactClass("ambitions/ambitions/wagon_ambition", function(o)
	{
		local onUpdateScore = o.onUpdateScore;
		o.onUpdateScore = function()
		{
			if (isOrigin.call(this))
			{
				applyTexts(this, {
					ButtonText = "A larger host needs a larger trail of supplies, salvage and stolen goods behind it. Secure a stronger wagon train worthy of a real raiding company.",
					UIText = "Build a wagon train for a raiding host",
					TooltipText = "Upgrade your transport so the company can carry more loot and keep moving after hard fights.",
					SuccessText = "[img]gfx/ui/events/event_79.png[/img]The new wagon creaks under its first proper load and every man in camp seems to approve of the sound. More room means longer marches, richer raids and fewer arguments about what must be abandoned.",
					SuccessButtonText = "Now we travel like conquerors."
				});
			}
			onUpdateScore();
		}
	});

	foreach (script in [
		"ambitions/ambitions/roster_of_12_ambition",
		"ambitions/ambitions/roster_of_16_ambition",
		"ambitions/ambitions/roster_of_20_ambition"
	])
	{
		::mods_hookExactClass(script, function(o)
		{
			local onUpdateScore = o.onUpdateScore;
			o.onUpdateScore = function()
			{
				if (isOrigin.call(this))
				{
					this.m.ButtonText = "The road south is long and rich. We should swell the warband until we can lose men in a hard raid and still have enough killers left to finish it.";
					this.m.UIText = "Grow the raiding host";
					this.m.TooltipText = "Hire enough brutal men that the company begins to resemble a true raiding host rather than a small pack of survivors.";
				}
				onUpdateScore();
			}
		});
	}
});
