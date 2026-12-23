using System.Security.Claims;

/// <summary>Defines constants for the well-known claim types that can be assigned to a subject. This class cannot be inherited.</summary>
public class ClaimTypes {

  /// <summary>Specifies the URI for an actor claim; `http://schemas.xmlsoap.org/ws/2009/09/identity/claims/actor`.</summary>
  public const string Actor;

  /// <summary>Specifies the URI for a claim that indicates the anonymous user; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/anonymous`.</summary>
  public const string Anonymous;

  /// <summary>Specifies the URI for a claim that contains details about whether an identity is authenticated; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/authenticated`.</summary>
  public const string Authentication;

  /// <summary>Specifies the URI for a claim that indicates the instant at which an entity was authenticated; `http://schemas.microsoft.com/ws/2008/06/identity/claims/authenticationinstant`.</summary>
  public const string AuthenticationInstant;

  /// <summary>Specifies the URI for a claim that indicates the method with which an entity was authenticated; `http://schemas.microsoft.com/ws/2008/06/identity/claims/authenticationmethod`.</summary>
  public const string AuthenticationMethod;

  /// <summary>Specifies the URI for a claim that indicates the authorization decision on an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/authorizationdecision`.</summary>
  public const string AuthorizationDecision;

  /// <summary>Specifies the URI for a cookie path claim; `http://schemas.microsoft.com/ws/2008/06/identity/claims/cookiepath`.</summary>
  public const string CookiePath;

  /// <summary>Specifies the URI for a claim that indicates the country or region in which an entity resides; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/country`.</summary>
  public const string Country;

  /// <summary>Specifies the URI for a claim that indicates the date of birth of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/dateofbirth`.</summary>
  public const string DateOfBirth;

  /// <summary>Specifies the URI for a claim that indicates the deny-only primary group SID on an entity; `http://schemas.microsoft.com/ws/2008/06/identity/claims/denyonlyprimarygroupsid`.</summary>
  public const string DenyOnlyPrimaryGroupSid;

  /// <summary>Specifies the URI for a claim that indicates the deny-only primary SID on an entity; `http://schemas.microsoft.com/ws/2008/06/identity/claims/denyonlyprimarysid`.</summary>
  public const string DenyOnlyPrimarySid;

  /// <summary>Specifies the URI for a claim that indicates a deny-only security identifier (SID) for an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/denyonlysid`.</summary>
  public const string DenyOnlySid;

  /// <summary>Specifies the URI for a claim that indicates the Windows deny-only group SID of a device; `http://schemas.microsoft.com/ws/2008/06/identity/claims/denyonlywindowsdevicegroup`.</summary>
  public const string DenyOnlyWindowsDeviceGroup;

  /// <summary>Specifies the URI for a claim that indicates the DNS name associated with the computer name or with the alternative name of either the subject or issuer of an X.509 certificate; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/dns`.</summary>
  public const string Dns;

  /// <summary>Specifies the URI for a digital signature algorithm (DSA) claim; `http://schemas.microsoft.com/ws/2008/06/identity/claims/dsa`.</summary>
  public const string Dsa;

  /// <summary>Specifies the URI for a claim that indicates the email address of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/emailaddress`.</summary>
  public const string Email;

  /// <summary>Specifies the URI for an expiration claim; `http://schemas.microsoft.com/ws/2008/06/identity/claims/expiration`.</summary>
  public const string Expiration;

  /// <summary>Specifies the URI for a claim that indicates the expired status of an entity; `http://schemas.microsoft.com/ws/2008/06/identity/claims/expired`.</summary>
  public const string Expired;

  /// <summary>Specifies the URI for a claim that indicates the gender of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/gender`.</summary>
  public const string Gender;

  /// <summary>Specifies the URI for a claim that indicates the given name of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/givenname`.</summary>
  public const string GivenName;

  /// <summary>Specifies the URI for a claim that indicates the SID for the group of an entity; `http://schemas.microsoft.com/ws/2008/06/identity/claims/groupsid`.</summary>
  public const string GroupSid;

  /// <summary>Specifies the URI for a hash value claim; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/hash`.</summary>
  public const string Hash;

  /// <summary>Specifies the URI for a claim that indicates the home phone number of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/homephone`.</summary>
  public const string HomePhone;

  /// <summary>Specifies the URI for a persistence claim; `http://schemas.microsoft.com/ws/2008/06/identity/claims/ispersistent`.</summary>
  public const string IsPersistent;

  /// <summary>Specifies the URI for a claim that indicates the locale in which an entity resides; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/locality`.</summary>
  public const string Locality;

  /// <summary>Specifies the URI for a claim that indicates the mobile phone number of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/mobilephone`.</summary>
  public const string MobilePhone;

