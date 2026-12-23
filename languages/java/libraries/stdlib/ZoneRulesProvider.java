import java.time.zone.ZoneRulesProvider;

/**
 * Provider of time-zone rules to the system.
 */
public class ZoneRulesProvider {

  /**
   * Gets the set of available zone IDs.
   * @return the unmodifiable set of zone IDs, not null
   */
  public static Set<String> getAvailableZoneIds();

  /**
   * Gets the rules for the zone ID.
   * @param zoneId the zone ID as defined by `ZoneId`, not null
   * @param forCaching whether the rules are being queried for caching, true if the returned rules will be cached by `ZoneId`, false if they will be returned to the user without being cached in `ZoneId`
   * @return the rules, null if `forCaching` is true and this is a dynamic provider that wants to prevent caching in `ZoneId`, otherwise not null
   * @throws ZoneRulesException if rules cannot be obtained for the zone ID
   */
  public static ZoneRules getRules(String zoneId, boolean forCaching);

  /**
   * Gets the history of rules for the zone ID.
   * @param zoneId the zone ID as defined by `ZoneId`, not null
   * @return a modifiable copy of the history of the rules for the ID, sorted from oldest to newest, not null
   * @throws ZoneRulesException if history cannot be obtained for the zone ID
   */
  public static NavigableMap<String, ZoneRules> getVersions(String zoneId);

  /**
   * Registers a zone rules provider.
   * @param provider the provider to register, not null
   * @throws ZoneRulesException if a zone ID is already registered
   */
  public static void registerProvider(ZoneRulesProvider provider);

  /**
   * Refreshes the rules from the underlying data provider.
   * @return true if the rules were updated
   * @throws ZoneRulesException if an error occurs during the refresh
   */
  public static boolean refresh();
}
