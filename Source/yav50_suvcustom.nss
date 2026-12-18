//////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch
	
	UserDefined script for yav47_suvam.utc in liv_m99aa (Yavin Station).
	
	Reconstructed from vanilla yav50_suvcustom.ncs and patched to prevent Suvam
	Tan from continuing to walk around or play ambient tinkering animations
	during an active conversation.
	
	In vanilla, k_ai_master's OnDialogue handler returns early after calling
	BeginConversation() (when nMatch == -1), so Event 1004 never fires for
	player-initiated conversations and YAV_SUVAMH is never set TRUE. Even when
	Event 1004 does fire, none of Events 1001 or 2003-2007 check
	GetIsInConversation(OBJECT_SELF), allowing queued or heartbeat-triggered
	wander/tinker events to fire mid-conversation.
	
	Added GetIsInConversation(OBJECT_SELF) guards to Events 1001 and 2003-2007.
	Event 1011 (OnDialogueEnd) continues to reset YAV_SUVAMH to FALSE once
	the conversation concludes.
	
	Issue #776:
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/776
	
	FTD516 2026-12-18															*/
//////////////////////////////////////////////////////////////////////////////////

#include "k_inc_debug"
#include "k_inc_generic"

void CheckForDeadTrando() {
	Db_PostString("Check for dead tranny", 5, 5, 5.0);
	int bAllDead = !GetIsObjectValid(GetObjectByTag("yav47_trand01"))
		&& !GetIsObjectValid(GetObjectByTag("yav47_trand02"))
		&& !GetIsObjectValid(GetObjectByTag("yav47_trand03"))
		&& !GetIsObjectValid(GetObjectByTag("yav47_trand04"));
	if (bAllDead) {
		Db_PostString("second event ran", 5, 6, 5.0);
		ClearAllActions();
		ActionPlayAnimation(ANIMATION_FIREFORGET_PAUSE_BORED, 1.0, 0.0);
		GN_SetSpawnInCondition(SW_FLAG_AI_OFF, FALSE);
		ActionStartConversation(GetFirstPC());
	}
}

void ReturnToHomeBase(string sWP) {
	object oSelf = OBJECT_SELF;
	if (GetCommandable(oSelf)) {
		ClearAllActions();
		CancelCombat(oSelf);
		ActionMoveToObject(GetNearestObjectByTag(sWP, OBJECT_SELF, 1), TRUE, 3.0);
		ActionDoCommand(SetCommandable(TRUE, oSelf));
		SetCommandable(FALSE, OBJECT_SELF);
	}
}

