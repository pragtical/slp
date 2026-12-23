using System.Xml;

/// <summary>Specifies how the `System.Xml.XmlTextReader` or `System.Xml.XmlValidatingReader` handle entities.</summary>
public enum EntityHandling {

  /// <summary>Expands all entities and returns the expanded nodes. `System.Xml.XmlNodeType.EntityReference` nodes are not returned. The entity text is expanded in place of the entity references.</summary>
  ExpandEntities,

  /// <summary>Expands character entities and returns general entities as `System.Xml.XmlNodeType.EntityReference` nodes. You must call `erload:System.Xml.XmlReader.ResolveEntity` to see what the general entities expand to. This enables you to optimize entity handling by only expanding the entity the first time it is used. When set to `ExpandCharEntities`, a reader call to the `erload:System.Xml.XmlReader.GetAttribute` method expands all entities (both general and character entities).</summary>
  ExpandCharEntities,
}