  /// <summary>Specifies the URI for a claim that indicates the name of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/name`.</summary>
  public const string Name;

  /// <summary>Specifies the URI for a claim that indicates the name identifier of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/nameidentifier`.</summary>
  public const string NameIdentifier;

  /// <summary>Specifies the URI for a claim that indicates the alternative phone number of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/otherphone`.</summary>
  public const string OtherPhone;

  /// <summary>Specifies the URI for a claim that indicates the postal code of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/postalcode`.</summary>
  public const string PostalCode;

  /// <summary>Specifies the URI for a claim that indicates the primary group SID of an entity; `http://schemas.microsoft.com/ws/2008/06/identity/claims/primarygroupsid`.</summary>
  public const string PrimaryGroupSid;

  /// <summary>Specifies the URI for a claim that indicates the primary SID of an entity; `http://schemas.microsoft.com/ws/2008/06/identity/claims/primarysid`.</summary>
  public const string PrimarySid;

  /// <summary>Specifies the URI for a claim that indicates the role of an entity; `http://schemas.microsoft.com/ws/2008/06/identity/claims/role`.</summary>
  public const string Role;

  /// <summary>Specifies the URI for an RSA key claim; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/rsa`.</summary>
  public const string Rsa;

  /// <summary>Specifies the URI for a serial number claim; `http://schemas.microsoft.com/ws/2008/06/identity/claims/serialnumber`.</summary>
  public const string SerialNumber;

  /// <summary>Specifies the URI for a security identifier (SID) claim; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/sid`.</summary>
  public const string Sid;

  /// <summary>Specifies the URI for a service principal name (SPN) claim; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/spn`.</summary>
  public const string Spn;

  /// <summary>Specifies the URI for a claim that indicates the state or province in which an entity resides; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/stateorprovince`.</summary>
  public const string StateOrProvince;

  /// <summary>Specifies the URI for a claim that indicates the street address of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/streetaddress`.</summary>
  public const string StreetAddress;

  /// <summary>Specifies the URI for a claim that indicates the surname of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/surname`.</summary>
  public const string Surname;

  /// <summary>Specifies the URI for a system entity claim; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/system`.</summary>
  public const string System;

  /// <summary>Specifies the URI for a thumbprint claim; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/thumbprint`.</summary>
  public const string Thumbprint;

  /// <summary>Specifies the URI for a user principal name (UPN) claim; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/upn`.</summary>
  public const string Upn;

  /// <summary>Specifies the URI for a URI claim; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/uri`.</summary>
  public const string Uri;

  /// <summary>Specifies the URI for a user data claim; `http://schemas.microsoft.com/ws/2008/06/identity/claims/userdata`.</summary>
  public const string UserData;

  /// <summary>Specifies the URI for a version claim; `http://schemas.microsoft.com/ws/2008/06/identity/claims/version`.</summary>
  public const string Version;

  /// <summary>Specifies the URI for a claim that indicates the webpage of an entity; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/webpage`.</summary>
  public const string Webpage;

  /// <summary>Specifies the URI for a claim that indicates the Windows domain account name of an entity; `http://schemas.microsoft.com/ws/2008/06/identity/claims/windowsaccountname`.</summary>
  public const string WindowsAccountName;

  /// <summary>Specifies the URI for a Windows device claim; `http://schemas.microsoft.com/ws/2008/06/identity/claims/windowsdeviceclaim`.</summary>
  public const string WindowsDeviceClaim;

  /// <summary>Specifies the URI for a claim that indicates the Windows group SID of a device; `http://schemas.microsoft.com/ws/2008/06/identity/claims/windowsdevicegroup`.</summary>
  public const string WindowsDeviceGroup;

  /// <summary>Specifies the URI for a claim that indicates the version of a fully qualified binary name of a Windows binary file; `http://schemas.microsoft.com/ws/2008/06/identity/claims/windowsfqbnversion`.</summary>
  public const string WindowsFqbnVersion;

  /// <summary>Specifies the URI for a Windows subauthority claim; `http://schemas.microsoft.com/ws/2008/06/identity/claims/windowssubauthority`.</summary>
  public const string WindowsSubAuthority;

  /// <summary>Specifies the URI for a Windows user claim; `http://schemas.microsoft.com/ws/2008/06/identity/claims/windowsuserclaim`.</summary>
  public const string WindowsUserClaim;

  /// <summary>Specifies the URI for an X.500 distinguished name claim, such as the subject of an X.509 Public Key Certificate or an entry identifier in a directory services Directory Information Tree; `http://schemas.xmlsoap.org/ws/2005/05/identity/claims/x500distinguishedname`.</summary>
  public const string X500DistinguishedName;
}
