//////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch

	OnEnter for tat_m17ab (Tatooine Docking Bay).

	Decompiled/reconstructed from vanilla k_ptat17ab_enter.ncs to fix the Griff
	and Mission reunion cutscene when entering the Docking Bay from Anchorhead.

	In the vanilla script, Griff starts his conversation with the PC while the PC
	is still standing at the Anchorhead entrance door (30m away), and k_ptat_pcgriff
	only jumps the PC to tat17_pcplace on the opening DLG node. That caused Griff
	to turn toward the far door and produced a broken camera angle jammed into the
	side of Griff's head on the first line. Now the world fade-in is held until the
	conversation starts, Mission is jumped into position, and the PC is staged
	just out of frame behind Mission before ActionStartConversation fires (then
	walked into tat17_pcplace by k_ptat_pcgriff), giving the same clean camera
	angle as entering via Return to Ebon Hawk without the PC cluttering the
	opening shot.

	See also k_ptat_pcgriff, k_ptat_griffmiss.

	Issue #863:
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/863

	FTD516 2026-12-31															*/
//////////////////////////////////////////////////////////////////////////////////

#include "k_inc_tat"

void SpawnGriff(object oPC) {
	object oGriffWP = GetWaypointByTag("tat17_griffspwn2");
	object oMissionWP = GetWaypointByTag("tat17_missionspn");
	location lGriff = GetLocation(oGriffWP);
	location lMission = GetLocation(oMissionWP);
	location lPCStart = Location(Vector(-1.0, -19.5, 0.0), 180.0);
	object oGriff = CreateObject(OBJECT_TYPE_CREATURE, "tat17_griff_02", lGriff);

	if (!IsNPCPartyMember(NPC_MISSION))
		{
			CreateObject(OBJECT_TYPE_CREATURE, "tat17_mission", lMission);
		}
	else
		{
			object oMission = GetObjectByTag("Mission", 0);
			AssignCommand(oMission, ClearAllActions());
			AssignCommand(oMission, JumpToLocation(lMission));
			AssignCommand(oMission, SetFacing(GetFacing(oMissionWP)));
		}

	AssignCommand(oPC, ClearAllActions());
	AssignCommand(oPC, JumpToLocation(lPCStart));
	AssignCommand(oPC, SetFacing(180.0));

	NoClicksFor(0.7);
	AssignCommand(oGriff, DelayCommand(0.5, ActionStartConversation(oPC, "", FALSE, CONVERSATION_TYPE_CINEMATIC, TRUE)));
}

void main() {
	object oEntering = GetEnteringObject();
	object oPC = GetFirstPC();
	object oTusken = GetObjectByTag("tat18_tuskanfac", 0);

	if (GetGriffPortGlobal() && !GetGriffSpawnLocal())
		{
			HoldWorldFadeInForDialog();
			SetPartyLeader(NPC_PLAYER);
			SetGriffSpawnLocal(TRUE);
			DelayCommand(1.0, SpawnGriff(oPC));
		}

	if (GetGriffGreetaGlobal())
		{
			object oLeftoverGriff = GetObjectByTag("tat17_griff_02", 0);
			if (GetIsObjectValid(oLeftoverGriff))
				{
					DestroyObject(oLeftoverGriff, 0.0, TRUE);
				}
		}

	if (IsObjectPartyMember(oEntering))
		{
			if (GetGlobalBoolean("tat_TuskenSuit"))
				{
					AdjustReputation(oPC, oTusken, -50);
					SetGlobalBoolean("tat_TuskenSuit", FALSE);
				}

			DelayCommand(0.1, RemoveSandpeopleDisguise());
		}
}
