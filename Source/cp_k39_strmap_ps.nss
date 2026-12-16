//////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch
	
	Fired by kor39_starspeak.dlg in korr_m39aa (Korriban Tomb of Naga Sadow)
	
	This is a custom script that replaces the vanilla pause script on the first
	node of the cutscene showing the star map opening. It has been extended
	using the new star map include functions, and incorporates a mid-animation
	switch to a second added static camera.
	
	Updated 2026-12-16 to shorten pause to 14.5s (starting map immediately and
	removing NoClicksFor) in line with the other Star Map scripts.
	
	See also k_pkor_star_map.
	
	Issue #756: 
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/756

	DP 2023-12-14 / FTD516 2026-12-16											*/
//////////////////////////////////////////////////////////////////////////////////

#include "cp_inc_k1"

void main() {
	
	object oStarMap = GetObjectByTag("k39_plc_starmap", 0);
	
	UT_ActionPauseConversation(14.5);
	
	AddJournalQuestEntry("kor33_findstarmap", 40);
	GivePlotXP("kor33_findstarmap", 100);
	
	AssignCommand(oStarMap, CP_StarMapPlayAnim());
}
