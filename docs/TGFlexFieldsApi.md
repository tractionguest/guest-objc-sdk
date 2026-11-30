# TGFlexFieldsApi

All URIs are relative to *https://us.tractionguest.com/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getFlexFields**](TGFlexFieldsApi.md#getflexfields) | **GET** /flex_fields | Get flex fields


# **getFlexFields**
```objc
-(NSURLSessionTask*) getFlexFieldsWithFlexEntityTypes: (NSString*) flexEntityTypes
    flexEntityIds: (NSString*) flexEntityIds
    limit: (NSNumber*) limit
    offset: (NSNumber*) offset
        completionHandler: (void (^)(TGPaginatedFlexFieldsList* output, NSError* error)) handler;
```

Get flex fields

Gets a list of [FlexField] entities, ordered by `sequence`. Empty unless the account has custom fields enabled and the user is an admin or may create invites. For a location's invite form, filter with `flex_entity_types=DeviceConfiguration` and `flex_entity_ids=<location id>`.

### Example 
```objc
TGDefaultConfiguration *apiConfig = [TGDefaultConfiguration sharedConfig];


NSString* flexEntityTypes = @"flexEntityTypes_example"; // Comma-separated entity types to filter by: `DeviceConfiguration` (a location's invite form) or `ActivityPreference`. (optional)
NSString* flexEntityIds = @"flexEntityIds_example"; // Comma-separated IDs of the entities to filter by. (optional)
NSNumber* limit = @50; // Limits the results to a specified number, defaults to 50 (optional) (default to @50)
NSNumber* offset = @0; // Offsets the results to a specified number, defaults to 0 (optional) (default to @0)

TGFlexFieldsApi*apiInstance = [[TGFlexFieldsApi alloc] init];

// Get flex fields
[apiInstance getFlexFieldsWithFlexEntityTypes:flexEntityTypes
              flexEntityIds:flexEntityIds
              limit:limit
              offset:offset
          completionHandler: ^(TGPaginatedFlexFieldsList* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling TGFlexFieldsApi->getFlexFields: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **flexEntityTypes** | **NSString***| Comma-separated entity types to filter by: &#x60;DeviceConfiguration&#x60; (a location&#39;s invite form) or &#x60;ActivityPreference&#x60;. | [optional] 
 **flexEntityIds** | **NSString***| Comma-separated IDs of the entities to filter by. | [optional] 
 **limit** | **NSNumber***| Limits the results to a specified number, defaults to 50 | [optional] [default to @50]
 **offset** | **NSNumber***| Offsets the results to a specified number, defaults to 0 | [optional] [default to @0]

### Return type

[**TGPaginatedFlexFieldsList***](TGPaginatedFlexFieldsList.md)

### Authorization

[TractionGuestAuth](../README.md#TractionGuestAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

