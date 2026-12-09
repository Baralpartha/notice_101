# Verification

## Loading (5s skeleton)
1. Run `flutter run`.
2. Open the Notices screen.
3. Confirm skeleton cards remain visible for ~5 seconds (from `AppConstants.mockApiDelay`), then notices load.

## Empty
1. In `lib/features/notices/data/datasources/mock_notices_api.dart`, comment the return line noted for empty-state testing and return `<NoticeModel>[];`.
2. Hot restart/run.
3. Confirm "No notices yet" / "New notices from your school show up here" appears.

## Error + Retry
- Debug switch: tap bug icon (debug mode) -> "Fail next load" -> pull to refresh; confirm friendly error + Retry. Tap Retry to reload.
- Offline: turn off network after first load (mock still local but switch can simulate) or use debug fail switch; confirm Retry works after clearing failure.

## Rollback snackbar
1. Open an unread notice (it turns read optimistically).
2. Tap bug icon -> "Fail next save".
3. Tap another unread notice (or mark-all after enabling fail next save before action as needed).
4. Confirm notice returns to unread, unread count restores, snackbar shows "Couldn't mark as read" with Retry.

## Screenshot checklist
- Notices (list)
- Notice opened (expanded in place)
- Save failed (rollback snackbar visible)
- Loading (skeleton)
- Empty
- Error
- Unread empty ("You're all caught up")
- Dark mode
- Bangla

## 30-second screen recording script
1. Launch app, show loading skeleton (~2s) then list.
2. Tap an unread notice to expand in place; show unread badge/count decrease.
3. Switch to Unread filter and show filtered list.
4. Use debug menu to fail next save, trigger mark action, show rollback snackbar + Retry.
5. Toggle language to Bangla, then toggle dark mode / show dark appearance.
