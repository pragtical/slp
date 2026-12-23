#import <Foundation/Foundation.h>

/// GNUstep Foundation class `NSUnitElectricCharge`. Include `<Foundation/Foundation.h>`.
@interface NSUnitElectricCharge : NSDimension

  /// The units of eletric charge in ampere hours.
  + (NSUnitElectricCharge*)ampereHours;

  /// The units of eletric charge in coulombs.
  + (NSUnitElectricCharge*)coulombs;

  /// The units of eletric charge in kiloampere hours.
  + (NSUnitElectricCharge*)kiloampereHours;

  /// The units of eletric charge in megaampere hours.
  + (NSUnitElectricCharge*)megaampereHours;

  /// The units of eletric charge in microampere hours.
  + (NSUnitElectricCharge*)microampereHours;

  /// The units of eletric charge in milliampere hours.
  + (NSUnitElectricCharge*)milliampereHours;

@end
