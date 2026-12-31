//////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch

	Fired by tat17_griff.dlg in tat_m17ab (Tatooine Docking Bay).

	Decompiled/reconstructed from vanilla k_ptat_griffmiss.ncs to fix Griff
	abruptly popping out of existence at the end of his reunion conversation with
	Mission. In the vanilla script, Griff is immediately destroyed with nNoFade =
	TRUE. He now walks toward the Anchorhead exit door for 10 seconds before
	fading out smoothly.

	See also k_ptat17ab_enter.

	Issue #863:
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/863

	FTD516 2026-12-31															*/
//////////////////////////////////////////////////////////////////////////////////

#include "k_inc_tat"

void main() {
	object oGriff = OBJECT_SELF;
	object oExit = GetWaypointByTag("tat17aa_tat17ab");

	SetGriffGreetaGlobal(TRUE);

	if (!IsNPCPartyMember(NPC_MISSION))
		{
			object oMission = GetObjectByTag("Mission", 0);
			DestroyObject(oMission, 0.0, TRUE, 0.0);
		}

	ActionMoveToObject(oExit, FALSE);
	SetCommandable(FALSE, oGriff);
	AssignCommand(GetArea(oGriff), DelayCommand(10.0, DestroyObject(oGriff, 0.0, FALSE, 0.0)));
}
