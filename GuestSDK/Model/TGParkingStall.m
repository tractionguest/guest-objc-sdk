#import "TGParkingStall.h"

@implementation TGParkingStall

- (instancetype)init {
  self = [super init];
  if (self) {
    // initialize property's default value, if any
    
  }
  return self;
}


/**
 * Maps json key to property name.
 * This method is used by `JSONModel`.
 */
+ (JSONKeyMapper *)keyMapper {
  return [[JSONKeyMapper alloc] initWithModelToJSONDictionary:@{ @"_id": @"id", @"stallType": @"stall_type", @"stallCount": @"stall_count", @"parkingLotId": @"parking_lot_id", @"range": @"range", @"rangePrefix": @"range_prefix", @"rangePostfix": @"range_postfix" }];
}

/**
 * Indicates whether the property with the given name is optional.
 * If `propertyName` is optional, then return `YES`, otherwise return `NO`.
 * This method is used by `JSONModel`.
 */
+ (BOOL)propertyIsOptional:(NSString *)propertyName {

  NSArray *optionalProperties = @[@"range", @"rangePrefix", @"rangePostfix"];
  return [optionalProperties containsObject:propertyName];
}

@end
