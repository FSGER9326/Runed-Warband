::BBStoriesBWRP <- {
	ID = "mod_bbstories_bw_rework_patch",
	Name = "BBStories Barbarian Warband Rework Patch",
	Version = "0.6.0"
};

::BBStoriesBWRP.HooksMod <- ::Hooks.register(::BBStoriesBWRP.ID, ::BBStoriesBWRP.Version, ::BBStoriesBWRP.Name);
::BBStoriesBWRP.HooksMod.require("mod_legends >= 19.3.5", "mod_modern_hooks >= 0.4.0", "mod_msu >= 1.2.7", "mod_bbstories_barbarian_warband");

::BBStoriesBWRP.HooksMod.queue(">mod_legends", ">mod_msu", ">mod_bbstories_barbarian_warband", function () {
	::include("mod_bbstories_bw_rework_patch/load.nut");
});
