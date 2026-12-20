//////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch
	
	UserDefined script for tar02_gana02ac.utc in tar_m02ac (Taris Upper City South).
	
	Reconstructed from vanilla k_ptar_gana_ud.ncs and updated to pass
	OBJECT_INVALID instead of OBJECT_SELF to BarkString() so Gana Lavin's
	fleeing shout ("Help! Daddy!") displays a HUD barkbubble reliably.
	
	See also k_ptar_spngan_en.
	
	Issue #759:
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/759
	
	FTD516 2026-12-20															*/
//////////////////////////////////////////////////////////////////////////////////

#include "k_inc_debug"
#include "k_inc_utility"

void ForceMoveToExit(object oTarget, int bRun) {
	ActionForceMoveToObject(oTarget, bRun, 1.0, 30.0);
	ActionDoCommand(SetCommandable(TRUE, OBJECT_SELF));
	SetCommandable(FALSE, OBJECT_SELF);
}

void main() {
	int nUser = GetUserDefinedEventNumber();

	switch (nUser) {
		case 2000:
			if (GetGlobalNumber("tar_gana") == 30) {
				object oSelf = OBJECT_SELF;
				Db_PostString("GANA FLEEING", 5, 5, 5.0);
				UT_SetPlotBooleanFlag(OBJECT_SELF, 9, TRUE);
				BarkString(OBJECT_INVALID, 22213);
				ForceMoveToExit(GetObjectByTag("tar02_ganaext"), TRUE);
			}
			break;
	}
}
