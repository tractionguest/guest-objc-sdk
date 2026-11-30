#import "TGFlexField.h"

@implementation TGFlexField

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
  return [[JSONKeyMapper alloc] initWithModelToJSONDictionary:@{ @"_id": @"id", @"flexEntityType": @"flex_entity_type", @"flexEntityId": @"flex_entity_id", @"sequence": @"sequence", @"required": @"required", @"requiredCondition": @"required_condition", @"hidden": @"hidden", @"allowedOptions": @"allowed_options", @"requiredByRule": @"required_by_rule", @"flexDefinition": @"flex_definition" }];
}

/**
 * Indicates whether the property with the given name is optional.
 * If `propertyName` is optional, then return `YES`, otherwise return `NO`.
 * This method is used by `JSONModel`.
 */
+ (BOOL)propertyIsOptional:(NSString *)propertyName {

  NSArray *optionalProperties = @[@"requiredCondition", @"hidden", @"flexDefinition"];
  return [optionalProperties containsObject:propertyName];
}

@end
