//////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch
	
	Fired by man28_starmap.dlg in manm28ad (Manaan Hrakert Rift).
	
	This is the script that fires at the beginning of the cutscene of discovering
	the star map in Manaan Hrakert Rift. The vanilla script only partially made
	use of Bioware's include functions for running the star maps, which resulted
	in the map looping the specific map animation forever. This isn't ideal for
	the final map anim, since it is really only designed to run a single time.
	This has been revised to use K1CP's added include functions that correctly
	set the timings to match the animations. It will now run the appropriate anim
	and then close the map, all within the cutscene. If on the final map, it will
	utilise all three static cameras, one formerly unused, to showcase the anim
	from different angles (in conjunction with some GIT tweaks to their framing).
	
	Updated 2026-12-16 to restore an interactive 14.5s unfolding pause (starting
	the map animation immediately and removing NoClicksFor) now that
	plc_starmap.mdl reset keys and CP_StarMapRespawnClean prevent stuck VFX.
	
	See also k_pman_starmap01.
	
	Issue #734: 
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/734

	Issue #756: 
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/756

	DP 2023-12-13 / FTD516 2026-12-16											*/
//////////////////////////////////////////////////////////////////////////////////

#include "cp_inc_k1"

void main() {
	
	object oStarMap = GetObjectByTag("man28_starmap", 0);
	
	UT_ActionPauseConversation(14.5);
	
	AssignCommand(oStarMap, CP_StarMapPlayAnim());
}
