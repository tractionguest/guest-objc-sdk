# TGParkingApi

All URIs are relative to *https://us.tractionguest.com/api/v3*

Method | HTTP request | Description
------------- | ------------- | -------------
[**getParkingLotAvailableStalls**](TGParkingApi.md#getparkinglotavailablestalls) | **GET** /parking_lots/{parking_lot_id}/available_stalls | Get available stalls for stall type
[**getParkingLots**](TGParkingApi.md#getparkinglots) | **GET** /parking_lots | Get parking lots
[**getParkingStalls**](TGParkingApi.md#getparkingstalls) | **GET** /parking_lots/{parking_lot_id}/parking_stalls | Get stalls of parking lot


# **getParkingLotAvailableStalls**
```objc
-(NSURLSessionTask*) getParkingLotAvailableStallsWithParkingLotId: (NSString*) parkingLotId
    stallType: (NSString*) stallType
    startDate: (NSDate*) startDate
    endDate: (NSDate*) endDate
    timezone: (NSString*) timezone
        completionHandler: (void (^)(NSArray<TGParkingLotAvailableStalls>* output, NSError* error)) handler;
```

Get available stalls for stall type

Gets a list of [ParkingLotAvailableStalls] entities.

### Example 
```objc
TGDefaultConfiguration *apiConfig = [TGDefaultConfiguration sharedConfig];


NSString* parkingLotId = @"parkingLotId_example"; // 
NSString* stallType = @"stallType_example"; // The type of stall to filter by. E.g., 'Compact', 'Standard', 'Electric', 'Handicapped'
NSDate* startDate = @"2013-10-20T19:20:30+01:00"; // The start date to filter by. E.g., '2024-06-13T15:30:00'
NSDate* endDate = @"2013-10-20T19:20:30+01:00"; // The end date to filter by. E.g., '2024-06-13T15:30:00'
NSString* timezone = @"timezone_example"; // The IANA timezone to be used if not provided in both start_date and end_date. E.g., 'America/Vancouver' (optional)

TGParkingApi*apiInstance = [[TGParkingApi alloc] init];

// Get available stalls for stall type
[apiInstance getParkingLotAvailableStallsWithParkingLotId:parkingLotId
              stallType:stallType
              startDate:startDate
              endDate:endDate
              timezone:timezone
          completionHandler: ^(NSArray<TGParkingLotAvailableStalls>* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling TGParkingApi->getParkingLotAvailableStalls: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **parkingLotId** | **NSString***|  | 
 **stallType** | **NSString***| The type of stall to filter by. E.g., &#39;Compact&#39;, &#39;Standard&#39;, &#39;Electric&#39;, &#39;Handicapped&#39; | 
 **startDate** | **NSDate***| The start date to filter by. E.g., &#39;2024-06-13T15:30:00&#39; | 
 **endDate** | **NSDate***| The end date to filter by. E.g., &#39;2024-06-13T15:30:00&#39; | 
 **timezone** | **NSString***| The IANA timezone to be used if not provided in both start_date and end_date. E.g., &#39;America/Vancouver&#39; | [optional] 

### Return type

[**NSArray<TGParkingLotAvailableStalls>***](TGParkingLotAvailableStalls.md)

### Authorization

[TractionGuestAuth](../README.md#TractionGuestAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getParkingLots**
```objc
-(NSURLSessionTask*) getParkingLotsWithLimit: (NSNumber*) limit
    offset: (NSNumber*) offset
        completionHandler: (void (^)(TGPaginatedParkingLotsList* output, NSError* error)) handler;
```

Get parking lots

Gets a list of [ParkingLot] entities.

### Example 
```objc
TGDefaultConfiguration *apiConfig = [TGDefaultConfiguration sharedConfig];


NSNumber* limit = @50; // Limits the results to a specified number, defaults to 50 (optional) (default to @50)
NSNumber* offset = @0; // Offsets the results to a specified number, defaults to 0 (optional) (default to @0)

TGParkingApi*apiInstance = [[TGParkingApi alloc] init];

// Get parking lots
[apiInstance getParkingLotsWithLimit:limit
              offset:offset
          completionHandler: ^(TGPaginatedParkingLotsList* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling TGParkingApi->getParkingLots: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **limit** | **NSNumber***| Limits the results to a specified number, defaults to 50 | [optional] [default to @50]
 **offset** | **NSNumber***| Offsets the results to a specified number, defaults to 0 | [optional] [default to @0]

### Return type

[**TGPaginatedParkingLotsList***](TGPaginatedParkingLotsList.md)

### Authorization

[TractionGuestAuth](../README.md#TractionGuestAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getParkingStalls**
```objc
-(NSURLSessionTask*) getParkingStallsWithParkingLotId: (NSString*) parkingLotId
    limit: (NSNumber*) limit
    offset: (NSNumber*) offset
        completionHandler: (void (^)(TGPaginatedParkingStallsList* output, NSError* error)) handler;
```

Get stalls of parking lot

Gets a list of [ParkingStall] entities.

### Example 
```objc
TGDefaultConfiguration *apiConfig = [TGDefaultConfiguration sharedConfig];


NSString* parkingLotId = @"parkingLotId_example"; // 
NSNumber* limit = @50; // Limits the results to a specified number, defaults to 50 (optional) (default to @50)
NSNumber* offset = @0; // Offsets the results to a specified number, defaults to 0 (optional) (default to @0)

TGParkingApi*apiInstance = [[TGParkingApi alloc] init];

// Get stalls of parking lot
[apiInstance getParkingStallsWithParkingLotId:parkingLotId
              limit:limit
              offset:offset
          completionHandler: ^(TGPaginatedParkingStallsList* output, NSError* error) {
                        if (output) {
                            NSLog(@"%@", output);
                        }
                        if (error) {
                            NSLog(@"Error calling TGParkingApi->getParkingStalls: %@", error);
                        }
                    }];
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **parkingLotId** | **NSString***|  | 
 **limit** | **NSNumber***| Limits the results to a specified number, defaults to 50 | [optional] [default to @50]
 **offset** | **NSNumber***| Offsets the results to a specified number, defaults to 0 | [optional] [default to @0]

### Return type

[**TGPaginatedParkingStallsList***](TGPaginatedParkingStallsList.md)

### Authorization

[TractionGuestAuth](../README.md#TractionGuestAuth)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: application/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

