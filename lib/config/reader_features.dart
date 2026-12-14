/// Capabilities of the personal reading build targeting HarmonyOS 7.
///
/// These are build policy, not preferences: importing settings or installing a
/// plugin must never bring back a removed feature. Keep existing database
/// records intact so upgrading a library does not destroy the user's data.
abstract final class ReaderFeatures {
  static const ai = false;
  static const knowledge = false;
  static const translation = false;
  static const dictionary = false;
  static const narration = false;
  static const annotations = false;
  static const statistics = false;
  static const weread = false;

  static bool allowsSettingsModule(String? module) => !const {
        'ai', 'ai-skills', 'vector', 'tts', 'translation', 'notes', 'statistics',
      }.contains(module);

  static bool allowsSelectionAction(String action) =>
      const {'copy', 'share', 'search', 'pluginScript'}.contains(action);

  static bool allowsPluginCapability(String capability) => !const {
        'ai:invoke',
        'ai:prompt-pack',
        'knowledge:query',
        'dictionary:lookup',
        'dictionary:transform',
        'translate:invoke',
        'tts:invoke',
        'note:read',
        'note:write',
        'reading:read',
      }.contains(capability);

  static bool allowsPluginMethod(String method) => !const {
        'ai.complete',
        'knowledge.search',
        'dictionary.lookup',
        'translate.text',
        'tts.speak',
        'notes.list',
        'notes.save',
        'reading.stats',
        'reading.history',
      }.contains(method);
}
