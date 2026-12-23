using System.Security;

/// <summary>Indicates the set of security rules the common language runtime should enforce for an assembly.</summary>
public class SecurityRulesAttribute : Attribute {

  /// <summary>Gets the rule set to be applied.</summary>
  /// <returns>One of the enumeration values that specifies the transparency rules to be applied.</returns>
  public SecurityRuleSet RuleSet { get; }

  /// <summary>Determines whether fully trusted transparent code should skip Microsoft intermediate language (MSIL) verification.</summary>
  /// <returns>`true` if MSIL verification should be skipped; otherwise, `false`. The default is `false`.</returns>
  public bool SkipVerificationInFullTrust { get; set; }

  /// <summary>Initializes a new instance of the `System.Security.SecurityRulesAttribute` class using the specified rule set value.</summary>
  /// <param name="ruleSet">One of the enumeration values that specifies the transparency rules set.</param>
  public SecurityRulesAttribute(SecurityRuleSet ruleSet);
}
