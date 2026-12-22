//////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch
	
	Fired by tat18_starspeak.dlg in tat_m18ac (Tatooine Eastern Dune Sea).
	
	This script fires near the beginning of the scene triggered when interacting
	with the Star Map in the Krayt Dragon cave on Tatooine. It pauses the scene
	momentarily while the star map plays its animation and gives the player the
	datapad quest item. It has been altered to vary the delay based on the new
	star map anim setup functions, and also switch to another static camera on
	the opposite side of the map midway through the shot, which otherwise seems
	to be unused.
	
	Updated 2023-12-19 to have the pause span the full length of the animation,
	bringing it into line with changes made to the map scenes on other planets.
	
	Updated 2026-12-16 to restore vanilla's unfolding-only pause (14.5s, 16.0s
	total with k_ptat_starcut) and remove NoClicksFor now that plc_starmap.mdl
	reset keys and CP_StarMapRespawnClean prevent stuck VFX.
	
	See also k_ptat_starcut.
	
	Issue #315: 
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/315
	
	Issue #756: 
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/756
	
	DP 2023-12-13 / DP 2023-12-19 / FTD516 2026-12-16							*/
//////////////////////////////////////////////////////////////////////////////////

#include "cp_inc_k1"

void main() {
	
	object oPC = GetFirstPC();
	
	UT_ActionPauseConversation(14.5);
	
	CreateItemOnObject("tat_starpad", oPC, 1);
}
