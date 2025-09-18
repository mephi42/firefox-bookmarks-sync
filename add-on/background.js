async function sendBookmarks() {
  const tree = await browser.bookmarks.getTree();
  await browser.runtime.sendNativeMessage("bookmarks_sync.mephi42", tree);
}

let debounceTimer = null;
function scheduleSync() {
  if (debounceTimer) {
    clearTimeout(debounceTimer);
  }
  debounceTimer = setTimeout(() => {
    sendBookmarks();
    debounceTimer = null;
  }, 500);
}

browser.runtime.onStartup.addListener(scheduleSync);
browser.runtime.onInstalled.addListener(scheduleSync);
browser.bookmarks.onChanged.addListener(scheduleSync);
browser.bookmarks.onCreated.addListener(scheduleSync);
browser.bookmarks.onMoved.addListener(scheduleSync);
browser.bookmarks.onRemoved.addListener(scheduleSync);
