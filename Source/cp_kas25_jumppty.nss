//////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch
	
	Fired by kas25_hurt_01.dlg in kas_m25aa (Kashyyyk Lower Shadowlands).
	
	This added script fires on the first node of Grrrwahrr's conversation branch
	that is initiated once the Mandos attacking him are defeated. It jumps the party
	into position now that Grrrwahrr has walked back to his spawn-in point.
	
	Updated 2026-12-08 to remove the party jump (SetPartyLeader and CP_PartyHerder),
	which has been moved to k_pkas_grrruser so the party is teleported into range
	before ActionStartConversation is called.
	
	See also k_pkas_grrruser.
	
	Issue #486: 
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/486
	
	Issue #835: 
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/835
	
	DP 2021-12-04 / FTD 2026-12-08												*/
//////////////////////////////////////////////////////////////////////////////////

void main() {
	
	object oPC = GetFirstPC();
	
	NoClicksFor(3.0);
	
	// Set Talked To flag since this script replaces k_act_talktrue.
	SetLocalBoolean(OBJECT_SELF, 10, TRUE);
	
	SetGlobalFadeIn(0.5, 1.5);
	
	DelayCommand(0.2, SetFacingPoint(GetPosition(oPC)));
	DelayCommand(0.3, ActionPlayAnimation(ANIMATION_LOOPING_TALK_INJURED, 1.0, 0.1));
	
	DelayCommand(1.5, AssignCommand(oPC, ActionPlayAnimation(ANIMATION_LOOPING_PAUSE, 1.0, 0.1)));
}
