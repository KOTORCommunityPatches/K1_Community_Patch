////////////////////////////////////////////////////////////////////////////////
/*	KOTOR Community Patch

	Fired by tar02_zelka021.dlg in tar_m02ac (Taris Upper City South).

	Replaces k_ptar_rakserum0 on E27 -> R66 and E45 -> R66 ("Rakghoul disease?
	What's that?") so the question is gated by whether the rakghoul serum
	journal entry has started rather than whether the serum has been delivered.
	Script suggested by Salk73.

	Issue #811:
	https://github.com/KOTORCommunityPatches/K1_Community_Patch/issues/811

	Salk73 / FTD516 2026-12-15													*/
//////////////////////////////////////////////////////////////////////////////////

int StartingConditional() {
	return GetJournalEntry("tar_rakghoulserum") == 0;
}
