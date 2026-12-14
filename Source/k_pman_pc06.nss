////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch

	Fired by man26_shaelas.dlg in manm26aa (Manaan Ahto West).

	In the vanilla script, this mistakenly called SetGlobalBoolean instead of
	SetGlobalNumber for MAN_MISSING_PLOT, which is a global number. Because of
	this, k_pman_pc07 (man26_selarb.dlg) and k_pman_pc19 (man26_pcexile.dlg)
	could never return TRUE, making those trial lines unreachable.

	Issue #831:
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/831

	FTD516 2026-12-14															*/
//////////////////////////////////////////////////////////////////////////////////

void main() {
	SetGlobalNumber("MAN_MISSING_PLOT", 50);
}
