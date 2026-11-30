#import "TGScreeningProviderUsage.h"

@implementation TGScreeningProviderUsage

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
  return [[JSONKeyMapper alloc] initWithModelToJSONDictionary:@{ @"screeningProviderId": @"screening_provider_id", @"typeId": @"type_id", @"available": @"available", @"provider": @"provider", @"creditsUsed": @"credits_used", @"creditsRemaining": @"credits_remaining", @"creditsPurchased": @"credits_purchased", @"creditsStartDate": @"credits_start_date", @"creditsEndDate": @"credits_end_date" }];
}

/**
 * Indicates whether the property with the given name is optional.
 * If `propertyName` is optional, then return `YES`, otherwise return `NO`.
 * This method is used by `JSONModel`.
 */
+ (BOOL)propertyIsOptional:(NSString *)propertyName {

  NSArray *optionalProperties = @[];
  return [optionalProperties containsObject:propertyName];
}

@end
