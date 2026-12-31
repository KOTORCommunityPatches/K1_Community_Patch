//////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch

	Fired by tat17_griff.dlg in tat_m17ab (Tatooine Docking Bay).

	Decompiled/reconstructed from vanilla k_ptat_griffmiss.ncs to fix Griff
	abruptly popping out of existence at the end of his reunion conversation with
	Mission. In the vanilla script, Griff is immediately destroyed with nNoFade =
	TRUE. He now walks to the Anchorhead exit waypoint (tat17ab_exit) and fades
	out smoothly upon arrival (matching k_ptat_griffexit in tat_m17ag).

	See also k_ptat17ab_enter, k_ptat_pcgriff.

	Issue #863:
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/863

	FTD516 2026-12-31															*/
//////////////////////////////////////////////////////////////////////////////////

#include "k_inc_tat"

void main() {
	object oExit = GetWaypointByTag("tat17ab_exit");

	SetGriffGreetaGlobal(TRUE);

	if (!IsNPCPartyMember(NPC_MISSION))
		{
			object oMission = GetObjectByTag("Mission", 0);
			DestroyObject(oMission, 0.0, TRUE, 0.0);
		}

	ClearAllActions();
	ActionMoveToObject(oExit, FALSE, 1.0);
	ActionDoCommand(DestroyObject(OBJECT_SELF, 0.0, FALSE, 0.0));
	SetCommandable(FALSE, OBJECT_SELF);
}
