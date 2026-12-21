//////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch

	Fired by lev40_airlockout.utd (OnFailToOpen) in lev_m40ad (Leviathan Bridge).

	In vanilla, EquipSuit() queued ActionJumpToObject() before ActionUnequipItem()
	and applied EffectDisguise(DISGUISE_TYPE_ENVIRONMENTSUIT_02) immediately on the
	same frame, before the queued unequip actions could execute. As a result, party
	members often failed to unequip their weapons when entering the spacewalk.

	This fix unequips any valid left/right weapons first (with bInstant = TRUE) and
	delays applying the space suit disguise and jumping to the airlock waypoints by
	0.2s (still well before the 1.5s fade-in), giving the engine time to process
	the unequip actions while characters are still in their normal state.

	Issue #146:
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/146

	FTD516 2026-12-21															*/
//////////////////////////////////////////////////////////////////////////////////

void EquipSuit(object oNPC, object oWP) {
	object oLeft = GetItemInSlot(INVENTORY_SLOT_LEFTWEAPON, oNPC);
	object oRight = GetItemInSlot(INVENTORY_SLOT_RIGHTWEAPON, oNPC);

	AssignCommand(oNPC, ClearAllEffects());
	AssignCommand(oNPC, ClearAllActions());

	// Unequip valid weapons first (instantly), before disguise or jump
	if (GetIsObjectValid(oLeft)) {
		AssignCommand(oNPC, ActionUnequipItem(oLeft, TRUE));
	}
	if (GetIsObjectValid(oRight)) {
		AssignCommand(oNPC, ActionUnequipItem(oRight, TRUE));
	}

	// Delay applying the space-suit disguise and jumping by 0.2s (0.3s before fade-in)
	// so the queued unequip actions execute first.
	DelayCommand(0.2, ApplyEffectToObject(DURATION_TYPE_PERMANENT, EffectDisguise(DISGUISE_TYPE_ENVIRONMENTSUIT_02), oNPC, 0.0));
	DelayCommand(0.2, AssignCommand(oNPC, ActionJumpToObject(oWP, FALSE)));
}

void ApplySpaceSuits() {
	object oWPA = GetNearestObjectByTag("lev40_wpairlocka", OBJECT_SELF, 1);
	object oWPB = GetNearestObjectByTag("lev40_wpairlockb", OBJECT_SELF, 1);
	object oWPC = GetNearestObjectByTag("lev40_wpairlockc", OBJECT_SELF, 1);

	SetGlobalBoolean("LEV_SPACESUIT", TRUE);
	SetGlobalNumber("LEV_SPACEWALK", 45);

	int nIdx = 0;
	object oNPC;

	while (nIdx < GetPartyMemberCount()) {
		oNPC = GetPartyMemberByIndex(nIdx);

		if (nIdx == 0) {
			EquipSuit(oNPC, oWPA);
		}
		else if (nIdx == 1) {
			EquipSuit(oNPC, oWPB);
		}
		else {
			EquipSuit(oNPC, oWPC);
		}

		nIdx++;
	}
}

void main() {
	object oAirlockIn = GetNearestObjectByTag("lev40_airlockin", OBJECT_SELF, 1);
	object oSuit = GetItemPossessedBy(GetFirstPC(), "lev40_spacesuit");

	if (!GetIsObjectValid(oSuit)) {
		BarkString(OBJECT_SELF, 36976);
		return;
	}

	if (GetGlobalBoolean("LEV_SPACESUIT")) {
		ClearAllActions();
		ActionOpenDoor(OBJECT_SELF);
		return;
	}

	SetPlayerRestrictMode(TRUE);
	NoClicksFor(1.5);
	SetGlobalFadeOut(0.0, 1.0, 0.0, 0.0, 0.0);

	DelayCommand(1.0, ApplySpaceSuits());
	DelayCommand(1.0, ActionOpenDoor(OBJECT_SELF));
	DelayCommand(1.5, SetGlobalFadeIn(0.0, 1.0, 0.0, 0.0, 0.0));
	DelayCommand(1.0, AssignCommand(oAirlockIn, ActionCloseDoor(oAirlockIn)));
}
