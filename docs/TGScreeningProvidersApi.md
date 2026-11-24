# TGScreeningProvidersApi

All URIs are relative to *https://us.tractionguest.com/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**createScreeningProvider**](TGScreeningProvidersApi.md#createscreeningprovider) | **POST** /screening_providers | Connect a ScreeningProvider
[**deleteScreeningProvider**](TGScreeningProvidersApi.md#deletescreeningprovider) | **DELETE** /screening_providers/{screening_provider_id} | Disconnect a ScreeningProvider
[**getScreeningProvider**](TGScreeningProvidersApi.md#getscreeningprovider) | **GET** /screening_providers/{screening_provider_id} | Get a ScreeningProvider
[**getScreeningProviders**](TGScreeningProvidersApi.md#getscreeningproviders) | **GET** /screening_providers | List all ScreeningProviders
[**getScreeningProvidersUsage**](TGScreeningProvidersApi.md#getscreeningprovidersusage) | **GET** /screening_providers/usage | Read ScreeningProvider credit usage
[**updateScreeningProvider**](TGScreeningProvidersApi.md#updatescreeningprovider) | **PUT** /screening_providers/{screening_provider_id} | Update a ScreeningProvider


# **createScreeningProvider**
```objc
-(NSURLSessionTask*) createScreeningProviderWithScreeningProviderCreateParams: (TGScreeningProviderCreateParams*) screeningProviderCreateParams
    idempotencyKey: (NSString*) idempotencyKey
        completionHandler: (void (^)(TGScreeningProvider* output, NSError* error)) handler;
```

Connect a ScreeningProvider

Connects a `ScreeningProvider` by creating the integration with its settings. Only the supported screening provider `type_id` values are accepted.

### Example 
```objc
TGDefaultConfiguration *apiConfig = [TGDefaultConfiguration sharedConfig];


TGScreeningProviderCreateParams* screeningProviderCreateParams = {"type_id":3,"integration_settings":[{"field_name":"username","field_value":"vc-user"},{"field_name":"password","field_value":"vc-secret"}]}; // The `ScreeningProvider` to connect
NSString* idempotencyKey = @"idempotencyKey_example"; // An optional idempotency key to allow for repeat API requests. Any API request with this key will only be executed once, no matter how many times it's submitted. We store idempotency keys for only 24 hours. Any `Idempotency-Key` shorter than 10 characters will be ignored (optional)

TGScreeningProvidersApi*apiInstance = [[TGScreeningProvidersApi alloc] init];

// Connect a ScreeningProvider
[apiInstance createScreeningProviderWithScreeningProviderCreateParams:screeningProviderCreateParams
              idempotencyKey:idempotencyKey
          completionHandler: ^(TGScreeningProvider* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling TGScreeningProvidersApi->createScreeningProvider: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **screeningProviderCreateParams** | [**TGScreeningProviderCreateParams***](TGScreeningProviderCreateParams.md)| The &#x60;ScreeningProvider&#x60; to connect | 
 **idempotencyKey** | **NSString***| An optional idempotency key to allow for repeat API requests. Any API request with this key will only be executed once, no matter how many times it&#39;s submitted. We store idempotency keys for only 24 hours. Any &#x60;Idempotency-Key&#x60; shorter than 10 characters will be ignored | [optional] 

### Return type

[**TGScreeningProvider***](TGScreeningProvider.md)

### Authorization

[TractionGuestAuth](../README.md#TractionGuestAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **deleteScreeningProvider**
```objc
-(NSURLSessionTask*) deleteScreeningProviderWithScreeningProviderId: (NSString*) screeningProviderId
    idempotencyKey: (NSString*) idempotencyKey
        completionHandler: (void (^)(NSError* error)) handler;
```

Disconnect a ScreeningProvider

Disconnects a `ScreeningProvider`, removing the integration and its settings.

### Example 
```objc
TGDefaultConfiguration *apiConfig = [TGDefaultConfiguration sharedConfig];


NSString* screeningProviderId = @"screeningProviderId_example"; // 
NSString* idempotencyKey = @"idempotencyKey_example"; // An optional idempotency key to allow for repeat API requests. Any API request with this key will only be executed once, no matter how many times it's submitted. We store idempotency keys for only 24 hours. Any `Idempotency-Key` shorter than 10 characters will be ignored (optional)

TGScreeningProvidersApi*apiInstance = [[TGScreeningProvidersApi alloc] init];

// Disconnect a ScreeningProvider
[apiInstance deleteScreeningProviderWithScreeningProviderId:screeningProviderId
              idempotencyKey:idempotencyKey
          completionHandler: ^(NSError* error) {
                        if (error) {
                            NSLog(@"Error calling TGScreeningProvidersApi->deleteScreeningProvider: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **screeningProviderId** | **NSString***|  | 
 **idempotencyKey** | **NSString***| An optional idempotency key to allow for repeat API requests. Any API request with this key will only be executed once, no matter how many times it&#39;s submitted. We store idempotency keys for only 24 hours. Any &#x60;Idempotency-Key&#x60; shorter than 10 characters will be ignored | [optional] 

### Return type

void (empty response body)

### Authorization

[TractionGuestAuth](../README.md#TractionGuestAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getScreeningProvider**
```objc
-(NSURLSessionTask*) getScreeningProviderWithScreeningProviderId: (NSString*) screeningProviderId
        completionHandler: (void (^)(TGScreeningProvider* output, NSError* error)) handler;
```

Get a ScreeningProvider

Gets the details of a single instance of a `ScreeningProvider`.

### Example 
```objc
TGDefaultConfiguration *apiConfig = [TGDefaultConfiguration sharedConfig];


NSString* screeningProviderId = @"screeningProviderId_example"; // 

TGScreeningProvidersApi*apiInstance = [[TGScreeningProvidersApi alloc] init];

// Get a ScreeningProvider
[apiInstance getScreeningProviderWithScreeningProviderId:screeningProviderId
          completionHandler: ^(TGScreeningProvider* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling TGScreeningProvidersApi->getScreeningProvider: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **screeningProviderId** | **NSString***|  | 

### Return type

[**TGScreeningProvider***](TGScreeningProvider.md)

### Authorization

[TractionGuestAuth](../README.md#TractionGuestAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getScreeningProviders**
```objc
-(NSURLSessionTask*) getScreeningProvidersWithLimit: (NSNumber*) limit
    offset: (NSNumber*) offset
        completionHandler: (void (^)(TGPaginatedScreeningProvidersList* output, NSError* error)) handler;
```

List all ScreeningProviders

Gets a list of the account's connected `ScreeningProvider` entities.

### Example 
```objc
TGDefaultConfiguration *apiConfig = [TGDefaultConfiguration sharedConfig];


NSNumber* limit = @56; // Limits the results to a specified number, defaults to 50 (optional)
NSNumber* offset = @56; // Offsets the results to a specified number, defaults to 0 (optional)

TGScreeningProvidersApi*apiInstance = [[TGScreeningProvidersApi alloc] init];

// List all ScreeningProviders
[apiInstance getScreeningProvidersWithLimit:limit
              offset:offset
          completionHandler: ^(TGPaginatedScreeningProvidersList* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling TGScreeningProvidersApi->getScreeningProviders: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **NSNumber***| Limits the results to a specified number, defaults to 50 | [optional] 
 **offset** | **NSNumber***| Offsets the results to a specified number, defaults to 0 | [optional] 

### Return type

[**TGPaginatedScreeningProvidersList***](TGPaginatedScreeningProvidersList.md)

### Authorization

[TractionGuestAuth](../README.md#TractionGuestAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getScreeningProvidersUsage**
```objc
-(NSURLSessionTask*) getScreeningProvidersUsageWithCompletionHandler: 
        (void (^)(TGScreeningProvidersUsageList* output, NSError* error)) handler;
```

Read ScreeningProvider credit usage

Reads Guard Dog credit usage for each of the account's connected credit-consuming `ScreeningProvider` entities. Credits are billed against a contract-level pool shared by every provider on the same credential, so providers sharing one credential report identical figures. Not paginated.

### Example 
```objc
TGDefaultConfiguration *apiConfig = [TGDefaultConfiguration sharedConfig];



TGScreeningProvidersApi*apiInstance = [[TGScreeningProvidersApi alloc] init];

// Read ScreeningProvider credit usage
[apiInstance getScreeningProvidersUsageWithCompletionHandler: 
          ^(TGScreeningProvidersUsageList* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling TGScreeningProvidersApi->getScreeningProvidersUsage: %@", error);
                        }
                    }];
```

### Parameters
This endpoint does not need any parameter.

### Return type

[**TGScreeningProvidersUsageList***](TGScreeningProvidersUsageList.md)

### Authorization

[TractionGuestAuth](../README.md#TractionGuestAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateScreeningProvider**
```objc
-(NSURLSessionTask*) updateScreeningProviderWithScreeningProviderId: (NSString*) screeningProviderId
    screeningProviderUpdateParams: (TGScreeningProviderUpdateParams*) screeningProviderUpdateParams
    idempotencyKey: (NSString*) idempotencyKey
        completionHandler: (void (^)(TGScreeningProvider* output, NSError* error)) handler;
```

Update a ScreeningProvider

Updates the settings of a connected `ScreeningProvider`.

### Example 
```objc
TGDefaultConfiguration *apiConfig = [TGDefaultConfiguration sharedConfig];


NSString* screeningProviderId = @"screeningProviderId_example"; // 
TGScreeningProviderUpdateParams* screeningProviderUpdateParams = {"integration_settings":[{"field_name":"username","field_value":"new-vc-user"}]}; // The screening provider settings to update
NSString* idempotencyKey = @"idempotencyKey_example"; // An optional idempotency key to allow for repeat API requests. Any API request with this key will only be executed once, no matter how many times it's submitted. We store idempotency keys for only 24 hours. Any `Idempotency-Key` shorter than 10 characters will be ignored (optional)

TGScreeningProvidersApi*apiInstance = [[TGScreeningProvidersApi alloc] init];

// Update a ScreeningProvider
[apiInstance updateScreeningProviderWithScreeningProviderId:screeningProviderId
              screeningProviderUpdateParams:screeningProviderUpdateParams
              idempotencyKey:idempotencyKey
          completionHandler: ^(TGScreeningProvider* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling TGScreeningProvidersApi->updateScreeningProvider: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **screeningProviderId** | **NSString***|  | 
 **screeningProviderUpdateParams** | [**TGScreeningProviderUpdateParams***](TGScreeningProviderUpdateParams.md)| The screening provider settings to update | 
 **idempotencyKey** | **NSString***| An optional idempotency key to allow for repeat API requests. Any API request with this key will only be executed once, no matter how many times it&#39;s submitted. We store idempotency keys for only 24 hours. Any &#x60;Idempotency-Key&#x60; shorter than 10 characters will be ignored | [optional] 

### Return type

[**TGScreeningProvider***](TGScreeningProvider.md)

### Authorization

[TractionGuestAuth](../README.md#TractionGuestAuth)

### HTTP request headers

 - **Content-Type**: application/json
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