void main() {
	int nUser = GetUserDefinedEventNumber();

	if (nUser == 1001) { // HEARTBEAT
		if (GetGlobalBoolean("YAV_SUVAMH") == FALSE && !GetIsInConversation(OBJECT_SELF)) {
			SetGlobalBoolean("YAV_SUVAMH", TRUE);
			int nRand = d4();
			if (nRand == 1) {
				if (GetGlobalBoolean("YAV_SUVAMZ") == FALSE) {
					SetGlobalBoolean("YAV_SUVAMZ", TRUE);
				} else {
					SetGlobalBoolean("YAV_SUVAMZ", FALSE);
				}

				int nRand2 = d3();
				if (nRand2 == 1) {
					SignalEvent(OBJECT_SELF, EventUserDefined(2003));
				} else if (nRand2 == 2) {
					SignalEvent(OBJECT_SELF, EventUserDefined(2004));
				} else {
					SignalEvent(OBJECT_SELF, EventUserDefined(2005));
				}
			} else if (nRand == 2) {
				SignalEvent(OBJECT_SELF, EventUserDefined(2003));
			} else if (nRand == 3) {
				SignalEvent(OBJECT_SELF, EventUserDefined(2004));
			} else if (nRand == 4) {
				SignalEvent(OBJECT_SELF, EventUserDefined(2005));
			} else {
				SignalEvent(OBJECT_SELF, EventUserDefined(2006));
			}
		}
	} else if (nUser == 1002) { // PERCEIVE
	} else if (nUser == 1003) { // END OF COMBAT
	} else if (nUser == 1004) { // ON DIALOGUE
		SetGlobalBoolean("YAV_SUVAMH", TRUE);
		ClearAllActions();
	} else if (nUser == 1005) { // ATTACKED
	} else if (nUser == 1006) { // DAMAGED
	} else if (nUser == 1007) { // DEATH
	} else if (nUser == 1008) { // DISTURBED
	} else if (nUser == 1009) { // BLOCKED
	} else if (nUser == 1010) { // SPELL CAST AT
	} else if (nUser == 1011) { // DIALOGUE END
		SetGlobalBoolean("YAV_SUVAMH", FALSE);
	} else if (nUser == 2001) { // Trandoshan ambush start
		Db_PostString("first event ran", 5, 5, 5.0);
		ClearAllActions();
		GN_SetSpawnInCondition(SW_FLAG_AI_OFF, TRUE);
		ActionMoveToObject(GetObjectByTag("WP_01_04"), TRUE, 1.0);
		DelayCommand(3.0, ActionPlayAnimation(ANIMATION_LOOPING_HORROR, 1.0, -1.0));
		SetGlobalBoolean("YAV_SUVAMH", TRUE);
	} else if (nUser == 2002) { // Check if Trandoshans are dead
		DelayCommand(3.0, CheckForDeadTrando());
	} else if (nUser == 2003) {
		if (GetIsInConversation(OBJECT_SELF)) {
			return;
		}
		if (GetGlobalBoolean("YAV_SUVAMZ") == FALSE) {
			ActionMoveToObject(GetObjectByTag("suvamwp101"), FALSE, 0.1);
			ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("suvamwp101f"))));
		} else {
			ActionMoveToObject(GetObjectByTag("suvamwp201"), FALSE, 0.1);
			ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("suvamwp201f"))));
		}
		ActionDoCommand(SignalEvent(OBJECT_SELF, EventUserDefined(2006)));
	} else if (nUser == 2004) {
		if (GetIsInConversation(OBJECT_SELF)) {
			return;
		}
		if (GetGlobalBoolean("YAV_SUVAMZ") == FALSE) {
			ActionMoveToObject(GetObjectByTag("suvamwp102"), FALSE, 0.1);
			ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("suvamwp102f"))));
		} else {
			ActionMoveToObject(GetObjectByTag("suvamwp202"), FALSE, 0.1);
			ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("suvamwp202f"))));
		}
		ActionDoCommand(SignalEvent(OBJECT_SELF, EventUserDefined(2006)));
	} else if (nUser == 2005) {
		if (GetIsInConversation(OBJECT_SELF)) {
			return;
		}
		if (GetGlobalBoolean("YAV_SUVAMZ") == FALSE) {
			ActionMoveToObject(GetObjectByTag("suvamwp103"), FALSE, 0.1);
			ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("suvamwp103f"))));
		} else {
			ActionMoveToObject(GetObjectByTag("suvamwp203"), FALSE, 0.1);
			ActionDoCommand(SetFacingPoint(GetPosition(GetObjectByTag("suvamwp203f"))));
		}
		ActionDoCommand(SignalEvent(OBJECT_SELF, EventUserDefined(2006)));
	} else if (nUser == 2006) {
		if (GetIsInConversation(OBJECT_SELF)) {
			return;
		}
		int nLoop = d6();
		int i;
		for (i = 0; i < nLoop; i++) {
			int nAnim = d4();
			if (nAnim == 1) {
				ActionPlayAnimation(ANIMATION_LOOPING_GET_LOW, 1.0, 2.0);
			} else if (nAnim == 2) {
				ActionPlayAnimation(ANIMATION_FIREFORGET_USE_COMPUTER, 1.0, 0.0);
			} else if (nAnim == 3) {
				ActionPlayAnimation(ANIMATION_FIREFORGET_PAUSE_SCRATCH_HEAD, 1.0, 0.0);
			} else {
				ActionPlayAnimation(ANIMATION_FIREFORGET_PAUSE_BORED, 1.0, 0.0);
			}
		}
		ActionDoCommand(SignalEvent(OBJECT_SELF, EventUserDefined(2007)));
	} else if (nUser == 2007) {
		if (GetIsInConversation(OBJECT_SELF)) {
			return;
		}
		SetGlobalBoolean("YAV_SUVAMH", FALSE);
	} else if (nUser == 1100) {
		ReturnToHomeBase("wp_homebase");
	}
}
