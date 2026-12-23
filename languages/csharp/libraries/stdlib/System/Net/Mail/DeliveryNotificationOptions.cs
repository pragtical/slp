using System.Net.Mail;

/// <summary>Describes the delivery notification options for email.</summary>
public enum DeliveryNotificationOptions {

  /// <summary>No notification information will be sent. The mail server will utilize its configured behavior to determine whether it should generate a delivery notification.</summary>
  None,

  /// <summary>Notify if the delivery is successful.</summary>
  OnSuccess,

  /// <summary>Notify if the delivery is unsuccessful.</summary>
  OnFailure,

  /// <summary>Notify if the delivery is delayed.</summary>
  Delay,

  /// <summary>A notification should not be generated under any circumstances.</summary>
  Never,
}
