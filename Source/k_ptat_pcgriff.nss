//////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch

	Fired by tat17_griff.dlg in tat_m17ab (Tatooine Docking Bay).

	Decompiled/reconstructed from vanilla k_ptat_pcgriff.ncs. Instead of jumping
	the PC immediately into tat17_pcplace during the opening shot, walks the PC
	smoothly from their off-camera staging position (set by k_ptat17ab_enter) up
	to tat17_pcplace and faces them toward Griff.

	See also k_ptat17ab_enter, k_ptat_griffmiss.

	Issue #863:
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/863

	FTD516 2026-12-31															*/
//////////////////////////////////////////////////////////////////////////////////

void main() {
	object oPC = GetFirstPC();
	object oMission = GetObjectByTag("Mission", 0);
	object oMissionWP = GetWaypointByTag("tat17_missionspn");
	object oPCWP = GetWaypointByTag("tat17_pcplace");

	if (IsNPCPartyMember(NPC_MISSION))
		{
			AssignCommand(oMission, ClearAllActions());
			AssignCommand(oMission, ActionJumpToObject(oMissionWP, TRUE));
			AssignCommand(oMission, SetFacing(GetFacing(oMissionWP)));
		}

	AssignCommand(oPC, ClearAllActions());
	AssignCommand(oPC, ActionWait(2.0));
	AssignCommand(oPC, ActionMoveToLocation(GetLocation(oPCWP), FALSE));
	AssignCommand(oPC, ActionDoCommand(SetFacing(GetFacing(oPCWP))));
}
